# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:30 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **4.90× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,750.4 | 2,800.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.8 | 60.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,993.7 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 304.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 60.0 | 59.8 | 1.00× faster |
| asarray | 3 elements | 60.4 | 60.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,929.1 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 210.3 | 208.2 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.9 | 11,839.6 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.5 | 137.4 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 209.2 | 197.2 | 1.06× faster |
| Array method: tolist | 3 elements | 110.6 | 101.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,016.7 | 10,860.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,390.8 | 46,665.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,642.3 | 58,755.4 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,663.3 | 51,290.4 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,244.6 | 1,071.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,779.8 | 38,465.4 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 3 elements | 152.7 | 126.5 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,285.5 | 5,137.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 153.5 | 125.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 166.5 | 134.6 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 78.4 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.2 | 78.4 | 1.24× faster |
| Array method: reshape | 3 elements | 143.2 | 115.4 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,750.0 | 5,360.4 | 1.26× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,664.6 | 8,320.8 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 708.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.5 | 1.30× faster |
| arcsinh | 1,024 elements | 7,266.0 | 5,584.6 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,125.0 | 16,896.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 579.2 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,354.5 | 16,709.0 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,308.3 | 11,360.4 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,343.8 | 11,360.4 | 1.35× faster |
| zeros | 1,024 elements | 241.3 | 178.2 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,637.5 | 11,429.2 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,474.9 | 1,074.7 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| float64 | scalar 3 | 86.9 | 62.3 | 1.39× faster |
| float64 | scalar 1,024 | 87.1 | 62.1 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 5,250.0 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 218.8 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,044.5 | 1,424.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 375.0 | 1.44× faster |
| true divide | 1,024 elements | 479.9 | 331.9 | 1.45× faster |
| divide | 1,024 elements | 480.0 | 331.9 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 220.8 | 1.45× faster |
| nvarray | 1,024 elements | 243.8 | 166.9 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,667.0 | 5,166.5 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 554.1 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 138.5 | 92.9 | 1.49× faster |
| frombuffer.writable | 3 elements | 138.8 | 93.1 | 1.49× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 5,000.0 | 1.51× faster |
| sqrt | 1,024 elements | 592.6 | 392.9 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.3 | 2,475.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 206.3 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 225.0 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 891.7 | 1.53× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 354.5 | 1.53× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 204.1 | 1.53× faster |
| flip | 3 elements | 270.0 | 175.6 | 1.54× faster |
| flip | 1,024 elements | 268.8 | 174.8 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 339.6 | 220.8 | 1.54× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 283.3 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 331.3 | 212.5 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| repeat | 1,024 elements | 1,282.5 | 820.2 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.8 | 220.8 | 1.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 6,104.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 472.9 | 1.59× faster |
| maximum | 1,024 elements | 493.8 | 310.3 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.5 | 4,895.5 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 204.1 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 1,892.3 | 1,188.2 | 1.59× faster |
| iterable | 1,024 elements | 95.0 | 59.6 | 1.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 2,941.6 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,779.2 | 2,354.2 | 1.61× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 645.9 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 558.3 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,084.0 | 1.61× faster |
| var | 1,024 elements | 5,139.4 | 3,179.6 | 1.62× faster |
| minimum | 1,024 elements | 494.8 | 306.1 | 1.62× faster |
| iterable | 3 elements | 95.8 | 59.2 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 334.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.5 | 1.62× faster |
| log | 1,024 elements | 3,246.2 | 2,000.6 | 1.62× faster |
| empty | 1,024 elements | 146.2 | 90.1 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,750.0 | 1.63× faster |
| array | 3 elements | 221.4 | 135.5 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,200.0 | 733.3 | 1.64× faster |
| isnan | 1,024 elements | 391.7 | 239.2 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 208.3 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 354.5 | 1.65× faster |
| sqrt out | 512 elements | 429.2 | 260.5 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 266.7 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 266.7 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,106.3 | 1,270.8 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.1 | 2,843.7 | 1.67× faster |
| isinf | 1,024 elements | 398.3 | 237.9 | 1.67× faster |
| Array method: copy | 1,024 elements | 333.1 | 198.9 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.4 | 201.9 | 1.68× faster |
| empty | 3 elements | 119.4 | 71.0 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,768.7 | 2,237.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.0 | 2,709.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,709.0 | 1.69× faster |
| zeros | 3 elements | 129.0 | 76.0 | 1.70× faster |
| var | 3 elements | 4,382.5 | 2,580.4 | 1.70× faster |
| log2 | 1,024 elements | 3,301.5 | 1,938.1 | 1.70× faster |
| ndim | 1,024 elements | 124.0 | 72.7 | 1.71× faster |
| ndim | 3 elements | 124.4 | 72.5 | 1.72× faster |
| nvarray | 3 elements | 128.7 | 75.0 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 250.0 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 441.7 | 254.2 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| trunc | 3 elements | 238.1 | 136.7 | 1.74× faster |
| logical not | 1,024 elements | 629.4 | 361.0 | 1.74× faster |
| trunc | 1,024 elements | 411.7 | 234.4 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,625.0 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,937.5 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,078.2 | 1,735.5 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 281.2 | 158.3 | 1.78× faster |
| add | 1,024 elements | 452.4 | 254.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,625.0 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 579.1 | 325.0 | 1.78× faster |
| log10 | 1,024 elements | 3,573.1 | 2,000.8 | 1.79× faster |
| Array method: copy | 3 elements | 169.6 | 94.8 | 1.79× faster |
| cos | 1,024 elements | 2,849.0 | 1,591.8 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 241.7 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,645.5 | 1.79× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 243.8 | 1.79× faster |
| where(condition): 1d | 8 elements | 258.4 | 143.8 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,770.5 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 5,229.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,041.7 | 5,575.0 | 1.80× faster |
| Array method: flatten | 3 elements | 174.1 | 96.5 | 1.80× faster |
| isfinite | 1,024 elements | 378.3 | 209.6 | 1.80× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| round.decimals | 1,024 elements | 1,965.6 | 1,086.2 | 1.81× faster |
| multiply | 1,024 elements | 452.5 | 250.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 241.7 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,166.5 | 1.81× faster |
| subtract | 1,024 elements | 451.3 | 248.7 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 446.4 | 245.7 | 1.82× faster |
| concatenate | 1,024 elements | 694.2 | 381.3 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 375.0 | 1.82× faster |
| around.decimals | 1,024 elements | 1,979.6 | 1,086.2 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 731.3 | 400.0 | 1.83× faster |
| sin | 1,024 elements | 2,766.0 | 1,510.2 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| fmax | 1,024 elements | 505.4 | 273.8 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 602.1 | 325.0 | 1.85× faster |
| fmin | 1,024 elements | 506.9 | 272.5 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,583.0 | 1.87× faster |
| square | 1,024 elements | 406.5 | 216.9 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 500.0 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| Output reuse: signbit | 512 × 3, float64 | 383.3 | 204.2 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.8 | 820.9 | 1.88× faster |
| remainder | 3 elements | 269.7 | 143.3 | 1.88× faster |
| mod | 3 elements | 270.1 | 143.4 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 435.4 | 1.89× faster |
| right shift | 1,024 elements | 486.7 | 257.6 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.4 | 1.89× faster |
| operator.right shift | 1,024 elements | 502.5 | 265.1 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 5,458.5 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 457.4 | 239.9 | 1.91× faster |
| operator.left shift | 1,024 elements | 472.6 | 247.4 | 1.91× faster |
| rint | 1,024 elements | 400.4 | 209.2 | 1.91× faster |
| fmin.different | 1,024 elements | 481.5 | 251.0 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 2,358.3 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 162.5 | 1.92× faster |
| bitwise and | 1,024 elements | 445.1 | 231.4 | 1.92× faster |
| bitwise xor | 1,024 elements | 445.7 | 231.7 | 1.92× faster |
| bitwise or | 1,024 elements | 445.4 | 231.4 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,000.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| left shift | 1,024 elements | 457.9 | 237.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| fromiter | 3 elements | 351.5 | 182.1 | 1.93× faster |
| size | 3 elements | 145.2 | 75.2 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 564.6 | 291.7 | 1.94× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 131.3 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 131.2 | 1.94× faster |
| size | 1,024 elements | 145.0 | 74.8 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,499.8 | 1,801.9 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.4 | 158.4 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 722.0 | 370.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.8 | 432.0 | 1.95× faster |
| empty like | 3 elements | 181.9 | 93.1 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.2 | 2,408.3 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 441.6 | 225.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.1 | 1,645.4 | 1.96× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 6,042.0 | 1.97× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 6,416.0 | 1.98× faster |
| arccos | 1,024 elements | 4,169.5 | 2,098.9 | 1.99× faster |
| bincount | 3 elements | 235.2 | 117.9 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,116.7 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 417.0 | 2.00× faster |
| arange | 1,024 elements | 421.7 | 211.1 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| logical xor | 3 elements | 257.8 | 128.9 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 416.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 458.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 291.0 | 2.01× faster |
| fabs | 3 elements | 235.6 | 117.1 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 460.7 | 228.5 | 2.02× faster |
| fmax | 3 elements | 266.9 | 132.1 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 195.9 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,625.0 | 1,791.0 | 2.02× faster |
| arcsinh | 3 elements | 251.0 | 124.0 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 737.9 | 363.7 | 2.03× faster |
| copy | 1,024 elements | 446.9 | 220.0 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 266.6 | 2.03× faster |
| logical or | 3 elements | 260.5 | 127.9 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 568.7 | 279.2 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 204.1 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,611.3 | 788.5 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 426.2 | 208.1 | 2.05× faster |
| operator.xor | 1,024 elements | 464.8 | 226.9 | 2.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 5,916.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.7 | 226.7 | 2.05× faster |
| fmin | 3 elements | 266.9 | 130.2 | 2.05× faster |
| integer less | 1,024 elements, int64 | 426.1 | 207.7 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.8 | 788.7 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 397.7 | 193.5 | 2.06× faster |
| negative | 1,024 elements | 407.7 | 198.2 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 427.8 | 207.9 | 2.06× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 202.1 | 2.06× faster |
| where(condition): 2d | 512 × 2 | 4,441.7 | 2,154.1 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 396.4 | 192.2 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,833.3 | 2,827.1 | 2.06× faster |
| sin out | 512 elements | 1,772.9 | 858.3 | 2.07× faster |
| abs | 1,024 elements | 404.7 | 195.7 | 2.07× faster |
| arctan | 1,024 elements | 3,983.5 | 1,925.4 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,645.8 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 399.0 | 192.6 | 2.07× faster |
| signbit | 1,024 elements | 361.0 | 174.2 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 431.3 | 208.1 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.5 | 1,104.5 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 430.8 | 207.5 | 2.08× faster |
| pow | 1,024 elements | 7,677.6 | 3,695.0 | 2.08× faster |
| power | 1,024 elements | 7,678.8 | 3,692.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.1 | 254.2 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 6,417.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,839.9 | 1,359.3 | 2.09× faster |
| floor divide | 3 elements | 269.4 | 128.9 | 2.09× faster |
| divmod | 1,024 elements | 5,245.6 | 2,507.8 | 2.09× faster |
| frombuffer | 1,024 elements | 156.7 | 74.8 | 2.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 436.7 | 207.8 | 2.10× faster |
| arcsin | 3 elements | 240.0 | 114.2 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,729.5 | 2,250.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| fmin.different | 3 elements | 242.9 | 115.4 | 2.10× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| Array method: astype | 3 elements | 211.9 | 100.6 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| reshape | 1,024 elements | 410.4 | 194.4 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| frombuffer | 3 elements | 156.5 | 74.0 | 2.11× faster |
| integer add | 1,024 elements, int64 | 446.2 | 210.9 | 2.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 468.7 | 2.12× faster |
| integer add | 3 elements, int64 | 256.1 | 120.9 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,816.7 | 7,929.2 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.1 | 107.5 | 2.12× faster |
| invert | 1,024 elements | 397.1 | 187.1 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| radians | 3 elements | 228.6 | 107.6 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 602.1 | 283.4 | 2.12× faster |
| bitwise not | 1,024 elements | 397.1 | 186.9 | 2.12× faster |
| ceil | 1,024 elements | 399.3 | 187.7 | 2.13× faster |
| arctan2 | 1,024 elements | 6,926.7 | 3,254.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.5 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 443.7 | 208.3 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 443.8 | 208.1 | 2.13× faster |
| deg2rad | 3 elements | 229.9 | 107.8 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,795.9 | 841.6 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.9 | 208.0 | 2.13× faster |
| absolute | 1,024 elements | 405.3 | 189.9 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,500.0 | 2.14× faster |
| floor | 1,024 elements | 398.7 | 186.5 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 462.9 | 216.5 | 2.14× faster |
| Output reuse: remainder | 8 × 3, float64 | 527.0 | 245.9 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,233.3 | 1,975.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,791.0 | 5,500.0 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 416.5 | 194.2 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 446.5 | 208.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.5 | 2,250.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,333.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,459.0 | 5,333.0 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 447.5 | 208.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 279.1 | 2.16× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,292.0 | 2.16× faster |
| square | 3 elements | 237.9 | 110.2 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.5 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 412.2 | 190.9 | 2.16× faster |
| bitwise invert | 1,024 elements | 405.1 | 187.2 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 375.0 | 2.17× faster |
| log1p | 3 elements | 240.6 | 111.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,896.0 | 1,334.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 479.5 | 2.17× faster |
| log2 | 3 elements | 238.5 | 109.8 | 2.17× faster |
| integer maximum | 1,024 elements, int64 | 503.5 | 231.5 | 2.17× faster |
| rint | 3 elements | 231.7 | 106.5 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 453.5 | 208.3 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,058.3 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| sign | 1,024 elements | 973.1 | 446.4 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,584.0 | 2.18× faster |
| integer minimum | 1,024 elements, int64 | 506.2 | 231.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,583.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.6 | 179.2 | 2.19× faster |
| Output reuse: positive | 8 × 3, float64 | 260.5 | 118.8 | 2.19× faster |
| concatenate | 3 elements | 388.3 | 176.7 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,542.0 | 5,250.0 | 2.20× faster |
| arctan | 3 elements | 241.3 | 109.6 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 423.4 | 192.3 | 2.20× faster |
| expm1 | 3 elements | 238.3 | 108.1 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 5,250.0 | 2.21× faster |
| log1p | 1,024 elements | 4,581.9 | 2,076.3 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 4,417.0 | 2.21× faster |
| sinh | 3 elements | 241.5 | 109.4 | 2.21× faster |
| log | 3 elements | 238.1 | 107.7 | 2.21× faster |
| log10 | 3 elements | 239.2 | 108.1 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,354.5 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.4 | 187.1 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.1 | 127.3 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.0 | 4,417.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 375.0 | 2.22× faster |
| exp | 3 elements | 236.9 | 106.2 | 2.23× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.5 | 116.7 | 2.23× faster |
| random.rand | 1,024 elements | 3,758.5 | 1,682.9 | 2.23× faster |
| tan | 1,024 elements | 3,555.4 | 1,591.8 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 90.2 | 2.24× faster |
| Array method: min | 1,024 elements | 473.5 | 211.5 | 2.24× faster |
| empty like | 1,024 elements | 208.5 | 93.1 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.3 | 450.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 4,209.0 | 2.24× faster |
| integer subtract | 3 elements, int64 | 254.8 | 113.5 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 912.5 | 406.3 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,229.5 | 2.25× faster |
| integer multiply | 3 elements, int64 | 255.4 | 113.6 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| divide | 3 elements | 253.2 | 112.5 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| Array method: max | 1,024 elements | 471.1 | 209.2 | 2.25× faster |
| true divide | 3 elements | 252.9 | 112.3 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| logical and | 1,024 elements | 1,050.8 | 465.4 | 2.26× faster |
| Array method: all | 1,024 elements | 1,054.2 | 466.8 | 2.26× faster |
| integer operator.invert | 1,024 elements, int64 | 410.3 | 180.7 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,227.1 | 8,885.5 | 2.28× faster |
| copysign | 3 elements | 257.7 | 113.1 | 2.28× faster |
| rad2deg | 3 elements | 228.3 | 100.0 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.6 | 258.3 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,291.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,125.0 | 2.30× faster |
| degrees | 3 elements | 229.5 | 99.9 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,167.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 161.9 | 70.4 | 2.30× faster |
| atleast 1d | 3 elements | 161.7 | 70.2 | 2.30× faster |
| shape | 3 elements | 136.9 | 59.4 | 2.30× faster |
| shape | 1,024 elements | 136.9 | 59.4 | 2.30× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,854.5 | 5,125.0 | 2.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.5 | 695.2 | 2.31× faster |
| Output reuse: var | 512 × 3, float64 | 13,108.3 | 5,662.5 | 2.31× faster |
| operator.divmod | 3 elements | 606.8 | 262.1 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,292.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| isfinite | 3 elements | 238.7 | 102.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,589.6 | 681.5 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,590.0 | 681.6 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,917.0 | 5,104.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 584.0 | 250.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 255.4 | 109.2 | 2.34× faster |
| operator.divmod | 1,024 elements | 2,237.1 | 956.1 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,604.0 | 4,958.5 | 2.34× faster |
| signbit | 3 elements | 231.7 | 99.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 4,875.0 | 2.34× faster |
| integer power | 3 elements, int64 | 255.8 | 109.2 | 2.34× faster |
| isnan | 3 elements | 238.7 | 101.7 | 2.35× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| integer divmod | 1,024 elements, int64 | 2,227.8 | 949.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,895.5 | 5,062.5 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 354.5 | 2.35× faster |
| isinf | 3 elements | 239.4 | 101.7 | 2.35× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| vstack | 1,024 elements | 1,488.3 | 630.8 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| arctan2 | 3 elements | 268.1 | 113.2 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 1,167.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,583.0 | 4,875.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,112.5 | 5,512.5 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,834.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,208.0 | 2.38× faster |
| operator.floordiv | 1,024 elements | 1,626.5 | 683.2 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,610.4 | 5,714.6 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 437.5 | 2.38× faster |
| copy | 3 elements | 282.3 | 118.5 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,597.3 | 670.1 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,270.5 | 1,791.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 895.5 | 375.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 1,770.5 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,620.0 | 9,042.5 | 2.39× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 106.3 | 2.39× faster |
| Arguments: var correction | 512 × 3, float64 | 13,212.5 | 5,525.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,279.2 | 5,543.8 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 271.5 | 113.1 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| right shift | 3 elements | 250.9 | 104.2 | 2.41× faster |
| reshape | 3 elements | 415.8 | 172.1 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.4 | 2.42× faster |
| integer divmod | 3 elements, int64 | 598.2 | 246.9 | 2.42× faster |
| normalize | 1,024 elements | 1,465.4 | 604.7 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 708.5 | 292.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.5 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,277.1 | 525.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,084.0 | 3,729.5 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,222.9 | 912.5 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.5 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| arccos | 3 elements | 236.2 | 96.8 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| Arguments: interp period | 512 elements | 9,275.0 | 3,795.9 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.0 | 1,167.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,084.0 | 3,708.5 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,400.0 | 570.8 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 916.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,916.0 | 2.46× faster |
| copysign | 1,024 elements | 700.8 | 285.0 | 2.46× faster |
| transpose | 1 × 3 | 237.9 | 96.7 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,762.5 | 5,587.5 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 270.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| left shift | 3 elements | 256.0 | 103.6 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,520.5 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,766.7 | 5,564.6 | 2.47× faster |
| logical not | 3 elements | 234.9 | 94.9 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,658.3 | 5,512.5 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,917.0 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| transpose | 16 × 64 | 239.8 | 96.7 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 437.5 | 2.49× faster |
| unravel index | 3 elements | 466.7 | 187.7 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 167.0 | 2.49× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 102.0 | 2.49× faster |
| tan | 3 elements | 234.8 | 94.1 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,435.4 | 575.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| sin | 3 elements | 233.6 | 93.5 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 268.4 | 107.4 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.5 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 5,291.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,770.5 | 3,500.0 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 291.0 | 2.51× faster |
| integer operator.multiply | 3 elements, int64 | 271.2 | 108.1 | 2.51× faster |
| cos | 3 elements | 236.3 | 93.8 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 958.5 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,856.3 | 2,716.7 | 2.52× faster |
| unique: return counts | 512 elements | 7,518.8 | 2,979.2 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.5 | 875.0 | 2.52× faster |
| integer floor divide | 3 elements, int64 | 255.3 | 101.0 | 2.53× faster |
| logical and | 3 elements | 260.4 | 103.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 312.5 | 2.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 258.3 | 2.53× faster |
| squared distance | 1,024 elements | 970.2 | 382.9 | 2.53× faster |
| sign | 3 elements | 235.8 | 93.0 | 2.54× faster |
| column stack | 1,024 elements | 1,881.2 | 740.8 | 2.54× faster |
| integer remainder | 3 elements, int64 | 255.2 | 100.4 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 875.0 | 2.55× faster |
| hypot | 3 elements | 261.5 | 102.6 | 2.55× faster |
| integer mod | 3 elements, int64 | 256.0 | 100.4 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 833.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.5 | 1,791.0 | 2.56× faster |
| nonzero | 3 elements | 337.1 | 131.7 | 2.56× faster |
| integer maximum | 3 elements, int64 | 255.0 | 99.6 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 265.5 | 103.7 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,979.5 | 2,334.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 666.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 254.2 | 2.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 254.2 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 254.1 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 266.5 | 103.5 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,770.5 | 687.5 | 2.58× faster |
| integer minimum | 3 elements, int64 | 254.2 | 98.7 | 2.58× faster |
| integer positive | 3 elements, int64 | 229.3 | 89.0 | 2.58× faster |
| atleast 2d | 1,024 elements | 309.4 | 120.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| atleast 2d | 3 elements | 309.4 | 119.8 | 2.58× faster |
| integer negative | 3 elements, int64 | 227.4 | 88.0 | 2.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 5,208.0 | 2.58× faster |
| bitwise not | 3 elements | 232.2 | 89.8 | 2.59× faster |
| bitwise xor | 3 elements | 256.1 | 99.0 | 2.59× faster |
| count nonzero | 3 elements | 169.8 | 65.6 | 2.59× faster |
| bitwise and | 3 elements | 255.8 | 98.8 | 2.59× faster |
| invert | 3 elements | 232.2 | 89.6 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 916.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| bitwise or | 3 elements | 257.4 | 99.2 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 263.6 | 101.5 | 2.60× faster |
| bitwise invert | 3 elements | 232.6 | 89.4 | 2.60× faster |
| positive | 3 elements | 232.7 | 89.4 | 2.60× faster |
| Output reuse: fmax | 8 × 3, float64 | 402.1 | 154.2 | 2.61× faster |
| isscalar | 3 elements | 472.5 | 180.6 | 2.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.1 | 250.0 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 141.7 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,709.0 | 1,791.0 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.9 | 227.1 | 2.63× faster |
| isscalar | 1,024 elements | 470.0 | 178.5 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.1 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| result type | 3 elements | 134.7 | 51.1 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| integer abs | 3 elements, int64 | 229.7 | 86.8 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| integer absolute | 3 elements, int64 | 231.2 | 87.3 | 2.65× faster |
| unravel index | 1,024 elements | 1,881.7 | 710.2 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 262.5 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.8 | 91.7 | 2.66× faster |
| linalg.norm | 1,024 elements | 824.9 | 310.2 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| in-place power | 1,024 elements | 666.0 | 250.0 | 2.66× faster |
| arcsin | 1,024 elements | 4,508.1 | 1,691.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| count nonzero | 1,024 elements | 514.4 | 192.5 | 2.67× faster |
| searchsorted | 1,024 elements | 8,111.5 | 3,032.7 | 2.67× faster |
| integer not equal | 3 elements, int64 | 254.5 | 95.1 | 2.68× faster |
| maximum | 3 elements | 261.5 | 97.7 | 2.68× faster |
| integer less | 3 elements, int64 | 255.5 | 95.4 | 2.68× faster |
| operator.right shift | 3 elements | 269.4 | 100.5 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 3,916.5 | 2.68× faster |
| diag | 32 elements | 899.2 | 335.4 | 2.68× faster |
| minimum | 3 elements | 261.2 | 97.4 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 256.3 | 95.5 | 2.68× faster |
| integer equal | 3 elements, int64 | 255.3 | 95.1 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,314.6 | 1,975.0 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 270.5 | 2.70× faster |
| integer less equal | 3 elements, int64 | 257.4 | 95.4 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,702.1 | 629.2 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,818.7 | 671.4 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,145.5 | 792.0 | 2.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 358.3 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,695.8 | 625.0 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.5 | 2.71× faster |
| operator.left shift | 3 elements | 270.7 | 99.7 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| integer greater | 3 elements, int64 | 257.7 | 94.8 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,817.6 | 668.3 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,479.1 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 4,979.5 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.0 | 667.1 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| sqrt | 3 elements | 226.1 | 82.6 | 2.74× faster |
| greater equal | 3 elements | 262.6 | 95.9 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.7 | 208.9 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,839.0 | 669.1 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 5,000.0 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.5 | 833.0 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,562.5 | 3,834.0 | 2.75× faster |
| arange | 3 elements | 255.6 | 92.7 | 2.76× faster |
| pow | 3 elements | 273.2 | 99.0 | 2.76× faster |
| integer remainder | 1,024 elements, int64 | 1,841.3 | 667.1 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,791.5 | 4,270.5 | 2.76× faster |
| less equal | 3 elements | 265.0 | 95.9 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,104.5 | 3,291.0 | 2.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 398.0 | 143.8 | 2.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.1 | 667.8 | 2.77× faster |
| greater | 3 elements | 263.1 | 95.0 | 2.77× faster |
| less | 3 elements | 264.5 | 95.5 | 2.77× faster |
| not equal | 3 elements | 263.4 | 95.1 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,271.0 | 3,708.0 | 2.77× faster |
| diagonal | 1 × 3 | 397.3 | 143.3 | 2.77× faster |
| power | 3 elements | 273.4 | 98.5 | 2.78× faster |
| operator.floordiv | 3 elements | 271.8 | 97.9 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 264.5 | 95.2 | 2.78× faster |
| equal | 3 elements | 264.4 | 95.1 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 3,645.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,396.0 | 4,812.5 | 2.78× faster |
| diagonal | 32 × 32 | 399.8 | 143.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.5 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,250.0 | 2.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.5 | 2.80× faster |
| abs | 3 elements | 235.5 | 84.2 | 2.80× faster |
| absolute | 3 elements | 235.3 | 84.1 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,416.0 | 4,792.0 | 2.80× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,887.5 | 2.81× faster |
| vstack | 3 elements | 1,148.8 | 409.0 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 889.6 | 316.6 | 2.81× faster |
| negative | 3 elements | 234.3 | 83.3 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 269.5 | 95.8 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 234.5 | 83.3 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 269.7 | 95.8 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 270.7 | 96.1 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,937.5 | 1,041.0 | 2.82× faster |
| integer operator.positive | 3 elements, int64 | 239.9 | 85.0 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 270.6 | 95.8 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 271.7 | 96.1 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,083.5 | 3,208.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| Array method: astype | 1,024 elements | 647.1 | 228.0 | 2.84× faster |
| ix  | 1,024 elements | 1,302.6 | 458.9 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 271.2 | 95.5 | 2.84× faster |
| column stack | 3 elements | 1,088.5 | 382.5 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.3 | 95.3 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 237.9 | 83.5 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 771.0 | 270.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 570.8 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.0 | 3,042.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,208.0 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,420.9 | 495.8 | 2.87× faster |
| bool | scalar 3 | 162.5 | 56.7 | 2.87× faster |
| floor divide | 1,024 elements | 5,138.4 | 1,792.7 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.2 | 94.6 | 2.87× faster |
| bool | scalar 1,024 | 162.7 | 56.7 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 237.2 | 82.6 | 2.87× faster |
| array | 1,024 elements | 20,073.1 | 6,988.0 | 2.87× faster |
| stack | 1,024 elements | 1,559.1 | 541.8 | 2.88× faster |
| round.decimals | 3 elements | 1,449.6 | 503.5 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| Arguments: searchsorted right | 512 elements | 660.4 | 229.2 | 2.88× faster |
| operator.xor | 3 elements | 272.9 | 94.7 | 2.88× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,116.7 | 733.4 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 3,020.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| take | 1,024 elements | 2,892.9 | 998.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 84.4 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 246.8 | 84.7 | 2.91× faster |
| squeeze | 1 × 3 | 193.8 | 66.5 | 2.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,188.0 | 750.0 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 241.3 | 82.7 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,183.4 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,035.4 | 354.2 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 854.0 | 292.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,000.0 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,483.3 | 504.2 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 834.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 320.8 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.1 | 82.1 | 2.95× faster |
| ceil | 3 elements | 233.5 | 79.1 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 917.0 | 2.95× faster |
| floor | 3 elements | 233.1 | 78.9 | 2.95× faster |
| around.decimals | 3 elements | 1,453.5 | 490.8 | 2.96× faster |
| ix  | 3 elements | 1,290.3 | 435.6 | 2.96× faster |
| random.uniform | 1,024 elements | 5,093.8 | 1,719.4 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,458.0 | 4,541.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,458.5 | 4,541.5 | 2.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.7 | 612.5 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 240.4 | 80.9 | 2.97× faster |
| dot | 1,024 elements | 504.6 | 169.8 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.5 | 750.0 | 2.97× faster |
| matmul | 1,024 elements | 661.6 | 222.5 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| fliplr | 3 elements | 229.4 | 76.9 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,268.7 | 425.0 | 2.99× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 266.6 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.5 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,125.0 | 4,375.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 291.0 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| fliplr | 1,024 elements | 230.8 | 76.7 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,167.0 | 3.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,987.5 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.4 | 1,558.4 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,187.5 | 4,354.5 | 3.03× faster |
| Output reuse: round | 512 × 3, float64 | 808.3 | 266.7 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 747.9 | 245.8 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,270.5 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,834.0 | 4,541.5 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 750.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 4,500.0 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.3 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| determinant | 32 × 32 | 4,891.5 | 1,594.7 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,660.4 | 539.6 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 258.4 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| linalg.det | 32 × 32 | 4,913.5 | 1,593.7 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,500.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,172.9 | 704.1 | 3.09× faster |
| add | 3 elements | 260.9 | 84.5 | 3.09× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 209.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 537.5 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 1,792.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| diff | 1,024 elements | 1,337.9 | 431.9 | 3.10× faster |
| Array method: min | 3 elements | 379.7 | 122.5 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,437.5 | 4,333.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 792.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,334.0 | 750.0 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,375.0 | 4,292.0 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,687.5 | 541.0 | 3.12× faster |
| Array method: max | 3 elements | 378.6 | 121.3 | 3.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 977.1 | 312.5 | 3.13× faster |
| random.rand | 3 elements | 345.4 | 110.4 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.7 | 708.3 | 3.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 997.9 | 318.8 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 958.0 | 3.13× faster |
| diag | 3 elements | 661.7 | 210.8 | 3.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.3 | 687.5 | 3.14× faster |
| logical xor | 1,024 elements | 964.2 | 307.0 | 3.14× faster |
| flatnonzero | 3 elements | 582.9 | 185.4 | 3.14× faster |
| array equiv | 3 elements | 938.5 | 298.3 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| Array method: prod | 3 elements | 440.2 | 139.6 | 3.15× faster |
| inner | 1,024 elements | 610.4 | 193.3 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 310.0 | 98.1 | 3.16× faster |
| hypot | 1,024 elements | 2,273.4 | 718.6 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 304.1 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,104.5 | 2,875.0 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,268.8 | 1,979.1 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,625.0 | 1,458.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.5 | 459.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 583.0 | 3.18× faster |
| positive | 1,024 elements | 626.7 | 196.9 | 3.18× faster |
| frombuffer.offset | 3 elements | 312.9 | 98.3 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 716.7 | 225.0 | 3.19× faster |
| not equal | 1,024 elements | 664.5 | 208.6 | 3.19× faster |
| broadcast arrays | 1,024 elements | 766.0 | 240.4 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 517.9 | 162.5 | 3.19× faster |
| less equal | 1,024 elements | 665.6 | 208.8 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,875.0 | 3.19× faster |
| broadcast arrays | 3 elements | 767.3 | 240.6 | 3.19× faster |
| greater equal | 1,024 elements | 665.3 | 208.6 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 875.0 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,541.7 | 2,362.5 | 3.19× faster |
| equal | 1,024 elements | 666.4 | 208.6 | 3.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,285.4 | 1,027.1 | 3.20× faster |
| greater | 1,024 elements | 665.1 | 207.9 | 3.20× faster |
| less | 1,024 elements | 666.7 | 208.4 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 304.2 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| distance | 1,024 elements | 1,325.4 | 412.6 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| hstack | 1,024 elements | 1,139.8 | 353.5 | 3.22× faster |
| 3D vector negation | pre-existing rows | 246.6 | 76.3 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,104.5 | 959.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 875.0 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,662.5 | 820.8 | 3.24× faster |
| subtract | 3 elements | 258.0 | 79.5 | 3.25× faster |
| eye | 32 × 32 | 1,001.0 | 308.3 | 3.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 345.8 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| moveaxis | 1 × 3 | 1,550.6 | 474.6 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| squared length | 1,024 elements | 523.0 | 160.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 246.9 | 75.5 | 3.27× faster |
| multiply | 3 elements | 260.0 | 79.5 | 3.27× faster |
| moveaxis | 16 × 64 | 1,554.8 | 475.2 | 3.27× faster |
| cumprod | 1,024 elements | 4,481.2 | 1,366.1 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.5 | 1,000.0 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 625.0 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 208.0 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 542.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,562.5 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,709.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.5 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.4 | 666.7 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,128.3 | 4,261.3 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 917.0 | 3.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 458.5 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,541.5 | 4,083.0 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 366.7 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.5 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.5 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,458.5 | 4,042.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,264.6 | 379.1 | 3.34× faster |
| all | 1,024 elements | 1,450.3 | 434.2 | 3.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 459.0 | 3.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,706.2 | 1,395.9 | 3.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 541.5 | 3.39× faster |
| Output reuse: stack | 8 × 3, float64 | 1,512.5 | 445.8 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 350.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.5 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,166.5 | 3,875.0 | 3.40× faster |
| array equiv | 1,024 elements | 1,396.7 | 411.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 216.7 | 3.40× faster |
| rollaxis | 1 × 3 | 389.4 | 114.4 | 3.40× faster |
| rollaxis | 16 × 64 | 389.6 | 114.4 | 3.41× faster |
| int64 | scalar 1,024 | 188.1 | 55.2 | 3.41× faster |
| int64 | scalar 3 | 188.8 | 55.4 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 562.5 | 3.41× faster |
| full | 1,024 elements | 637.3 | 186.9 | 3.41× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,564.6 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,270.5 | 958.0 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.8 | 335.4 | 3.42× faster |
| logical or | 1,024 elements | 1,050.8 | 307.4 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,791.0 | 3.42× faster |
| array equal | 3 elements | 779.8 | 227.9 | 3.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 289.6 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 277.0 | 3.43× faster |
| intp | scalar 3 | 190.0 | 55.4 | 3.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 3,834.0 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,875.0 | 3.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 958.0 | 3.44× faster |
| intp | scalar 1,024 | 189.8 | 55.2 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.5 | 1,792.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 750.0 | 3.44× faster |
| vecdot | 1,024 elements | 622.7 | 180.6 | 3.45× faster |
| operator.matmul | 1,024 elements | 666.7 | 193.3 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 275.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 458.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 541.5 | 3.46× faster |
| 3D vector addition | pre-existing rows | 276.0 | 79.7 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.5 | 1,250.0 | 3.47× faster |
| trace | 32 × 32 | 696.9 | 200.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,625.0 | 3.49× faster |
| 2D vector addition | pre-existing rows | 274.0 | 78.4 | 3.49× faster |
| eye | 2 × 2 | 687.5 | 196.7 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 625.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,354.0 | 958.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.0 | 208.0 | 3.50× faster |
| Array method: prod | 1,024 elements | 1,739.4 | 496.2 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 424.0 | 120.6 | 3.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,333.5 | 1,792.0 | 3.53× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 116.7 | 3.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,833.0 | 1,084.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 1,000.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,346.7 | 1,788.1 | 3.55× faster |
| Array method: any | 3 elements | 711.0 | 200.2 | 3.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 854.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.0 | 1,729.5 | 3.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 125.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 583.5 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 583.0 | 3.57× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 116.6 | 3.57× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 116.6 | 3.57× faster |
| diff | 3 elements | 1,141.9 | 319.4 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,396.0 | 1,229.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,583.0 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.5 | 791.0 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 750.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,709.0 | 3.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,708.3 | 1,312.5 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 2,416.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| where | 1,024 elements | 1,043.8 | 290.5 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.2 | 175.0 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.8 | 429.1 | 3.60× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 114.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 958.0 | 3.61× faster |
| divmod | 3 elements | 607.3 | 168.2 | 3.61× faster |
| full like | 1,024 elements | 743.3 | 205.8 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 542.0 | 3.61× faster |
| 3D vector subtraction | pre-existing rows | 274.2 | 75.8 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 541.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.3 | 75.9 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,183.3 | 1,975.0 | 3.64× faster |
| array equal | 1,024 elements | 1,243.7 | 341.5 | 3.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| 2D vector subtraction | pre-existing rows | 272.4 | 74.4 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 241.7 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,245.8 | 1,972.9 | 3.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,183.3 | 6,583.3 | 3.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,152.1 | 6,568.8 | 3.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.9 | 74.4 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,804.2 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 834.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 417.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 833.0 | 3.70× faster |
| take | 3 elements | 593.1 | 160.2 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,000.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,666.0 | 2,875.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,896.0 | 1,583.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,521.0 | 1,750.0 | 3.73× faster |
| trace | 1 × 3 | 691.0 | 185.4 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,670.8 | 447.9 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,866.7 | 500.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 959.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,437.5 | 3.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 812.5 | 3.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 834.0 | 3.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,542.0 | 1,208.0 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,781.3 | 6,577.1 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,709.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,542.0 | 3.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,797.9 | 6,552.1 | 3.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 792.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.5 | 1,542.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.5 | 1,459.0 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 208.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.5 | 833.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 208.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 208.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,454.2 | 1,433.3 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 216.6 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.5 | 3.82× faster |
| round | 1,024 elements | 760.0 | 199.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 479.5 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,812.5 | 1,520.5 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,472.9 | 1,429.2 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| stack | 3 elements | 1,231.9 | 321.1 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,437.5 | 1,416.0 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,408.4 | 6,608.3 | 3.84× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 270.5 | 3.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,541.0 | 3.85× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 895.5 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 212.5 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 458.0 | 3.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,520.5 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,841.6 | 991.7 | 3.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 968.8 | 250.0 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,508.4 | 6,558.3 | 3.89× faster |
| identity | 32 × 32 | 1,250.6 | 321.5 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,589.5 | 408.3 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| isneginf | 1,024 elements | 1,154.8 | 296.3 | 3.90× faster |
| ones | 1,024 elements | 708.6 | 181.6 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 521.5 | 133.4 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,714.6 | 6,575.0 | 3.91× faster |
| in-place mod | 1,024 elements | 1,959.0 | 500.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.6 | 128.9 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.6 | 133.6 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 709.0 | 3.94× faster |
| expand dims | 1,024 elements | 913.8 | 231.9 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.5 | 133.6 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,858.3 | 6,541.7 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| Arguments: fromiter count | 512 Python integers | 6,102.1 | 1,541.7 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 416.6 | 3.97× faster |
| expand dims | 3 elements | 922.3 | 232.1 | 3.97× faster |
| around | 1,024 elements | 780.6 | 196.0 | 3.98× faster |
| ravel multi index | 3 elements | 600.8 | 150.6 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,666.0 | 417.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.2 | 113.2 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,187.5 | 1,542.0 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 279.2 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,771.0 | 1,437.5 | 4.01× faster |
| broadcast shapes | 3 elements | 757.9 | 188.7 | 4.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.9 | 241.7 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,354.5 | 1,083.0 | 4.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,660.4 | 412.5 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,541.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.1 | 135.7 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 545.4 | 135.2 | 4.03× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 116.7 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,229.5 | 1,542.0 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.5 | 1,417.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 875.0 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 158.4 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.2 | 130.7 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,271.0 | 1,542.0 | 4.07× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 237.5 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.0 | 128.9 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 542.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.4 | 134.5 | 4.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.8 | 128.6 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 916.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.7 | 127.6 | 4.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 2,542.0 | 4.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,520.5 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 233.3 | 4.14× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 233.3 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| fromiter | 1,024 elements | 11,792.1 | 2,838.5 | 4.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 504.2 | 4.17× faster |
| argmax | 1,024 elements | 1,299.0 | 311.2 | 4.17× faster |
| broadcast shapes | 1,024 elements | 787.9 | 188.7 | 4.18× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 233.3 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.4 | 122.8 | 4.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,133.3 | 270.9 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,133.4 | 270.8 | 4.19× faster |
| integer divide | 3 elements, int64 | 534.4 | 127.6 | 4.19× faster |
| cumsum | 1,024 elements | 4,469.2 | 1,067.1 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.0 | 130.3 | 4.20× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 472.9 | 112.5 | 4.20× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 473.0 | 112.5 | 4.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,841.7 | 4,710.3 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 2,000.0 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 750.0 | 4.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 800.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 539.5 | 127.6 | 4.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.0 | 458.0 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,208.3 | 758.4 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.1 | 129.7 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.6 | 4.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.9 | 129.2 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.8 | 187.5 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 491.7 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 166.5 | 4.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 875.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 166.0 | 4.27× faster |
| Array method: mean | 1,024 elements | 1,374.8 | 322.1 | 4.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| interp.unordered | 3 elements | 507.3 | 118.3 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,243.7 | 754.2 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,398.0 | 325.0 | 4.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,208.0 | 4.30× faster |
| ptp | 1,024 elements | 1,509.2 | 350.6 | 4.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,771.0 | 875.0 | 4.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 875.0 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.0 | 124.8 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,292.0 | 1,459.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.2 | 475.0 | 4.32× faster |
| Array method: sum | 3 elements | 382.3 | 88.3 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,416.5 | 1,250.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,813.0 | 875.0 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,099.4 | 4,610.3 | 4.36× faster |
| interp | 3 elements | 507.3 | 116.3 | 4.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,250.0 | 4.37× faster |
| bincount | 1,024 elements | 1,549.0 | 354.6 | 4.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.8 | 187.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| array split | 1,024 elements | 3,541.3 | 805.8 | 4.39× faster |
| identity | 2 × 2 | 929.8 | 211.5 | 4.40× faster |
| meshgrid | two 3-element vectors | 5,817.9 | 1,321.3 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 208.0 | 4.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 541.0 | 4.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 875.0 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 183.4 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,229.2 | 950.0 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,604.5 | 583.5 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 541.0 | 4.47× faster |
| integer operator.true divide | 3 elements, int64 | 543.4 | 121.3 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 291.5 | 4.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.0 | 791.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 166.5 | 4.50× faster |
| split | 1,024 elements | 3,905.0 | 861.2 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,977.1 | 1,095.8 | 4.54× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,394.4 | 305.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| array split | 3 elements | 3,057.3 | 667.1 | 4.58× faster |
| broadcast to | 3 elements | 1,397.1 | 304.8 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,125.0 | 2,208.0 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| prod | 1,024 elements | 2,159.4 | 468.1 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.7 | 462.5 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 520.5 | 4.64× faster |
| 2D vector addition | existing row, tuple as right operand | 452.0 | 97.3 | 4.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 583.0 | 4.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 708.0 | 4.65× faster |
| ones like | 1,024 elements | 868.8 | 186.5 | 4.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 500.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| indices | 32 × 32 | 2,074.2 | 443.5 | 4.68× faster |
| where | 3 elements | 518.5 | 110.8 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,825.0 | 1,454.2 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,562.5 | 545.8 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 625.0 | 4.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 450.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| matmul | 3 elements | 514.7 | 109.1 | 4.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 625.0 | 4.73× faster |
| full | 3 elements | 479.0 | 101.2 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 791.0 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| split | 3 elements | 3,425.0 | 722.1 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.8 | 92.5 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.2 | 475.0 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.8 | 325.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.2 | 94.4 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.4 | 94.0 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.2 | 93.7 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,362.5 | 283.4 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.6 | 1,010.4 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.5 | 333.0 | 4.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 666.0 | 4.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,625.0 | 959.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.6 | 93.4 | 4.82× faster |
| 3D vector addition | existing row, tuple as right operand | 476.4 | 98.7 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 500.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,108.4 | 6,829.2 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| full like | 3 elements | 586.2 | 120.8 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 334.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 709.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,645.5 | 542.0 | 4.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 708.0 | 4.88× faster |
| 2D vector addition | existing row, tuple as left operand | 453.8 | 92.9 | 4.88× faster |
| zeros like | 1,024 elements | 811.5 | 165.7 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.7 | 94.4 | 4.90× faster |
| flatnonzero | 1,024 elements | 2,638.8 | 538.3 | 4.90× faster |
| nonzero | 1,024 elements | 2,383.3 | 485.4 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 458.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.5 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 583.4 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 583.3 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.9 | 96.4 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.5 | 89.3 | 4.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 917.0 | 4.95× faster |
| repeat | 3 elements | 557.1 | 111.9 | 4.98× faster |
| sum | 1,024 elements | 1,045.8 | 209.6 | 4.99× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.6 | 95.7 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 476.4 | 95.4 | 4.99× faster |
| std | 1,024 elements | 5,416.7 | 1,084.6 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 833.3 | 166.6 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.2 | 95.4 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| vecdot | 3 elements | 469.8 | 93.7 | 5.01× faster |
| 3D vector addition | existing row, tuple as left operand | 476.1 | 94.8 | 5.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 154.2 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,771.0 | 1,938.0 | 5.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.0 | 917.0 | 5.04× faster |
| mod | 1,024 elements | 5,226.2 | 1,036.0 | 5.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 395.5 | 5.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.8 | 562.5 | 5.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 687.5 | 5.06× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,256.3 | 445.8 | 5.06× faster |
| zeros like: dtype=int | 512 elements | 843.8 | 166.7 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.0 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.8 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 583.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,937.5 | 1,958.5 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 583.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.2 | 1,206.3 | 5.08× faster |
| remainder | 1,024 elements | 5,265.3 | 1,036.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.6 | 91.2 | 5.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,008.3 | 5,854.1 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| integer operator.matmul | 3 elements, int64 | 495.9 | 96.1 | 5.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 375.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| amin | 1,024 elements | 913.0 | 175.5 | 5.20× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 858.3 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 520.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 584.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 291.5 | 5.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 583.0 | 5.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,791.5 | 917.0 | 5.23× faster |
| amax | 1,024 elements | 911.5 | 174.3 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,858.3 | 354.2 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 458.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,622.9 | 5,787.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 285.4 | 5.30× faster |
| clip | 1,024 elements | 1,891.2 | 356.6 | 5.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,685.5 | 316.7 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,666.5 | 875.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,667.0 | 875.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 584.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 458.5 | 5.36× faster |
| 2D vector cross product | pre-existing rows | 306.3 | 57.1 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.5 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,510.4 | 279.1 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,510.4 | 279.1 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| Array method: any | 1,024 elements | 1,097.1 | 202.5 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Array method: all | 3 elements | 641.4 | 118.3 | 5.42× faster |
| zeros like: dtype=bool | 8 elements | 723.0 | 133.3 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 291.5 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 542.0 | 5.46× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,792.0 | 5.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,041.5 | 917.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,415.8 | 1,530.0 | 5.50× faster |
| interp.unordered | 1,024 elements | 51,858.3 | 9,400.6 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.5 | 542.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 129.2 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,611.9 | 650.0 | 5.56× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 137.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 500.0 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,447.9 | 437.5 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 725.0 | 129.2 | 5.61× faster |
| linspace: dtype=float64 | 512 samples | 3,027.0 | 537.5 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.5 | 542.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,391.7 | 770.9 | 5.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 541.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 270.5 | 5.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 500.0 | 5.71× faster |
| argmin | 3 elements | 613.5 | 106.9 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,645.8 | 1,156.3 | 5.75× faster |
| degrees | 1,024 elements | 1,266.2 | 220.0 | 5.76× faster |
| radians | 1,024 elements | 1,265.8 | 219.4 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,834.0 | 5.77× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 202.1 | 5.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,839.5 | 491.7 | 5.77× faster |
| tile | 1,024 elements | 1,875.6 | 321.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 500.0 | 5.83× faster |
| fabs | 1,024 elements | 1,285.4 | 220.2 | 5.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,085.5 | 1,212.5 | 5.84× faster |
| deg2rad | 1,024 elements | 1,266.2 | 215.9 | 5.86× faster |
| rad2deg | 1,024 elements | 1,266.3 | 215.9 | 5.87× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 300.0 | 5.88× faster |
| argwhere | 1,024 elements | 3,742.5 | 636.2 | 5.88× faster |
| argmax | 3 elements | 612.1 | 104.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,937.5 | 666.0 | 5.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 541.0 | 5.93× faster |
| searchsorted | 3 elements | 570.0 | 95.8 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,229.1 | 372.9 | 5.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.8 | 200.0 | 5.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 583.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,837.5 | 1,304.1 | 6.01× faster |
| Array method: mean | 3 elements | 1,169.8 | 194.0 | 6.03× faster |
| unique: return index | 512 elements | 13,627.1 | 2,254.1 | 6.05× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 291.7 | 6.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,195.9 | 362.5 | 6.06× faster |
| operator.matmul | 3 elements | 516.0 | 85.0 | 6.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 583.0 | 6.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 500.0 | 6.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,547.9 | 418.7 | 6.09× faster |
| inner | 3 elements | 470.8 | 77.3 | 6.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,541.5 | 417.0 | 6.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,854.5 | 792.0 | 6.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,404.2 | 391.6 | 6.14× faster |
| Output reuse: prod | 8 × 3, float64 | 1,129.2 | 183.3 | 6.16× faster |
| hstack | 3 elements | 829.0 | 134.5 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,108.3 | 179.1 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,347.9 | 535.4 | 6.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.5 | 812.5 | 6.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,650.0 | 262.5 | 6.29× faster |
| around | 3 elements | 608.3 | 96.5 | 6.30× faster |
| argsort | 3 elements, non-monotonic | 744.4 | 117.5 | 6.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,645.5 | 416.0 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| mean | 1,024 elements | 1,569.6 | 245.6 | 6.39× faster |
| Output reuse: amax | 8 × 3, float64 | 1,235.4 | 191.7 | 6.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,688.0 | 417.0 | 6.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,345.8 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 458.0 | 6.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.5 | 209.0 | 6.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 417.0 | 6.50× faster |
| unique: return index | 8 elements | 2,602.1 | 400.0 | 6.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 416.0 | 6.51× faster |
| linspace: dtype=int64 | 512 samples | 3,781.3 | 579.1 | 6.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 927.1 | 141.7 | 6.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 708.0 | 6.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.1 | 850.0 | 6.59× faster |
| ones | 3 elements | 539.2 | 81.6 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 364.1 | 54.9 | 6.63× faster |
| dot | 3 elements | 364.1 | 54.8 | 6.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 783.3 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 458.0 | 6.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 416.5 | 6.70× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.1 | 183.4 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 54.2 | 6.70× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 229.5 | 6.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 929.1 | 137.5 | 6.76× faster |
| Output reuse: all | 8 × 3, float64 | 1,158.3 | 170.9 | 6.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,158.3 | 170.9 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.5 | 6.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 150.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.6 | 658.3 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 250.0 | 6.83× faster |
| Arguments: unique options | 512 elements | 20,187.4 | 2,950.0 | 6.84× faster |
| diagflat | 32 elements | 2,519.6 | 368.1 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| round | 3 elements | 584.2 | 84.6 | 6.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,564.6 | 1,816.6 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,021.0 | 292.0 | 6.92× faster |
| ones like | 3 elements | 704.8 | 101.0 | 6.98× faster |
| Output reuse: logical or | 8 × 3, float64 | 931.3 | 133.3 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.5 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,279.1 | 1,750.0 | 7.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 500.0 | 7.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 417.0 | 7.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,352.1 | 1,750.0 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,764.6 | 250.0 | 7.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 304.2 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.5 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 3,402.1 | 479.1 | 7.10× faster |
| squared length | 3 elements | 382.5 | 53.7 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.9 | 53.7 | 7.13× faster |
| isclose | 1,024 elements | 9,724.4 | 1,361.5 | 7.14× faster |
| argmin | 1,024 elements | 1,303.7 | 182.1 | 7.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 381.7 | 53.0 | 7.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 416.5 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,493.8 | 345.8 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 375.0 | 7.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,666.5 | 1,604.5 | 7.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 333.3 | 7.43× faster |
| linspace: dtype=float64 | 8 samples | 2,602.1 | 350.0 | 7.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,506.3 | 6,754.2 | 7.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,841.7 | 379.1 | 7.50× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 400.0 | 7.50× faster |
| isposinf | 1,024 elements | 1,468.8 | 195.0 | 7.53× faster |
| allclose | 1,024 elements | 10,727.9 | 1,424.2 | 7.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.5 | 625.0 | 7.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 200.0 | 7.54× faster |
| outer | 3 elements | 1,080.8 | 143.1 | 7.55× faster |
| cumsum | 3 elements | 848.5 | 112.3 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.4 | 125.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 5,381.2 | 700.0 | 7.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,770.5 | 229.5 | 7.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,512.5 | 195.9 | 7.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,896.0 | 375.0 | 7.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,862.5 | 2,697.9 | 7.73× faster |
| ptp | 3 elements | 1,321.5 | 170.8 | 7.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,562.5 | 458.0 | 7.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,160.4 | 149.1 | 7.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 458.0 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 104.1 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 250.0 | 7.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,148.8 | 529.6 | 7.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,396.0 | 687.5 | 7.85× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,135.5 | 143.8 | 7.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,625.0 | 458.0 | 7.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,333.0 | 417.0 | 7.99× faster |
| random.uniform | 3 elements | 1,057.1 | 132.1 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.7 | 120.8 | 8.00× faster |
| isneginf | 3 elements | 792.7 | 98.3 | 8.06× faster |
| outer | 1,024 elements | 8,638.5 | 1,068.5 | 8.08× faster |
| zeros like | 3 elements | 641.3 | 79.1 | 8.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,375.0 | 416.0 | 8.11× faster |
| linspace: retstep=True | 512 samples | 2,850.0 | 350.0 | 8.14× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 320.8 | 8.18× faster |
| squared distance | 3 elements | 628.0 | 76.7 | 8.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 208.0 | 8.21× faster |
| prod | 3 elements | 845.6 | 102.7 | 8.23× faster |
| 3D vector squared distance | pre-existing rows | 631.2 | 76.6 | 8.24× faster |
| Output reuse: any | 512 × 3, float64 | 4,158.4 | 504.1 | 8.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,658.4 | 200.0 | 8.29× faster |
| linspace: dtype=bool | 8 samples | 2,773.0 | 333.3 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,942.9 | 1,789.2 | 8.35× faster |
| cumprod | 3 elements | 812.3 | 96.7 | 8.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,462.5 | 650.0 | 8.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,227.1 | 145.9 | 8.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 375.0 | 8.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,654.2 | 195.9 | 8.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,645.5 | 1,375.0 | 8.47× faster |
| diagflat | 3 elements | 2,230.2 | 262.9 | 8.48× faster |
| 2D vector squared distance | pre-existing rows | 627.9 | 74.0 | 8.49× faster |
| indices | 2 × 2 | 1,498.5 | 176.2 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,108.3 | 129.2 | 8.58× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| any | 3 elements | 1,111.0 | 127.3 | 8.73× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 277.1 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,214.6 | 252.1 | 8.78× faster |
| Output reuse: take | 512 × 3, float64 | 3,904.2 | 441.6 | 8.84× faster |
| interp.periodic | 3 elements | 5,137.7 | 578.3 | 8.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 250.0 | 9.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 458.0 | 9.28× faster |
| distance | 3 elements | 973.5 | 104.4 | 9.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,292.0 | 459.0 | 9.35× faster |
| 3D vector distance | pre-existing rows | 977.3 | 104.5 | 9.35× faster |
| linspace | 1,024 elements | 2,975.8 | 315.4 | 9.44× faster |
| amin | 3 elements | 821.5 | 86.4 | 9.51× faster |
| amax | 3 elements | 821.7 | 86.4 | 9.51× faster |
| sum | 3 elements | 845.5 | 88.9 | 9.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,362.5 | 352.1 | 9.55× faster |
| 2D vector distance | pre-existing rows | 973.2 | 101.8 | 9.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.4 | 225.0 | 9.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 125.0 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,172.9 | 225.0 | 9.66× faster |
| clip | 3 elements | 1,159.7 | 119.1 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,511.2 | 353.3 | 9.94× faster |
| Output reuse: mean | 8 × 3, float64 | 2,052.1 | 204.1 | 10.05× faster |
| isposinf | 3 elements | 1,012.3 | 99.2 | 10.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,820.8 | 175.0 | 10.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,084.0 | 584.0 | 10.42× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.7 | 100.0 | 10.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.5 | 229.5 | 10.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,562.5 | 625.0 | 10.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,679.1 | 158.3 | 10.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,260.5 | 666.7 | 10.89× faster |
| linalg.norm | 3 elements | 674.8 | 61.7 | 10.94× faster |
| mean | 3 elements | 1,365.4 | 124.2 | 10.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 584.0 | 11.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,521.0 | 584.0 | 11.17× faster |
| 3D vector length (norm) | pre-existing rows | 689.2 | 61.7 | 11.17× faster |
| 2D vector length (norm) | pre-existing rows | 678.1 | 60.7 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.5 | 11.19× faster |
| random.randint | 3 elements | 2,127.1 | 186.7 | 11.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 208.0 | 11.62× faster |
| interp | 1,024 elements | 4,942.3 | 425.2 | 11.62× faster |
| any | 1,024 elements | 1,493.5 | 127.5 | 11.71× faster |
| nansum | 3 elements, finite/NaN | 2,141.7 | 182.1 | 11.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,114.6 | 1,220.8 | 12.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,497.9 | 120.8 | 12.40× faster |
| all | 3 elements | 1,057.9 | 84.4 | 12.53× faster |
| unique: return counts | 8 elements | 4,379.2 | 345.9 | 12.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,568.8 | 200.0 | 12.84× faster |
| Output reuse: var | 8 × 3, float64 | 5,058.4 | 389.6 | 12.98× faster |
| roll | 3 elements | 3,295.8 | 253.3 | 13.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,845.8 | 2,320.9 | 13.29× faster |
| Output reuse: std | 8 × 3, float64 | 5,387.5 | 404.2 | 13.33× faster |
| determinant | 3 × 3 | 1,473.0 | 110.4 | 13.34× faster |
| linalg.det | 3 × 3 | 1,481.8 | 110.3 | 13.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 458.0 | 13.47× faster |
| argwhere | 3 elements | 1,254.2 | 93.0 | 13.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,587.5 | 562.5 | 13.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 459.0 | 13.62× faster |
| tile | 3 elements | 1,612.1 | 116.3 | 13.86× faster |
| Arguments: unique equal nan | 8 elements | 4,350.0 | 312.5 | 13.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,433.4 | 2,254.2 | 13.94× faster |
| normalize | 3 elements | 1,082.4 | 77.2 | 14.02× faster |
| linspace | 3 elements | 2,279.0 | 162.0 | 14.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,864.6 | 131.2 | 14.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,375.0 | 375.0 | 14.33× faster |
| 3D vector normalization | pre-existing rows | 1,115.1 | 76.9 | 14.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,941.6 | 2,322.9 | 14.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,916.5 | 333.0 | 14.76× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,917.0 | 333.0 | 14.77× faster |
| Arguments: unique options | 8 elements | 7,512.5 | 508.3 | 14.78× faster |
| 2D vector normalization | pre-existing rows | 1,113.6 | 75.2 | 14.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 208.0 | 14.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,646.0 | 375.0 | 15.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,743.7 | 445.9 | 15.12× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,210.5 | 333.4 | 15.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,764.6 | 816.7 | 15.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,312.5 | 333.0 | 15.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,339.5 | 145.9 | 16.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,729.5 | 354.5 | 16.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,417.0 | 334.0 | 16.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 334.0 | 16.28× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,958.3 | 1,712.5 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,129.1 | 312.5 | 16.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,139.5 | 1,708.4 | 16.47× faster |
| nanmax | 3 elements, finite/NaN | 1,514.2 | 91.3 | 16.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,772.9 | 1,672.7 | 16.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,112.5 | 1,691.6 | 16.62× faster |
| nanmin | 3 elements, finite/NaN | 1,517.1 | 91.0 | 16.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,562.5 | 333.5 | 16.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,266.7 | 1,683.3 | 16.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,047.9 | 300.0 | 16.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,493.7 | 320.8 | 17.12× faster |
| random.seed | seed value | 1,511.9 | 87.9 | 17.20× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,581.2 | 1,445.8 | 17.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,945.9 | 1,441.7 | 18.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,414.6 | 300.0 | 18.05× faster |
| Arguments: std correction | 8 × 3, float64 | 5,418.8 | 300.0 | 18.06× faster |
| unique | 3 elements | 3,750.0 | 200.4 | 18.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,829.2 | 1,422.9 | 18.86× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,320.8 | 704.2 | 18.92× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,916.6 | 1,416.7 | 19.00× faster |
| Array protocol: contains | 3 int64 elements | 971.0 | 50.5 | 19.23× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 52,008.4 | 2,295.9 | 22.65× faster |
| unique | 1,024 elements | 13,544.6 | 523.2 | 25.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,883.4 | 595.8 | 26.66× faster |
| std | 3 elements | 4,663.5 | 172.3 | 27.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,877.1 | 1,322.3 | 28.64× faster |
| unique: axis=0, return index | 8 × 2 | 12,810.5 | 437.5 | 29.28× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,875.0 | 595.9 | 30.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,204.1 | 5,408.3 | 31.66× faster |
| unique: axis=0, return counts | 512 × 2 | 126,243.7 | 3,927.1 | 32.15× faster |
| unique: axis=0, return counts | 8 × 2 | 14,616.7 | 445.8 | 32.79× faster |
| isclose | 3 elements | 7,415.2 | 215.4 | 34.43× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,012.4 | 3,975.0 | 35.47× faster |
| unique: axis=0, return index | 512 × 2 | 133,583.4 | 3,397.9 | 39.31× faster |
| allclose | 3 elements | 8,369.4 | 122.5 | 68.32× faster |
| cross | 3 elements | 9,524.2 | 81.1 | 117.44× faster |
| 3D vector cross product | pre-existing rows | 9,717.2 | 81.0 | 119.97× faster |
| Array protocol: repr | 3 int64 elements | 9,983.1 | 81.5 | 122.49× faster |
| coplanar | 4 points | 11,752.5 | 49.4 | 237.90× faster |
| coplanar | 1,024 points | 695,604.4 | 1,081.7 | 643.07× faster |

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

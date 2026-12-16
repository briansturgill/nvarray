# nvarray full benchmark (arm64, darwin)

**2026-12-16 08:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.34× faster** · Average nvarray vs NumPy: **5.02× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 60.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.6 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.0 | 2,800.8 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,983.3 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| asarray | 3 elements | 58.5 | 58.3 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,014.5 | 9,920.8 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.2 | 11,837.5 | 1.02× faster |
| Array method: reshape | 1,024 elements | 140.7 | 136.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 217.7 | 207.2 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 205.9 | 193.9 | 1.06× faster |
| Array method: tolist | 3 elements | 110.4 | 100.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,887.1 | 10,716.7 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,566.0 | 46,701.9 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,092.5 | 58,326.3 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 91.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,503.3 | 51,256.9 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,861.5 | 38,580.8 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.6 | 1,071.1 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 157.9 | 130.2 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.4 | 337.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 157.7 | 129.2 | 1.22× faster |
| Array method: reshape | 3 elements | 140.8 | 115.1 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,310.5 | 5,135.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.2 | 137.5 | 1.24× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,320.8 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,806.2 | 5,277.1 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.8 | 104.2 | 1.29× faster |
| arcsinh | 1,024 elements | 7,272.1 | 5,586.5 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 16,916.5 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 575.0 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,812.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 95.9 | 71.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 95.9 | 71.5 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,343.8 | 11,293.8 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,389.6 | 11,295.9 | 1.36× faster |
| zeros | 1,024 elements | 241.8 | 177.1 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,597.9 | 11,370.8 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,485.9 | 1,074.3 | 1.38× faster |
| float64 | scalar 1,024 | 86.3 | 61.9 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,292.0 | 1.40× faster |
| float64 | scalar 3 | 86.3 | 61.5 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 220.8 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,088.7 | 1,432.8 | 1.46× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 312.5 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 318.8 | 216.6 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,167.0 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.5 | 5,167.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 220.9 | 1.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,521.0 | 5,041.0 | 1.49× faster |
| nvarray | 1,024 elements | 242.7 | 160.3 | 1.51× faster |
| sqrt | 1,024 elements | 596.3 | 393.7 | 1.51× faster |
| Output reuse: log10 | 8 × 3, float64 | 331.2 | 216.7 | 1.53× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 225.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,125.0 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 667.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,368.8 | 872.9 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.5 | 4,917.0 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 6,041.5 | 1.59× faster |
| maximum | 1,024 elements | 495.9 | 310.3 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.1 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,937.5 | 1.60× faster |
| iterable | 3 elements | 95.6 | 59.4 | 1.61× faster |
| empty | 1,024 elements | 143.7 | 89.2 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,914.6 | 1,187.8 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 5,792.0 | 1.62× faster |
| log | 1,024 elements | 3,247.1 | 2,001.5 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| zeros | 3 elements | 122.3 | 75.2 | 1.63× faster |
| iterable | 1,024 elements | 96.3 | 59.2 | 1.63× faster |
| minimum | 1,024 elements | 496.5 | 304.8 | 1.63× faster |
| array | 3 elements | 221.1 | 135.4 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,208.3 | 735.5 | 1.64× faster |
| sqrt out | 512 elements | 425.0 | 258.3 | 1.65× faster |
| nvarray | 3 elements | 122.4 | 73.8 | 1.66× faster |
| Array method: flatten | 1,024 elements | 340.1 | 204.2 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,845.8 | 1.67× faster |
| empty | 3 elements | 117.9 | 70.3 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 208.3 | 1.68× faster |
| Array method: copy | 1,024 elements | 338.2 | 201.2 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 254.2 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.4 | 1.69× faster |
| log2 | 1,024 elements | 3,302.1 | 1,936.7 | 1.71× faster |
| ndim | 1,024 elements | 119.6 | 70.0 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.2 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 429.2 | 250.0 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 254.1 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 258.3 | 1.73× faster |
| trunc | 3 elements | 237.1 | 136.9 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 334.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.1 | 158.3 | 1.75× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 212.5 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 143.1 | 81.5 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,022.4 | 1,717.4 | 1.76× faster |
| frombuffer.writable | 3 elements | 143.1 | 81.0 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,937.5 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 541.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.5 | 2,583.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.5 | 375.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 245.8 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 325.0 | 1.78× faster |
| log10 | 1,024 elements | 3,572.1 | 2,001.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,584.0 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,792.0 | 1.79× faster |
| cos | 1,024 elements | 2,848.7 | 1,589.9 | 1.79× faster |
| add | 1,024 elements | 455.5 | 253.7 | 1.80× faster |
| Array method: flatten | 3 elements | 170.8 | 95.1 | 1.80× faster |
| isnan | 1,024 elements | 389.8 | 216.9 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| isfinite | 1,024 elements | 378.5 | 210.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,604.5 | 1.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 587.5 | 325.0 | 1.81× faster |
| isinf | 1,024 elements | 390.4 | 215.6 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 375.0 | 1.81× faster |
| Array method: copy | 3 elements | 168.7 | 93.0 | 1.81× faster |
| subtract | 1,024 elements | 454.8 | 250.7 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,167.0 | 1.81× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 458.0 | 1.82× faster |
| logical not | 1,024 elements | 632.7 | 347.1 | 1.82× faster |
| multiply | 1,024 elements | 455.6 | 249.7 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,125.0 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 454.0 | 247.7 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,770.0 | 1,508.8 | 1.84× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 239.5 | 1.84× faster |
| concatenate | 1,024 elements | 704.8 | 381.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,167.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| fmax | 1,024 elements | 506.9 | 272.3 | 1.86× faster |
| fmin | 1,024 elements | 506.2 | 270.8 | 1.87× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 5,541.0 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,562.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 185.4 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,125.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| mod | 3 elements | 271.0 | 142.8 | 1.90× faster |
| remainder | 3 elements | 271.4 | 142.8 | 1.90× faster |
| right shift | 1,024 elements | 490.3 | 257.7 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 429.2 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.8 | 429.2 | 1.91× faster |
| rint | 1,024 elements | 401.5 | 210.2 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 429.2 | 1.91× faster |
| divide | 1,024 elements | 485.0 | 253.2 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,020.5 | 1.92× faster |
| true divide | 1,024 elements | 485.2 | 253.0 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 158.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.0 | 2,354.1 | 1.92× faster |
| trunc | 1,024 elements | 409.6 | 212.9 | 1.92× faster |
| fmin.different | 1,024 elements | 482.7 | 250.6 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,354.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,375.0 | 1.93× faster |
| sinh | 1,024 elements | 3,495.8 | 1,803.1 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| bitwise xor | 1,024 elements | 449.0 | 231.3 | 1.94× faster |
| left shift | 1,024 elements | 462.1 | 237.8 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.0 | 240.9 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 158.3 | 1.95× faster |
| bitwise or | 1,024 elements | 450.5 | 231.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.4 | 432.4 | 1.95× faster |
| bitwise and | 1,024 elements | 450.4 | 231.0 | 1.95× faster |
| fromiter | 3 elements | 351.5 | 180.2 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 724.5 | 371.2 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.0 | 2,408.3 | 1.95× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 529.2 | 1.96× faster |
| bincount | 3 elements | 234.4 | 119.8 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 289.6 | 1.96× faster |
| arcsinh | 3 elements | 251.0 | 128.1 | 1.96× faster |
| empty like | 3 elements | 176.9 | 90.2 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.1 | 1,645.8 | 1.96× faster |
| operator.right shift | 1,024 elements | 503.2 | 256.0 | 1.97× faster |
| size | 1,024 elements | 147.3 | 74.6 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 527.0 | 266.7 | 1.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 6,000.0 | 1.98× faster |
| Arguments: fromiter count | 8 Python integers | 445.9 | 225.0 | 1.98× faster |
| size | 3 elements | 147.1 | 74.2 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,417.0 | 1.99× faster |
| arccos | 1,024 elements | 4,175.7 | 2,096.2 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,116.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 416.0 | 2.00× faster |
| operator.left shift | 1,024 elements | 473.2 | 235.8 | 2.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 6,042.0 | 2.01× faster |
| Array method: min | 1,024 elements | 463.1 | 229.9 | 2.01× faster |
| arange | 1,024 elements | 427.7 | 212.3 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 404.5 | 200.7 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 195.9 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,729.5 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.8 | 365.2 | 2.03× faster |
| square | 1,024 elements | 407.9 | 201.0 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,454.2 | 2,189.6 | 2.03× faster |
| fabs | 3 elements | 235.8 | 115.8 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 445.8 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 204.2 | 2.04× faster |
| integer abs | 1,024 elements, int64 | 407.0 | 199.4 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 466.6 | 228.4 | 2.04× faster |
| operator.xor | 1,024 elements | 465.7 | 227.5 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 162.5 | 2.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,500.0 | 2.05× faster |
| negative | 1,024 elements | 403.0 | 196.4 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.7 | 227.8 | 2.05× faster |
| copy | 1,024 elements | 445.6 | 216.9 | 2.05× faster |
| fmin | 3 elements | 266.7 | 129.8 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 262.5 | 2.06× faster |
| fmax | 3 elements | 267.3 | 130.0 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 406.2 | 197.5 | 2.06× faster |
| divmod | 1,024 elements | 5,211.0 | 2,531.2 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,622.9 | 788.3 | 2.06× faster |
| abs | 1,024 elements | 407.5 | 197.8 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,708.5 | 4,708.0 | 2.06× faster |
| arctan | 1,024 elements | 3,983.1 | 1,925.0 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 2,825.0 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 2,645.8 | 2.07× faster |
| power | 1,024 elements | 7,678.6 | 3,703.5 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,708.0 | 2.07× faster |
| signbit | 1,024 elements | 358.3 | 172.7 | 2.07× faster |
| arcsin | 3 elements | 240.6 | 115.8 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.2 | 2.08× faster |
| deg2rad | 3 elements | 225.4 | 108.4 | 2.08× faster |
| pow | 1,024 elements | 7,678.1 | 3,692.5 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 200.0 | 2.08× faster |
| integer less equal | 1,024 elements, int64 | 434.1 | 208.4 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 4,520.5 | 2.08× faster |
| integer less | 1,024 elements, int64 | 435.4 | 209.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 4,500.0 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 573.0 | 275.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,642.7 | 788.3 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,729.0 | 4,666.5 | 2.08× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 287.5 | 2.09× faster |
| absolute | 1,024 elements | 411.1 | 196.8 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 459.0 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 731.3 | 350.0 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 438.8 | 209.8 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,870.1 | 1,370.3 | 2.09× faster |
| floor divide | 3 elements | 269.7 | 128.6 | 2.10× faster |
| arctan2 | 1,024 elements | 6,825.7 | 3,254.4 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 437.4 | 208.3 | 2.10× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 439.0 | 208.4 | 2.11× faster |
| integer add | 1,024 elements, int64 | 450.5 | 213.7 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,089.6 | 516.6 | 2.11× faster |
| reshape | 1,024 elements | 408.3 | 193.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,250.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| radians | 3 elements | 228.1 | 107.8 | 2.12× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.2 | 179.2 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| integer maximum | 1,024 elements, int64 | 507.7 | 239.5 | 2.12× faster |
| ceil | 1,024 elements | 398.7 | 188.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,354.5 | 2.12× faster |
| frombuffer | 1,024 elements | 161.0 | 75.8 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.0 | 107.3 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,816.7 | 7,904.2 | 2.13× faster |
| logical xor | 3 elements | 255.7 | 120.1 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 509.7 | 239.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.5 | 2.13× faster |
| bitwise invert | 1,024 elements | 398.5 | 186.8 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 445.4 | 208.7 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 403.9 | 189.2 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 245.8 | 2.14× faster |
| integer add | 3 elements, int64 | 254.5 | 119.1 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,354.5 | 2.14× faster |
| frombuffer | 3 elements | 161.2 | 75.4 | 2.14× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 150.0 | 2.14× faster |
| Array method: astype | 3 elements | 213.7 | 99.9 | 2.14× faster |
| bitwise not | 1,024 elements | 400.9 | 186.9 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 792.0 | 2.16× faster |
| floor | 1,024 elements | 400.2 | 185.4 | 2.16× faster |
| invert | 1,024 elements | 403.3 | 186.7 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,268.8 | 1,975.0 | 2.16× faster |
| divide | 3 elements | 252.1 | 116.6 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 154.1 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 450.2 | 208.1 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 125.0 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 152.1 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.6 | 208.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,825.0 | 841.7 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 345.9 | 2.17× faster |
| logical or | 3 elements | 258.7 | 119.3 | 2.17× faster |
| Output reuse: vecdot | 8 × 3, float64 | 606.2 | 279.2 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 423.3 | 194.9 | 2.17× faster |
| true divide | 3 elements | 254.0 | 116.8 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 452.4 | 208.0 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 417.6 | 191.8 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,666.6 | 3,058.3 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.1 | 208.1 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 454.5 | 208.1 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 275.0 | 2.19× faster |
| expm1 | 3 elements | 238.3 | 108.7 | 2.19× faster |
| rint | 3 elements | 230.4 | 105.0 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 256.2 | 116.7 | 2.20× faster |
| Array method: max | 1,024 elements | 462.3 | 210.5 | 2.20× faster |
| log1p | 3 elements | 242.7 | 110.4 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 416.0 | 2.20× faster |
| arctan | 3 elements | 241.7 | 109.6 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.3 | 208.5 | 2.21× faster |
| sinh | 3 elements | 240.0 | 108.7 | 2.21× faster |
| log1p | 1,024 elements | 4,583.7 | 2,075.8 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,112.5 | 954.2 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 904.2 | 408.4 | 2.21× faster |
| integer floor divide | 1,024 elements, int64 | 1,597.2 | 721.4 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| log | 3 elements | 239.4 | 108.1 | 2.21× faster |
| log10 | 3 elements | 239.4 | 108.1 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.3 | 189.2 | 2.22× faster |
| integer multiply | 3 elements, int64 | 254.8 | 114.8 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| log2 | 3 elements | 240.0 | 107.9 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 467.7 | 210.2 | 2.23× faster |
| fmin.different | 3 elements | 243.1 | 109.2 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| degrees | 3 elements | 225.0 | 100.9 | 2.23× faster |
| exp | 3 elements | 236.5 | 106.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,767.5 | 1,686.0 | 2.23× faster |
| tan | 1,024 elements | 3,559.5 | 1,590.7 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.3 | 450.0 | 2.24× faster |
| operator.floordiv | 1,024 elements | 1,612.7 | 719.3 | 2.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.5 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| concatenate | 3 elements | 401.9 | 178.5 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.8 | 126.9 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| copysign | 3 elements | 258.3 | 114.6 | 2.25× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 112.5 | 2.26× faster |
| squeeze | 1 × 16 × 64 | 203.5 | 90.0 | 2.26× faster |
| logical and | 1,024 elements | 1,053.9 | 465.8 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.0 | 3,958.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,583.0 | 3,792.0 | 2.26× faster |
| operator.divmod | 3 elements | 614.7 | 271.3 | 2.27× faster |
| empty like | 1,024 elements | 204.4 | 90.2 | 2.27× faster |
| integer subtract | 3 elements, int64 | 260.9 | 115.1 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 917.0 | 2.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 366.7 | 2.27× faster |
| Array method: all | 1,024 elements | 1,065.2 | 468.4 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,791.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.5 | 3,937.5 | 2.28× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 1,833.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,062.5 | 5,716.6 | 2.29× faster |
| integer divide | 1,024 elements, int64 | 1,570.4 | 686.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| atleast 1d | 3 elements | 161.7 | 70.6 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 439.6 | 191.7 | 2.29× faster |
| atleast 1d | 1,024 elements | 161.7 | 70.4 | 2.30× faster |
| integer true divide | 1,024 elements, int64 | 1,576.9 | 686.1 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 413.8 | 180.0 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,241.0 | 972.8 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 750.0 | 2.31× faster |
| rad2deg | 3 elements | 228.2 | 98.8 | 2.31× faster |
| integer divmod | 3 elements, int64 | 600.5 | 258.8 | 2.32× faster |
| integer divmod | 1,024 elements, int64 | 2,231.2 | 959.3 | 2.33× faster |
| shape | 1,024 elements | 137.7 | 59.2 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 584.0 | 250.0 | 2.34× faster |
| integer power | 3 elements, int64 | 257.2 | 109.9 | 2.34× faster |
| shape | 3 elements | 138.1 | 59.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 257.7 | 109.8 | 2.35× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,792.0 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,154.1 | 5,600.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 354.5 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,604.5 | 1,104.5 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,256.3 | 5,616.7 | 2.36× faster |
| vstack | 1,024 elements | 1,510.4 | 639.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,598.6 | 676.2 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| arctan2 | 3 elements | 266.1 | 112.3 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,522.9 | 5,704.1 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,079.1 | 5,514.6 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,381.3 | 579.1 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,992.3 | 9,217.3 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 375.0 | 2.39× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 104.1 | 2.40× faster |
| integer maximum | 3 elements, int64 | 254.6 | 105.9 | 2.40× faster |
| copy | 3 elements | 284.0 | 117.5 | 2.42× faster |
| left shift | 3 elements | 254.1 | 105.0 | 2.42× faster |
| normalize | 1,024 elements | 1,460.7 | 603.2 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.0 | 4,312.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,958.0 | 2.43× faster |
| right shift | 3 elements | 253.6 | 104.5 | 2.43× faster |
| integer operator.add | 3 elements, int64 | 274.5 | 113.1 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,937.5 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 334.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.3 | 527.0 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| reshape | 3 elements | 417.9 | 171.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.5 | 375.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 375.0 | 2.44× faster |
| square | 3 elements | 236.9 | 96.9 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 417.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,689.6 | 5,591.6 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 4,125.0 | 2.45× faster |
| integer minimum | 3 elements, int64 | 257.6 | 105.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,917.0 | 3,625.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 4,250.0 | 2.46× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.2 | 104.1 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,062.5 | 431.3 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 265.1 | 107.5 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,610.4 | 5,516.7 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,262.5 | 916.7 | 2.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 875.0 | 354.5 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,764.6 | 5,572.9 | 2.47× faster |
| maximum | 3 elements | 259.5 | 105.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| copysign | 1,024 elements | 704.0 | 284.8 | 2.47× faster |
| signbit | 3 elements | 231.9 | 93.8 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| minimum | 3 elements | 260.0 | 105.0 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,400.0 | 3,795.8 | 2.48× faster |
| around.decimals | 1,024 elements | 1,960.2 | 790.8 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| transpose | 1 × 3 | 239.2 | 96.3 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 266.4 | 107.1 | 2.49× faster |
| transpose | 16 × 64 | 239.6 | 96.3 | 2.49× faster |
| nonzero | 3 elements | 336.0 | 135.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| round.decimals | 1,024 elements | 1,975.0 | 792.1 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 334.0 | 2.50× faster |
| isnan | 3 elements | 238.1 | 95.4 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| arccos | 3 elements | 234.3 | 93.6 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| integer operator.multiply | 3 elements, int64 | 272.8 | 108.9 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,979.5 | 3,583.5 | 2.51× faster |
| unique: return counts | 512 elements | 7,489.5 | 2,979.2 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,166.5 | 4,042.0 | 2.52× faster |
| hypot | 3 elements | 258.3 | 102.4 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 958.0 | 2.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 5,250.0 | 2.52× faster |
| squared distance | 1,024 elements | 969.1 | 383.8 | 2.53× faster |
| count nonzero | 3 elements | 166.3 | 65.8 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 257.6 | 101.9 | 2.53× faster |
| logical and | 3 elements | 258.3 | 102.1 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,645.5 | 3,417.0 | 2.53× faster |
| tan | 3 elements | 234.3 | 92.6 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 579.1 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 312.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 312.5 | 2.53× faster |
| Output reuse: clip | 512 × 3, float64 | 2,218.8 | 875.0 | 2.54× faster |
| cos | 3 elements | 234.6 | 92.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,666.5 | 3,416.5 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 265.8 | 104.7 | 2.54× faster |
| sin | 3 elements | 233.8 | 91.6 | 2.55× faster |
| isfinite | 3 elements | 238.5 | 93.3 | 2.56× faster |
| column stack | 1,024 elements | 1,899.6 | 742.9 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| isinf | 3 elements | 239.2 | 93.5 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,083.5 | 2,375.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 333.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 277.2 | 108.0 | 2.57× faster |
| sign | 3 elements | 234.1 | 91.2 | 2.57× faster |
| integer mod | 3 elements, int64 | 257.0 | 100.1 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 679.1 | 264.5 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| integer remainder | 3 elements, int64 | 257.4 | 100.1 | 2.57× faster |
| unravel index | 3 elements | 470.4 | 182.9 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| integer negative | 3 elements, int64 | 229.9 | 89.2 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,395.5 | 4,417.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 250.0 | 2.58× faster |
| positive | 3 elements | 231.8 | 89.7 | 2.58× faster |
| bitwise not | 3 elements | 227.7 | 88.1 | 2.58× faster |
| bitwise xor | 3 elements | 255.6 | 98.8 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 4,395.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 5,187.5 | 2.59× faster |
| sign | 1,024 elements | 978.2 | 376.9 | 2.60× faster |
| bitwise or | 3 elements | 256.2 | 98.7 | 2.60× faster |
| operator.left shift | 3 elements | 264.3 | 101.8 | 2.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| bitwise and | 3 elements | 256.8 | 98.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| integer positive | 3 elements, int64 | 232.5 | 89.2 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,750.0 | 2.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.9 | 229.1 | 2.61× faster |
| linalg.norm | 1,024 elements | 811.7 | 310.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| atleast 2d | 3 elements | 312.7 | 119.4 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| atleast 2d | 1,024 elements | 313.3 | 119.6 | 2.62× faster |
| bitwise invert | 3 elements | 230.8 | 88.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| invert | 3 elements | 230.6 | 87.9 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.5 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| operator.right shift | 3 elements | 266.9 | 101.7 | 2.62× faster |
| result type | 3 elements | 134.5 | 51.1 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.1 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 917.0 | 2.64× faster |
| integer abs | 3 elements, int64 | 231.8 | 87.9 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| isscalar | 1,024 elements | 469.2 | 177.3 | 2.65× faster |
| isscalar | 3 elements | 469.8 | 177.5 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.1 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 833.0 | 2.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 245.9 | 2.66× faster |
| arcsin | 1,024 elements | 4,505.8 | 1,692.5 | 2.66× faster |
| integer absolute | 3 elements, int64 | 233.8 | 87.8 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,283.3 | 1,979.2 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,583.5 | 4,334.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,121.9 | 3,034.2 | 2.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.5 | 917.0 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 91.7 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 792.0 | 2.68× faster |
| integer less | 3 elements, int64 | 258.1 | 96.1 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 791.0 | 2.69× faster |
| integer pow | 1,024 elements, int64 | 1,816.5 | 674.7 | 2.69× faster |
| unravel index | 1,024 elements | 1,899.8 | 705.6 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,583.5 | 5,041.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,792.0 | 4,375.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.5 | 958.5 | 2.70× faster |
| integer greater | 3 elements, int64 | 259.1 | 96.1 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 4,292.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 833.5 | 2.70× faster |
| integer remainder | 1,024 elements, int64 | 1,820.3 | 674.2 | 2.70× faster |
| diag | 32 elements | 897.3 | 332.3 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,062.5 | 4,833.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.5 | 4,375.0 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,816.1 | 670.2 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,828.0 | 673.6 | 2.71× faster |
| integer less equal | 3 elements, int64 | 257.9 | 95.0 | 2.71× faster |
| integer not equal | 3 elements, int64 | 257.8 | 94.9 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 258.7 | 95.2 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 5,000.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.0 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.1 | 2,479.1 | 2.72× faster |
| operator.floordiv | 3 elements | 268.0 | 98.1 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 792.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,229.0 | 4,834.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| integer equal | 3 elements, int64 | 259.9 | 94.9 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,333.0 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 354.2 | 2.74× faster |
| less | 3 elements | 264.1 | 96.3 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 334.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,825.8 | 665.3 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 264.6 | 96.3 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,792.0 | 4,291.5 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,836.0 | 668.1 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 574.6 | 208.9 | 2.75× faster |
| greater | 3 elements | 263.6 | 95.6 | 2.76× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 148.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,250.0 | 2.77× faster |
| sqrt | 3 elements | 226.0 | 81.6 | 2.77× faster |
| equal | 3 elements | 262.7 | 94.8 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| power | 3 elements | 276.2 | 99.4 | 2.78× faster |
| greater equal | 3 elements | 263.9 | 94.9 | 2.78× faster |
| round.decimals | 3 elements | 1,440.4 | 517.7 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| negative | 3 elements | 233.5 | 83.9 | 2.78× faster |
| pow | 3 elements | 276.6 | 99.2 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 616.7 | 2.79× faster |
| not equal | 3 elements | 264.2 | 94.5 | 2.80× faster |
| flip | 3 elements | 271.5 | 97.1 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.5 | 2.80× faster |
| less equal | 3 elements | 264.8 | 94.7 | 2.80× faster |
| flip | 1,024 elements | 270.6 | 96.7 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| diagonal | 32 × 32 | 403.5 | 143.8 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 208.0 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 312.5 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,520.5 | 1,250.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| arange | 3 elements | 258.3 | 91.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 237.0 | 83.9 | 2.82× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,083.3 | 737.5 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| absolute | 3 elements | 235.4 | 83.3 | 2.83× faster |
| abs | 3 elements | 236.0 | 83.4 | 2.83× faster |
| operator.xor | 3 elements | 271.1 | 95.8 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 236.3 | 83.5 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 708.0 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| Array method: astype | 1,024 elements | 652.5 | 230.3 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,500.0 | 529.2 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| around.decimals | 3 elements | 1,444.0 | 509.0 | 2.84× faster |
| stack | 1,024 elements | 1,574.0 | 554.8 | 2.84× faster |
| ix  | 1,024 elements | 1,300.1 | 457.7 | 2.84× faster |
| diagonal | 1 × 3 | 407.1 | 143.3 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 270.5 | 2.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.3 | 608.4 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 708.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 570.8 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| column stack | 3 elements | 1,099.6 | 384.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,209.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 271.8 | 95.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,208.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| vstack | 3 elements | 1,184.0 | 413.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 291.0 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.4 | 95.7 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 272.2 | 94.7 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,006.3 | 350.0 | 2.88× faster |
| floor divide | 1,024 elements | 5,157.1 | 1,792.2 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 273.4 | 95.0 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 402.0 | 139.6 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 709.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.9 | 95.1 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 272.5 | 94.6 | 2.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.4 | 541.7 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 272.1 | 94.4 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 708.0 | 2.88× faster |
| bool | scalar 3 | 163.1 | 56.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 812.5 | 2.90× faster |
| bool | scalar 1,024 | 163.3 | 56.3 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 833.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| take | 1,024 elements | 2,890.2 | 994.2 | 2.91× faster |
| integer operator.equal | 3 elements, int64 | 275.3 | 94.7 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 933.3 | 320.8 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| logical not | 3 elements | 232.1 | 79.7 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,542.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,583.0 | 2.92× faster |
| Output reuse: multiply | 8 × 3, float64 | 402.0 | 137.5 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,433.4 | 489.6 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,604.0 | 4,645.5 | 2.93× faster |
| integer operator.positive | 3 elements, int64 | 244.6 | 83.5 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 243.9 | 83.2 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 241.7 | 82.4 | 2.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.4 | 616.7 | 2.94× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,125.0 | 2,766.6 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 83.6 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| Arguments: full like shape | 512 × 3, float64 | 968.8 | 329.2 | 2.94× faster |
| matmul | 1,024 elements | 655.2 | 222.6 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 792.0 | 2.95× faster |
| squeeze | 1 × 3 | 194.6 | 66.0 | 2.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 945.9 | 320.8 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 791.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 833.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.3 | 137.5 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,937.5 | 4,375.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,096.7 | 1,723.3 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.5 | 1,000.0 | 2.96× faster |
| floor | 3 elements | 229.6 | 77.6 | 2.96× faster |
| dot | 1,024 elements | 504.8 | 170.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,958.0 | 4,375.0 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 1,250.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.2 | 82.3 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 4,417.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,645.5 | 4,584.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 242.7 | 81.5 | 2.98× faster |
| ceil | 3 elements | 231.6 | 77.7 | 2.98× faster |
| ix  | 3 elements | 1,297.8 | 435.1 | 2.98× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.9 | 325.0 | 2.99× faster |
| determinant | 32 × 32 | 4,776.5 | 1,598.8 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 4,417.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 209.0 | 2.99× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 209.0 | 2.99× faster |
| Arguments: ones like shape | 512 × 3, float64 | 960.5 | 320.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 291.5 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 270.5 | 3.00× faster |
| fliplr | 3 elements | 230.4 | 76.7 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| diag | 3 elements | 649.2 | 216.0 | 3.01× faster |
| Array method: max | 3 elements | 368.5 | 122.6 | 3.01× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,052.0 | 350.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,810.0 | 1,600.0 | 3.01× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,030.2 | 6,653.7 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 220.8 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,562.5 | 3,167.0 | 3.02× faster |
| add | 3 elements | 258.2 | 85.5 | 3.02× faster |
| Array method: min | 3 elements | 369.4 | 122.2 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 416.6 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 243.8 | 80.4 | 3.03× faster |
| Output reuse: round | 512 × 3, float64 | 810.5 | 266.7 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.4 | 1,554.2 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 792.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 541.7 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,654.2 | 541.7 | 3.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 260.5 | 3.05× faster |
| fliplr | 1,024 elements | 233.7 | 76.5 | 3.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 133.4 | 3.06× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 792.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 500.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,312.5 | 750.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,500.0 | 3.08× faster |
| array equiv | 3 elements | 938.3 | 304.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,208.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,979.5 | 3,209.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 750.0 | 3.11× faster |
| random.rand | 3 elements | 343.7 | 110.4 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| diff | 1,024 elements | 1,347.1 | 431.9 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 1,750.0 | 3.12× faster |
| broadcast arrays | 3 elements | 753.3 | 241.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 958.0 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 758.4 | 241.7 | 3.14× faster |
| broadcast arrays | 1,024 elements | 756.5 | 240.8 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 291.5 | 3.14× faster |
| distance | 1,024 elements | 1,303.9 | 414.9 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 583.0 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 687.5 | 3.15× faster |
| Array method: prod | 3 elements | 447.5 | 142.1 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| inner | 1,024 elements | 611.0 | 193.8 | 3.15× faster |
| subtract | 3 elements | 256.3 | 81.1 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| hypot | 1,024 elements | 2,274.1 | 718.7 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,241.7 | 1,970.9 | 3.17× faster |
| hstack | 1,024 elements | 1,143.1 | 360.9 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 321.3 | 101.3 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,529.2 | 2,370.8 | 3.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,481.3 | 1,095.9 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 321.5 | 101.0 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 209.0 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,292.0 | 4,167.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.3 | 700.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.5 | 3.20× faster |
| greater | 1,024 elements | 669.3 | 209.3 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,208.0 | 2,875.0 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 225.0 | 3.20× faster |
| less | 1,024 elements | 669.4 | 208.8 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| flatnonzero | 3 elements | 588.8 | 183.5 | 3.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.2 | 1,029.2 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,395.5 | 4,167.0 | 3.21× faster |
| not equal | 1,024 elements | 669.5 | 208.2 | 3.22× faster |
| equal | 1,024 elements | 669.3 | 208.1 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 3,542.0 | 3.22× faster |
| positive | 1,024 elements | 632.0 | 196.4 | 3.22× faster |
| greater equal | 1,024 elements | 669.6 | 208.0 | 3.22× faster |
| less equal | 1,024 elements | 670.0 | 208.0 | 3.22× faster |
| moveaxis | 1 × 3 | 1,571.2 | 487.7 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 675.0 | 3.22× faster |
| moveaxis | 16 × 64 | 1,573.5 | 488.1 | 3.22× faster |
| logical xor | 1,024 elements | 967.7 | 299.9 | 3.23× faster |
| multiply | 3 elements | 257.5 | 79.8 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,229.0 | 1,000.0 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 625.0 | 3.23× faster |
| eye | 32 × 32 | 1,006.5 | 311.3 | 3.23× faster |
| 3D vector negation | pre-existing rows | 245.5 | 75.9 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.5 | 2,833.0 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 522.5 | 161.2 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 937.5 | 3.24× faster |
| squared length | 1,024 elements | 519.7 | 160.2 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 3,542.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D vector negation | pre-existing rows | 245.6 | 75.5 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.5 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,542.0 | 3,542.0 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,416.5 | 3,500.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 854.5 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.5 | 3,958.5 | 3.28× faster |
| cumprod | 1,024 elements | 4,480.2 | 1,365.5 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,664.6 | 810.5 | 3.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,145.8 | 348.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 366.7 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 3,937.5 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,144.2 | 4,267.0 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 854.5 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 917.0 | 3.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.0 | 125.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 416.0 | 125.0 | 3.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,200.0 | 1,562.5 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,666.0 | 500.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| all | 1,024 elements | 1,456.0 | 435.2 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 958.0 | 3.35× faster |
| array equiv | 1,024 elements | 1,403.7 | 419.0 | 3.35× faster |
| count nonzero | 1,024 elements | 514.4 | 153.3 | 3.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 229.5 | 3.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,666.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 583.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 917.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,150.0 | 341.7 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,667.0 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,812.5 | 3,500.0 | 3.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,333.0 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,183.3 | 350.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 209.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,020.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 541.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 3,500.0 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 3,500.0 | 3.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 833.5 | 3.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 375.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 216.7 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,020.5 | 2,645.5 | 3.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,625.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.0 | 1,812.5 | 3.41× faster |
| vecdot | 1,024 elements | 619.0 | 181.2 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,958.0 | 3,500.0 | 3.42× faster |
| rollaxis | 1 × 3 | 388.5 | 113.7 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,791.5 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,762.5 | 1,391.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| intp | scalar 3 | 190.0 | 55.4 | 3.43× faster |
| rollaxis | 16 × 64 | 390.4 | 113.5 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,167.0 | 1,792.0 | 3.44× faster |
| int64 | scalar 1,024 | 189.4 | 55.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 645.9 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 2,535.5 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,510.4 | 437.5 | 3.45× faster |
| trace | 32 × 32 | 692.1 | 200.2 | 3.46× faster |
| operator.matmul | 1,024 elements | 671.2 | 194.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,770.5 | 1,667.0 | 3.46× faster |
| 3D vector addition | pre-existing rows | 278.0 | 80.3 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.0 | 3.47× faster |
| logical or | 1,024 elements | 1,054.6 | 303.9 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 750.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,645.5 | 1,625.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,084.0 | 1,750.0 | 3.48× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,000.0 | 3.48× faster |
| eye | 2 × 2 | 686.7 | 197.3 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 562.5 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,958.0 | 2,854.0 | 3.49× faster |
| Array method: prod | 1,024 elements | 1,769.6 | 506.5 | 3.49× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,020.5 | 292.0 | 3.49× faster |
| array equal | 3 elements | 802.5 | 229.6 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 583.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,646.0 | 1,604.5 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 252.1 | 3.52× faster |
| full | 1,024 elements | 655.0 | 186.0 | 3.52× faster |
| 2D vector addition | pre-existing rows | 277.4 | 78.6 | 3.53× faster |
| Array method: any | 3 elements | 726.5 | 205.8 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,250.0 | 3.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 625.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 459.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 541.0 | 3.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,354.5 | 1,792.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,208.5 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 427.6 | 120.2 | 3.56× faster |
| diff | 3 elements | 1,138.5 | 320.0 | 3.56× faster |
| divmod | 3 elements | 610.5 | 171.2 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.1 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,084.0 | 584.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,354.5 | 1,500.0 | 3.57× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 76.9 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 604.5 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.7 | 122.9 | 3.61× faster |
| intp | scalar 1,024 | 201.0 | 55.6 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,735.4 | 1,308.3 | 3.62× faster |
| in-place mod | 1,024 elements | 1,959.0 | 541.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 2,375.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| meshgrid | two 32-element vectors | 6,523.1 | 1,794.4 | 3.64× faster |
| 2D vector subtraction | pre-existing rows | 273.1 | 75.1 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,173.0 | 1,970.8 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,312.5 | 1,459.0 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 637.5 | 175.0 | 3.64× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.1 | 75.1 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| where | 1,024 elements | 1,052.3 | 287.8 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,583.5 | 3.66× faster |
| 3D vector subtraction | pre-existing rows | 279.9 | 76.5 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,604.5 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| int64 | scalar 3 | 200.8 | 54.8 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.5 | 1,000.0 | 3.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,241.7 | 1,972.9 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,770.5 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,770.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,583.0 | 3.67× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 833.5 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,641.6 | 1,804.2 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,258.3 | 6,575.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 812.5 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 208.5 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 834.0 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,316.7 | 6,575.0 | 3.70× faster |
| isneginf | 1,024 elements | 1,146.5 | 309.8 | 3.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 833.0 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 416.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 2,854.5 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,575.0 | 422.9 | 3.72× faster |
| full like | 1,024 elements | 766.9 | 205.6 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.3 | 216.6 | 3.73× faster |
| array equal | 1,024 elements | 1,277.3 | 341.9 | 3.74× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 110.4 | 3.74× faster |
| trace | 1 × 3 | 688.5 | 184.2 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.1 | 495.9 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 833.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 583.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,416.5 | 1,437.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,667.0 | 1,500.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.5 | 1,709.0 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,812.5 | 6,562.5 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 583.0 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 208.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 833.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 208.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 791.0 | 208.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| take | 3 elements | 588.8 | 154.8 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,437.5 | 1,429.2 | 3.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,873.0 | 6,535.4 | 3.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,083.0 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 216.6 | 3.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| repeat | 1,024 elements | 1,282.9 | 336.7 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.5 | 1,417.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.4 | 132.2 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.0 | 3.82× faster |
| identity | 32 × 32 | 1,243.1 | 324.8 | 3.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,691.7 | 441.7 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,541.0 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,468.7 | 1,425.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,520.5 | 916.5 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.6 | 108.4 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,385.5 | 6,597.9 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 584.0 | 3.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 583.5 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.0 | 895.5 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,566.6 | 6,616.6 | 3.86× faster |
| ones | 1,024 elements | 700.8 | 181.3 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,583.0 | 3.87× faster |
| stack | 3 elements | 1,236.1 | 319.3 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.5 | 1,604.5 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,520.5 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.1 | 134.6 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,167.0 | 1,583.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,756.3 | 6,595.8 | 3.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,583.0 | 917.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,583.5 | 916.0 | 3.91× faster |
| Output reuse: prod | 512 × 3, float64 | 3,883.3 | 991.6 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 527.1 | 133.8 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,583.5 | 3.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,912.5 | 6,562.5 | 3.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 791.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.0 | 133.8 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| around | 1,024 elements | 802.9 | 202.1 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 1,537.5 | 3.98× faster |
| integer true divide | 3 elements, int64 | 532.7 | 133.9 | 3.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,618.7 | 406.3 | 3.98× faster |
| round | 1,024 elements | 762.5 | 191.0 | 3.99× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.0 | 132.5 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.9 | 136.2 | 4.01× faster |
| broadcast shapes | 1,024 elements | 752.3 | 187.3 | 4.02× faster |
| expand dims | 3 elements | 927.1 | 230.8 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| ravel multi index | 3 elements | 605.8 | 150.6 | 4.02× faster |
| expand dims | 1,024 elements | 930.6 | 231.3 | 4.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 875.0 | 4.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.4 | 112.6 | 4.05× faster |
| broadcast shapes | 3 elements | 756.9 | 186.7 | 4.05× faster |
| ptp | 1,024 elements | 1,507.9 | 371.9 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,042.0 | 750.0 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 551.8 | 136.0 | 4.06× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,354.5 | 1,312.5 | 4.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.8 | 128.5 | 4.08× faster |
| integer divide | 3 elements, int64 | 547.8 | 134.1 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.5 | 135.1 | 4.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 834.0 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,209.0 | 2,000.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.1 | 125.1 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.0 | 128.9 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 528.9 | 127.8 | 4.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 458.0 | 4.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,656.3 | 400.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 166.0 | 4.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.5 | 875.0 | 4.14× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,041.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 541.0 | 4.16× faster |
| fromiter | 1,024 elements | 11,803.8 | 2,835.8 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,291.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 250.0 | 4.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 2,500.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.0 | 2,500.0 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 458.0 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.4 | 187.5 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.6 | 130.9 | 4.19× faster |
| cumsum | 1,024 elements | 4,465.8 | 1,065.2 | 4.19× faster |
| argmax | 1,024 elements | 1,321.5 | 315.2 | 4.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,677.1 | 400.0 | 4.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 833.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 604.5 | 4.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| Array method: sum | 3 elements | 372.1 | 88.3 | 4.21× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 750.0 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.7 | 187.5 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,850.4 | 4,701.2 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 968.7 | 229.2 | 4.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 968.8 | 229.2 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,212.5 | 758.3 | 4.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,187.5 | 752.1 | 4.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.5 | 130.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 795.8 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.2 | 126.7 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,141.7 | 268.7 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 110.5 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 708.0 | 166.0 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.1 | 129.5 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,139.6 | 266.6 | 4.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.5 | 493.8 | 4.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,749.5 | 875.0 | 4.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,208.0 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 479.1 | 4.30× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 150.0 | 4.31× faster |
| interp.unordered | 3 elements | 498.5 | 115.6 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,312.5 | 1,459.0 | 4.33× faster |
| identity | 2 × 2 | 917.7 | 212.1 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,541.0 | 584.0 | 4.35× faster |
| Array method: mean | 1,024 elements | 1,406.0 | 322.7 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,128.3 | 4,617.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,418.7 | 325.0 | 4.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 791.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| bincount | 1,024 elements | 1,549.4 | 353.5 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,083.0 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,047.9 | 466.6 | 4.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.7 | 185.4 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 606.2 | 137.5 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 604.5 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 553.3 | 125.4 | 4.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 792.0 | 4.42× faster |
| interp | 3 elements | 511.3 | 115.6 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 791.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 542.0 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| array split | 1,024 elements | 3,604.2 | 807.1 | 4.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.0 | 4.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 833.5 | 4.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,233.3 | 945.8 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 604.5 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 604.5 | 4.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,334.0 | 520.5 | 4.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,995.9 | 1,112.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| meshgrid | two 3-element vectors | 5,969.6 | 1,317.5 | 4.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 708.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| broadcast to | 3 elements | 1,381.9 | 304.8 | 4.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| broadcast to | 1,024 elements | 1,390.0 | 304.8 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| split | 1,024 elements | 3,938.1 | 861.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D vector addition | existing row, tuple as right operand | 456.1 | 99.7 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 520.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.2 | 458.4 | 4.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,167.0 | 2,187.5 | 4.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,520.5 | 542.0 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,787.5 | 1,458.4 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| array split | 3 elements | 3,103.1 | 666.5 | 4.66× faster |
| prod | 1,024 elements | 2,176.7 | 466.9 | 4.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,562.5 | 547.9 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 541.5 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,368.7 | 291.6 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.1 | 95.8 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.0 | 4.72× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,243.7 | 475.0 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 458.5 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 687.5 | 145.5 | 4.73× faster |
| amin | 1,024 elements | 917.8 | 194.2 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 541.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 917.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| split | 3 elements | 3,446.9 | 724.4 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 416.0 | 4.76× faster |
| ones like | 1,024 elements | 881.0 | 185.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| zeros like | 1,024 elements | 794.2 | 166.6 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.7 | 92.2 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.2 | 95.3 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 583.0 | 4.79× faster |
| matmul | 3 elements | 517.7 | 108.0 | 4.79× faster |
| indices | 32 × 32 | 2,133.5 | 444.6 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| full | 3 elements | 490.4 | 102.1 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 667.0 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.2 | 91.6 | 4.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.6 | 437.5 | 4.84× faster |
| vecdot | 3 elements | 468.1 | 96.7 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 459.1 | 94.8 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,875.0 | 1,006.3 | 4.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,066.7 | 6,816.7 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 479.7 | 98.8 | 4.86× faster |
| where | 3 elements | 522.0 | 107.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.7 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.2 | 93.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 584.0 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 166.7 | 4.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,577.1 | 320.8 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 583.3 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 270.5 | 4.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 625.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,083.5 | 625.0 | 4.93× faster |
| 2D vector addition | existing row, tuple as left operand | 458.4 | 92.9 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.4 | 96.4 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 708.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 917.0 | 4.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.0 | 917.0 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.5 | 93.6 | 4.96× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,804.2 | 562.5 | 4.99× faster |
| sum | 1,024 elements | 1,045.6 | 209.7 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.5 | 917.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 481.5 | 96.3 | 5.00× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,792.0 | 1,958.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 270.5 | 5.01× faster |
| full like | 3 elements | 606.2 | 121.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.5 | 93.1 | 5.02× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,833.5 | 1,958.0 | 5.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.5 | 916.0 | 5.03× faster |
| mod | 1,024 elements | 5,227.6 | 1,038.5 | 5.03× faster |
| repeat | 3 elements | 563.3 | 111.9 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.8 | 94.9 | 5.05× faster |
| remainder | 1,024 elements | 5,241.7 | 1,038.3 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 483.6 | 95.6 | 5.06× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.6 | 1,312.5 | 5.06× faster |
| 3D vector addition | existing row, tuple as left operand | 480.9 | 95.0 | 5.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.8 | 5.07× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.3 | 154.2 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.0 | 5.09× faster |
| integer operator.matmul | 3 elements, int64 | 496.1 | 96.8 | 5.13× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,027.1 | 5,858.3 | 5.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.0 | 604.5 | 5.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 604.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 584.0 | 5.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.8 | 441.7 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| in-place left shift | 3 elements | 541.5 | 104.5 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 854.2 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 347.9 | 5.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 542.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 270.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,875.0 | 5.24× faster |
| amax | 1,024 elements | 918.4 | 175.1 | 5.25× faster |
| clip | 1,024 elements | 1,874.7 | 357.3 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 562.5 | 5.26× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,664.6 | 5,829.2 | 5.26× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,666.7 | 316.6 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 302.8 | 57.2 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,642.9 | 498.3 | 5.30× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,812.5 | 5.31× faster |
| nonzero | 1,024 elements | 2,390.8 | 450.2 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| Output reuse: stack | 512 × 3, float64 | 6,135.4 | 1,150.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 854.5 | 5.34× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 133.3 | 5.35× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 562.5 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,416.0 | 1,000.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,416.7 | 445.8 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,518.7 | 279.2 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,500.0 | 275.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 542.0 | 5.46× faster |
| Array method: all | 3 elements | 650.2 | 119.0 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 752.1 | 137.5 | 5.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,291.5 | 417.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,512.5 | 275.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,442.9 | 1,533.3 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,917.0 | 708.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 792.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,611.2 | 650.0 | 5.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 625.0 | 5.57× faster |
| interp.unordered | 1,024 elements | 52,037.1 | 9,342.9 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,416.0 | 792.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,800.0 | 500.0 | 5.60× faster |
| linspace: dtype=float64 | 512 samples | 3,012.5 | 535.4 | 5.63× faster |
| Array method: any | 1,024 elements | 1,149.2 | 204.2 | 5.63× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,875.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,395.8 | 770.8 | 5.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,037.5 | 1,233.3 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 437.5 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 417.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| rad2deg | 1,024 elements | 1,271.0 | 220.7 | 5.76× faster |
| deg2rad | 1,024 elements | 1,268.1 | 220.1 | 5.76× faster |
| degrees | 1,024 elements | 1,268.2 | 219.8 | 5.77× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,743.7 | 648.0 | 5.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 500.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| radians | 1,024 elements | 1,269.8 | 217.2 | 5.85× faster |
| tile | 1,024 elements | 1,901.9 | 324.2 | 5.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 500.0 | 5.88× faster |
| fabs | 1,024 elements | 1,287.1 | 218.7 | 5.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.5 | 812.5 | 5.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.5 | 416.5 | 5.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,938.0 | 667.0 | 5.90× faster |
| argmax | 3 elements | 645.0 | 109.2 | 5.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 583.0 | 5.93× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,154.2 | 362.5 | 5.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,179.2 | 366.7 | 5.94× faster |
| searchsorted | 3 elements | 572.5 | 96.3 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Array method: mean | 3 elements | 1,208.1 | 202.5 | 5.97× faster |
| inner | 3 elements | 467.5 | 78.3 | 5.97× faster |
| unique: return index | 512 elements | 13,627.1 | 2,279.2 | 5.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,195.8 | 200.0 | 5.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.0 | 6.00× faster |
| argwhere | 1,024 elements | 3,765.1 | 624.9 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,391.6 | 395.9 | 6.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 291.6 | 6.04× faster |
| operator.matmul | 3 elements | 519.4 | 85.4 | 6.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 520.5 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| around | 3 elements | 619.8 | 101.7 | 6.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 200.0 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,554.2 | 416.7 | 6.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 287.5 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 156.2 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 229.5 | 6.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 209.0 | 6.18× faster |
| hstack | 3 elements | 828.7 | 134.0 | 6.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.8 | 177.1 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,337.5 | 537.5 | 6.21× faster |
| argmin | 3 elements | 650.8 | 103.3 | 6.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 183.3 | 6.32× faster |
| argsort | 3 elements, non-monotonic | 717.1 | 113.3 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 458.0 | 6.37× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,060.4 | 1,579.2 | 6.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.5 | 416.5 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.4 | 191.7 | 6.43× faster |
| linspace: dtype=int64 | 512 samples | 3,741.7 | 579.1 | 6.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 1,337.5 | 6.49× faster |
| diagflat | 32 elements | 2,452.7 | 377.9 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 542.0 | 6.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,145.5 | 792.0 | 6.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 625.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 416.0 | 6.51× faster |
| mean | 1,024 elements | 1,606.3 | 246.0 | 6.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 542.0 | 6.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| 3D vector dot product | pre-existing rows | 362.4 | 55.3 | 6.55× faster |
| dot | 3 elements | 362.9 | 55.2 | 6.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| unique: return index | 8 elements | 2,589.6 | 391.6 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 845.8 | 6.62× faster |
| 2D vector dot product | pre-existing rows | 362.3 | 54.6 | 6.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 708.0 | 6.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,852.0 | 1,175.0 | 6.68× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.8 | 779.1 | 6.70× faster |
| Output reuse: amin | 8 × 3, float64 | 1,231.2 | 183.3 | 6.72× faster |
| ones | 3 elements | 541.1 | 80.5 | 6.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,008.4 | 150.0 | 6.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,483.3 | 658.3 | 6.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 939.6 | 137.5 | 6.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.8 | 137.5 | 6.88× faster |
| round | 3 elements | 582.8 | 84.7 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,354.1 | 2,954.2 | 6.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,179.2 | 170.8 | 6.90× faster |
| Output reuse: any | 8 × 3, float64 | 1,181.2 | 170.9 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 292.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 292.0 | 6.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,608.4 | 1,816.6 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 417.0 | 6.99× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,166.7 | 166.7 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 500.0 | 7.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,762.5 | 250.0 | 7.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,283.3 | 1,741.7 | 7.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,356.3 | 1,747.9 | 7.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,456.2 | 345.9 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.5 | 7.10× faster |
| ones like | 3 elements | 699.2 | 98.3 | 7.11× faster |
| isclose | 1,024 elements | 9,722.7 | 1,365.0 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.5 | 53.7 | 7.12× faster |
| squared length | 3 elements | 382.0 | 53.6 | 7.13× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,170.8 | 304.1 | 7.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.5 | 709.0 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 709.0 | 7.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,291.5 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 381.8 | 53.0 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,666.0 | 1,604.5 | 7.27× faster |
| linspace: dtype=bool | 512 samples | 3,402.1 | 466.7 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 417.0 | 7.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,435.4 | 333.3 | 7.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,354.5 | 458.5 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 952.1 | 129.2 | 7.37× faster |
| argmin | 1,024 elements | 1,324.4 | 179.4 | 7.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 270.5 | 7.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 375.0 | 7.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,429.1 | 6,770.8 | 7.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,829.2 | 379.2 | 7.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| linspace: dtype=float64 | 8 samples | 2,566.7 | 341.7 | 7.51× faster |
| allclose | 1,024 elements | 10,720.2 | 1,425.4 | 7.52× faster |
| ptp | 3 elements | 1,303.3 | 173.1 | 7.53× faster |
| linspace: dtype=int64 | 8 samples | 2,954.2 | 391.7 | 7.54× faster |
| outer | 3 elements | 1,079.6 | 142.7 | 7.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,052.1 | 1,579.2 | 7.63× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,877.0 | 2,722.9 | 7.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 458.5 | 7.68× faster |
| cumsum | 3 elements | 850.4 | 110.4 | 7.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 229.5 | 7.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,514.6 | 195.9 | 7.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 458.0 | 7.78× faster |
| vector norm: ord=1, axis=0 | 8 elements | 975.0 | 125.0 | 7.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,171.3 | 149.1 | 7.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,186.5 | 531.5 | 7.88× faster |
| isposinf | 1,024 elements | 1,478.1 | 187.5 | 7.88× faster |
| Arguments: interp period | 8 elements | 5,458.4 | 691.7 | 7.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,583.4 | 200.0 | 7.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 102.1 | 7.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,333.0 | 417.0 | 7.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,334.0 | 667.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 416.5 | 8.00× faster |
| random.uniform | 3 elements | 1,065.4 | 132.7 | 8.03× faster |
| outer | 1,024 elements | 8,617.5 | 1,071.3 | 8.04× faster |
| squared distance | 3 elements | 622.1 | 76.8 | 8.10× faster |
| diagflat | 3 elements | 2,165.0 | 263.8 | 8.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 118.8 | 8.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,231.2 | 150.0 | 8.21× faster |
| zeros like | 3 elements | 634.2 | 77.1 | 8.23× faster |
| var | 1,024 elements | 5,171.9 | 627.9 | 8.24× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,650.0 | 200.0 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 634.5 | 76.8 | 8.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,150.0 | 500.0 | 8.30× faster |
| linspace: retstep=True | 512 samples | 2,806.3 | 337.5 | 8.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,916.0 | 1,787.9 | 8.34× faster |
| std | 1,024 elements | 5,485.0 | 657.3 | 8.34× faster |
| linspace: endpoint=False | 512 samples | 2,614.6 | 312.5 | 8.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 209.0 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.7 | 195.9 | 8.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,137.5 | 135.4 | 8.40× faster |
| prod | 3 elements | 849.4 | 101.0 | 8.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 375.0 | 8.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,508.3 | 650.0 | 8.47× faster |
| in-place floor divide | 1,024 elements | 1,770.5 | 208.0 | 8.51× faster |
| linspace: dtype=bool | 8 samples | 2,768.7 | 325.0 | 8.52× faster |
| 2D vector squared distance | pre-existing rows | 632.4 | 74.2 | 8.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.5 | 1,375.0 | 8.53× faster |
| cumprod | 3 elements | 809.3 | 94.7 | 8.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,937.5 | 459.0 | 8.58× faster |
| any | 3 elements | 1,084.6 | 126.0 | 8.61× faster |
| indices | 2 × 2 | 1,541.7 | 178.3 | 8.65× faster |
| isneginf | 3 elements | 792.1 | 90.8 | 8.72× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 125.0 | 8.80× faster |
| linspace: retstep=True | 8 samples | 2,387.5 | 270.9 | 8.81× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 441.7 | 8.83× faster |
| linspace: endpoint=False | 8 samples | 2,212.5 | 245.9 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 458.0 | 9.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,243.7 | 2,212.5 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| distance | 3 elements | 949.9 | 103.1 | 9.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 458.0 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,187.5 | 666.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 961.3 | 103.3 | 9.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 250.0 | 9.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,193.7 | 127.1 | 9.39× faster |
| linspace | 1,024 elements | 2,950.9 | 313.7 | 9.41× faster |
| interp.periodic | 3 elements | 5,237.5 | 556.2 | 9.42× faster |
| amax | 3 elements | 820.4 | 86.4 | 9.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,343.8 | 350.0 | 9.55× faster |
| 2D vector distance | pre-existing rows | 959.6 | 100.2 | 9.58× faster |
| amin | 3 elements | 819.1 | 85.5 | 9.58× faster |
| sum | 3 elements | 854.8 | 89.0 | 9.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.5 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 666.0 | 9.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| clip | 3 elements | 1,147.7 | 117.3 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,645.8 | 166.6 | 9.88× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,204.2 | 222.9 | 9.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.5 | 167.0 | 9.98× faster |
| Output reuse: mean | 8 × 3, float64 | 2,062.4 | 204.2 | 10.10× faster |
| roll | 1,024 elements | 3,551.5 | 350.8 | 10.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,039.6 | 100.0 | 10.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,841.7 | 175.0 | 10.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,683.3 | 158.3 | 10.63× faster |
| linalg.norm | 3 elements | 670.6 | 62.0 | 10.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,339.6 | 675.0 | 10.87× faster |
| 3D vector length (norm) | pre-existing rows | 677.6 | 62.0 | 10.93× faster |
| 2D vector length (norm) | pre-existing rows | 676.7 | 61.1 | 11.08× faster |
| isposinf | 3 elements | 1,011.0 | 91.0 | 11.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.5 | 11.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 209.0 | 11.27× faster |
| mean | 3 elements | 1,410.6 | 125.0 | 11.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 208.0 | 11.62× faster |
| nansum | 3 elements, finite/NaN | 2,136.7 | 183.1 | 11.67× faster |
| random.randint | 3 elements | 2,185.6 | 186.0 | 11.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,914.6 | 1,262.5 | 11.81× faster |
| interp | 1,024 elements | 4,955.6 | 415.2 | 11.94× faster |
| any | 1,024 elements | 1,508.3 | 126.0 | 11.97× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,477.0 | 120.8 | 12.23× faster |
| all | 3 elements | 1,042.6 | 85.0 | 12.27× faster |
| Output reuse: var | 8 × 3, float64 | 5,014.6 | 408.4 | 12.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 500.0 | 12.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.5 | 458.0 | 12.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,510.4 | 200.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 459.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 458.0 | 12.83× faster |
| unique: return counts | 8 elements | 4,458.4 | 345.8 | 12.89× faster |
| determinant | 3 × 3 | 1,426.1 | 110.4 | 12.92× faster |
| linalg.det | 3 × 3 | 1,432.2 | 110.4 | 12.97× faster |
| roll | 3 elements | 3,354.4 | 254.0 | 13.21× faster |
| Output reuse: std | 8 × 3, float64 | 5,287.5 | 400.0 | 13.22× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,866.6 | 2,320.9 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,104.0 | 458.0 | 13.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 229.5 | 13.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 459.0 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,625.0 | 558.3 | 13.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,525.0 | 2,300.0 | 13.71× faster |
| argwhere | 3 elements | 1,254.4 | 91.0 | 13.78× faster |
| linspace | 3 elements | 2,250.0 | 161.1 | 13.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,291.0 | 375.0 | 14.11× faster |
| normalize | 3 elements | 1,077.2 | 76.3 | 14.12× faster |
| Arguments: unique equal nan | 8 elements | 4,337.5 | 306.3 | 14.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,312.5 | 375.0 | 14.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,904.2 | 133.3 | 14.29× faster |
| tile | 3 elements | 1,644.8 | 114.8 | 14.33× faster |
| 3D vector normalization | pre-existing rows | 1,110.0 | 76.6 | 14.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,887.5 | 2,325.0 | 14.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,062.5 | 208.0 | 14.72× faster |
| 2D vector normalization | pre-existing rows | 1,108.3 | 75.2 | 14.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,937.5 | 333.0 | 14.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,291.0 | 354.5 | 14.93× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,175.0 | 345.8 | 14.97× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 333.0 | 15.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.0 | 375.0 | 15.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.5 | 375.0 | 15.11× faster |
| Arguments: unique options | 8 elements | 7,656.3 | 502.1 | 15.25× faster |
| Arguments: var correction | 8 × 3, float64 | 5,100.0 | 329.2 | 15.49× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,806.2 | 437.5 | 15.56× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,758.3 | 816.7 | 15.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,341.6 | 145.9 | 16.05× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,943.7 | 429.2 | 16.18× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,396.0 | 333.0 | 16.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,974.9 | 1,714.5 | 16.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,337.5 | 1,673.8 | 16.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,983.3 | 1,712.5 | 16.34× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,837.6 | 1,683.3 | 16.54× faster |
| nanmax | 3 elements, finite/NaN | 1,516.3 | 90.8 | 16.70× faster |
| nanmin | 3 elements, finite/NaN | 1,516.3 | 90.4 | 16.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,468.8 | 325.0 | 16.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.5 | 333.0 | 16.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,066.6 | 300.0 | 16.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 208.0 | 16.93× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,537.5 | 1,683.4 | 16.95× faster |
| random.seed | seed value | 1,512.1 | 88.3 | 17.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,350.0 | 300.0 | 17.83× faster |
| Arguments: std correction | 8 × 3, float64 | 5,408.3 | 300.0 | 18.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,366.7 | 1,441.7 | 18.29× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,381.3 | 1,441.7 | 18.30× faster |
| Array protocol: contains | 3 int64 elements | 968.7 | 51.4 | 18.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,191.6 | 1,414.6 | 19.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,260.4 | 1,412.5 | 19.30× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,429.2 | 695.8 | 19.30× faster |
| unique | 3 elements | 3,917.0 | 185.0 | 21.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,879.2 | 2,300.0 | 22.56× faster |
| unique | 1,024 elements | 13,629.2 | 524.4 | 25.99× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,845.8 | 575.0 | 27.56× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,958.5 | 1,298.7 | 29.23× faster |
| unique: axis=0, return index | 8 × 2 | 12,993.7 | 433.3 | 29.99× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,066.7 | 591.7 | 30.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,368.8 | 5,412.5 | 31.85× faster |
| unique: axis=0, return counts | 512 × 2 | 125,998.0 | 3,920.8 | 32.14× faster |
| unique: axis=0, return counts | 8 × 2 | 14,710.4 | 441.7 | 33.30× faster |
| isclose | 3 elements | 7,458.8 | 218.8 | 34.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,591.7 | 3,993.7 | 35.70× faster |
| std | 3 elements | 4,707.9 | 123.7 | 38.06× faster |
| unique: axis=0, return index | 512 × 2 | 135,052.1 | 3,404.1 | 39.67× faster |
| var | 3 elements | 4,408.5 | 95.8 | 46.02× faster |
| allclose | 3 elements | 8,391.3 | 123.7 | 67.84× faster |
| cross | 3 elements | 9,495.7 | 80.9 | 117.38× faster |
| 3D vector cross product | pre-existing rows | 9,533.1 | 81.2 | 117.40× faster |
| Array protocol: repr | 3 int64 elements | 10,055.0 | 81.5 | 123.37× faster |
| coplanar | 4 points | 11,799.4 | 49.4 | 238.85× faster |
| coplanar | 1,024 points | 717,088.7 | 1,081.9 | 662.80× faster |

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

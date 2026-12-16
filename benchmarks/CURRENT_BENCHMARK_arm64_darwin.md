# nvarray full benchmark (arm64, darwin)

**2026-12-16 06:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.26× faster** · Average nvarray vs NumPy: **4.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 58.3 | 60.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 60.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.2 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,767.9 | 2,801.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,975.0 | 3,985.4 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.9 | 9,927.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,841.7 | 1.02× faster |
| Array method: reshape | 1,024 elements | 141.1 | 138.0 | 1.02× faster |
| Output reuse: exp | 8 × 3, float64 | 314.5 | 304.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 220.6 | 208.9 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 206.0 | 192.9 | 1.07× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,034.6 | 10,858.7 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,087.1 | 46,249.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,220.0 | 50,964.2 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,349.8 | 57,855.2 | 1.15× faster |
| Array method: transpose | 3 elements | 152.9 | 133.3 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,255.0 | 1,075.7 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,422.7 | 38,059.4 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: reshape | 3 elements | 141.1 | 116.5 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 112.5 | 91.7 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,345.8 | 5,133.3 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.8 | 136.5 | 1.24× faster |
| Array method: transpose | 1,024 elements | 159.6 | 127.7 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.8 | 333.4 | 1.26× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,316.7 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,804.2 | 5,275.0 | 1.29× faster |
| arcsinh | 1,024 elements | 7,286.3 | 5,585.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.0 | 102.7 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 16,916.0 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 541.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 96.2 | 73.1 | 1.32× faster |
| Array method: ravel | 3 elements | 96.2 | 72.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 766.7 | 575.0 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,375.0 | 16,770.5 | 1.33× faster |
| zeros | 1,024 elements | 242.7 | 177.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 334.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,488.1 | 1,079.5 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,610.4 | 11,291.6 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,622.9 | 11,293.8 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,312.5 | 1.40× faster |
| float64 | scalar 3 | 86.2 | 61.7 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,887.5 | 11,366.7 | 1.40× faster |
| float64 | scalar 1,024 | 86.7 | 61.5 | 1.41× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,018.4 | 1,407.5 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| nvarray | 1,024 elements | 237.0 | 161.5 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 5,166.5 | 1.48× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 5,000.0 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Output reuse: log | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| Output reuse: log10 | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| sqrt | 1,024 elements | 600.5 | 393.5 | 1.53× faster |
| Output reuse: log2 | 8 × 3, float64 | 329.2 | 214.6 | 1.53× faster |
| iterable | 3 elements | 91.3 | 59.0 | 1.55× faster |
| empty | 1,024 elements | 142.0 | 91.3 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 750.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| iterable | 1,024 elements | 92.9 | 59.4 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.9 | 220.8 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.9 | 204.2 | 1.57× faster |
| Output reuse: cos | 8 × 3, float64 | 316.7 | 200.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,379.2 | 870.9 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 1,903.7 | 1,198.0 | 1.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 6,042.0 | 1.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,714.6 | 2,952.1 | 1.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 4,875.0 | 1.60× faster |
| Output reuse: sinh | 8 × 3, float64 | 333.3 | 208.4 | 1.60× faster |
| zeros | 3 elements | 121.6 | 76.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 354.1 | 220.9 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,775.0 | 2,354.2 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 320.8 | 200.0 | 1.60× faster |
| nvarray | 3 elements | 121.7 | 75.8 | 1.61× faster |
| Output reuse: arccos | 8 × 3, float64 | 348.0 | 216.7 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 279.2 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.0 | 1.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,045.8 | 645.9 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 333.5 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| isnan | 1,024 elements | 380.6 | 234.2 | 1.63× faster |
| isinf | 1,024 elements | 382.3 | 235.0 | 1.63× faster |
| log | 1,024 elements | 3,259.8 | 2,002.9 | 1.63× faster |
| maximum | 1,024 elements | 505.5 | 309.4 | 1.63× faster |
| empty | 3 elements | 117.6 | 71.8 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,202.1 | 733.3 | 1.64× faster |
| var | 1,024 elements | 5,162.7 | 3,140.2 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 329.2 | 200.0 | 1.65× faster |
| array | 3 elements | 221.8 | 134.7 | 1.65× faster |
| minimum | 1,024 elements | 505.8 | 304.4 | 1.66× faster |
| Array method: copy | 1,024 elements | 333.6 | 200.2 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 262.5 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,758.4 | 2,841.7 | 1.67× faster |
| sqrt out | 512 elements | 433.3 | 258.3 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,779.2 | 2,233.3 | 1.69× faster |
| Array method: flatten | 1,024 elements | 341.2 | 201.4 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 445.9 | 262.5 | 1.70× faster |
| ndim | 1,024 elements | 120.0 | 70.4 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 354.5 | 1.71× faster |
| ndim | 3 elements | 120.0 | 70.2 | 1.71× faster |
| log2 | 1,024 elements | 3,315.0 | 1,938.7 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 262.5 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 354.2 | 206.3 | 1.72× faster |
| var | 3 elements | 4,423.7 | 2,560.2 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 458.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 5,292.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,562.5 | 2,625.0 | 1.74× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 334.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 141.5 | 81.0 | 1.75× faster |
| Array method: flatten | 3 elements | 169.9 | 97.2 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 250.0 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 142.3 | 81.3 | 1.75× faster |
| trunc | 3 elements | 237.1 | 134.4 | 1.76× faster |
| Array method: copy | 3 elements | 168.4 | 95.3 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,204.2 | 2,941.7 | 1.77× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 254.2 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,708.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,085.4 | 5,672.9 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,094.5 | 1,739.7 | 1.78× faster |
| logical not | 1,024 elements | 641.6 | 359.4 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,792.0 | 1.79× faster |
| log10 | 1,024 elements | 3,586.9 | 2,002.1 | 1.79× faster |
| cos | 1,024 elements | 2,855.5 | 1,591.1 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 277.1 | 154.2 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 585.4 | 325.0 | 1.80× faster |
| isfinite | 1,024 elements | 368.7 | 204.2 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 445.8 | 245.8 | 1.81× faster |
| add | 1,024 elements | 463.8 | 255.5 | 1.82× faster |
| concatenate | 1,024 elements | 694.8 | 382.3 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 447.9 | 245.8 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,166.5 | 1.82× faster |
| mod | 3 elements | 276.7 | 151.6 | 1.83× faster |
| remainder | 3 elements | 277.0 | 151.5 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,125.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 375.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| fmax | 1,024 elements | 505.2 | 274.8 | 1.84× faster |
| sin | 1,024 elements | 2,779.1 | 1,510.0 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 454.5 | 246.7 | 1.84× faster |
| subtract | 1,024 elements | 462.1 | 250.7 | 1.84× faster |
| multiply | 1,024 elements | 463.0 | 250.9 | 1.85× faster |
| Output reuse: signbit | 512 × 3, float64 | 377.0 | 204.2 | 1.85× faster |
| fmin | 1,024 elements | 505.4 | 273.1 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,479.5 | 2,416.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,167.0 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 325.0 | 1.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 5,542.0 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 458.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,167.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 281.2 | 150.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,417.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 354.1 | 187.5 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 395.9 | 1.89× faster |
| square | 1,024 elements | 408.1 | 215.2 | 1.90× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,417.0 | 6,542.0 | 1.90× faster |
| size | 3 elements | 143.8 | 75.6 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 416.0 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 827.1 | 433.4 | 1.91× faster |
| operator.right shift | 1,024 elements | 507.9 | 265.9 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 479.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 479.5 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.1 | 433.4 | 1.91× faster |
| fmin.different | 1,024 elements | 480.2 | 251.0 | 1.91× faster |
| fromiter | 3 elements | 344.8 | 180.2 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 829.1 | 433.3 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.2 | 433.3 | 1.91× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.9 | 154.2 | 1.92× faster |
| size | 1,024 elements | 144.6 | 75.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 229.1 | 1.93× faster |
| Output reuse: tan | 512 × 3, float64 | 4,539.6 | 2,354.1 | 1.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 5,000.0 | 1.93× faster |
| true divide | 1,024 elements | 490.4 | 254.1 | 1.93× faster |
| right shift | 1,024 elements | 500.9 | 258.9 | 1.93× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| divide | 1,024 elements | 491.8 | 253.8 | 1.94× faster |
| trunc | 1,024 elements | 413.1 | 212.5 | 1.94× faster |
| sinh | 1,024 elements | 3,512.9 | 1,804.4 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.7 | 240.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,792.0 | 1.95× faster |
| bincount | 3 elements | 234.0 | 119.8 | 1.95× faster |
| sin out | 8 elements | 272.9 | 139.6 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.4 | 2,408.3 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 291.6 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 500.0 | 1.96× faster |
| rint | 1,024 elements | 406.5 | 207.5 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 722.0 | 367.9 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| operator.left shift | 1,024 elements | 482.3 | 245.3 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 850.8 | 432.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,244.6 | 1,647.3 | 1.97× faster |
| bitwise and | 1,024 elements | 455.7 | 231.2 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,792.0 | 1.98× faster |
| left shift | 1,024 elements | 471.9 | 238.7 | 1.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 6,000.0 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 6,417.0 | 1.98× faster |
| empty like | 3 elements | 178.5 | 90.0 | 1.98× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 154.2 | 1.99× faster |
| bitwise or | 1,024 elements | 458.5 | 230.7 | 1.99× faster |
| bitwise xor | 1,024 elements | 459.2 | 231.0 | 1.99× faster |
| arcsinh | 3 elements | 250.8 | 125.8 | 1.99× faster |
| arccos | 1,024 elements | 4,183.0 | 2,097.1 | 1.99× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.2 | 3,116.7 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,583.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 395.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| signbit | 1,024 elements | 347.7 | 172.5 | 2.02× faster |
| copy | 1,024 elements | 452.9 | 223.1 | 2.03× faster |
| fmin | 3 elements | 266.0 | 131.0 | 2.03× faster |
| abs | 1,024 elements | 413.1 | 203.4 | 2.03× faster |
| fmax | 3 elements | 266.2 | 130.6 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| fabs | 3 elements | 236.9 | 115.8 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 937.5 | 458.0 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 747.4 | 365.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 2,806.2 | 1,368.6 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,618.7 | 789.0 | 2.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.5 | 375.0 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.8 | 788.8 | 2.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.8 | 204.2 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 404.2 | 195.9 | 2.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 5,875.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 410.1 | 198.6 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.7 | 227.6 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 471.9 | 228.1 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 2,825.0 | 2.07× faster |
| Output reuse: isnan | 512 × 3, float64 | 422.9 | 204.1 | 2.07× faster |
| power | 1,024 elements | 7,684.5 | 3,706.8 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 438.5 | 211.5 | 2.07× faster |
| operator.xor | 1,024 elements | 473.0 | 228.1 | 2.07× faster |
| pow | 1,024 elements | 7,685.1 | 3,705.8 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,487.5 | 2,643.7 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 437.5 | 2.08× faster |
| arctan | 1,024 elements | 3,997.7 | 1,924.8 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.9 | 262.5 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 6,417.0 | 2.08× faster |
| integer less equal | 1,024 elements, int64 | 439.6 | 211.2 | 2.08× faster |
| divmod | 1,024 elements | 5,256.8 | 2,520.8 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 479.5 | 2.09× faster |
| negative | 1,024 elements | 413.1 | 198.0 | 2.09× faster |
| integer less | 1,024 elements, int64 | 441.4 | 211.4 | 2.09× faster |
| reshape | 1,024 elements | 407.1 | 194.6 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,250.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 2,250.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 442.0 | 211.0 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 443.2 | 211.3 | 2.10× faster |
| sin out | 512 elements | 1,791.7 | 854.2 | 2.10× faster |
| arcsin | 3 elements | 240.0 | 114.4 | 2.10× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.3 | 254.2 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| frombuffer | 3 elements | 159.6 | 76.0 | 2.10× faster |
| frombuffer | 1,024 elements | 160.2 | 76.2 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| absolute | 1,024 elements | 416.2 | 197.8 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| arctan2 | 1,024 elements | 6,859.0 | 3,255.6 | 2.11× faster |
| Array method: astype | 3 elements | 211.8 | 100.4 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 446.8 | 211.2 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.5 | 2.12× faster |
| integer negative | 1,024 elements, int64 | 410.9 | 194.0 | 2.12× faster |
| floor divide | 3 elements | 272.5 | 128.6 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,375.0 | 2.12× faster |
| integer add | 1,024 elements, int64 | 449.8 | 212.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 334.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,848.0 | 7,925.0 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 979.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| arange | 1,024 elements | 427.7 | 200.6 | 2.13× faster |
| floor | 1,024 elements | 412.2 | 193.2 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 595.8 | 279.2 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 154.1 | 2.14× faster |
| divide | 3 elements | 258.6 | 121.0 | 2.14× faster |
| square | 3 elements | 234.8 | 109.8 | 2.14× faster |
| true divide | 3 elements | 259.1 | 121.0 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,233.3 | 1,975.0 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 454.5 | 212.0 | 2.14× faster |
| sqrt out | 8 elements | 250.0 | 116.6 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.0 | 212.1 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 454.9 | 212.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 4,542.0 | 2.15× faster |
| Output reuse: add | 512 × 3, float64 | 608.4 | 283.4 | 2.15× faster |
| integer absolute | 1,024 elements, int64 | 407.6 | 189.8 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.4 | 283.3 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 515.2 | 239.7 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 516.0 | 239.8 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 4,375.0 | 2.15× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,291.0 | 2.15× faster |
| ceil | 1,024 elements | 409.8 | 190.1 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 792.0 | 2.16× faster |
| logical xor | 3 elements | 265.2 | 122.9 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 457.9 | 212.0 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 756.2 | 350.0 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 154.2 | 2.16× faster |
| Output reuse: multiply | 512 × 3, float64 | 612.5 | 283.3 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 458.8 | 212.2 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,416.5 | 4,354.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 770.5 | 2.16× faster |
| log1p | 3 elements | 240.2 | 111.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,500.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 325.0 | 150.0 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 425.0 | 196.1 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 472.8 | 218.1 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| radians | 3 elements | 236.1 | 108.8 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 235.5 | 108.5 | 2.17× faster |
| where(condition): 1d | 8 elements | 262.5 | 120.8 | 2.17× faster |
| bitwise invert | 1,024 elements | 407.3 | 187.2 | 2.18× faster |
| arctan | 3 elements | 240.4 | 110.4 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.2 | 212.2 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.5 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,666.7 | 3,054.2 | 2.18× faster |
| deg2rad | 3 elements | 236.9 | 108.5 | 2.18× faster |
| rint | 3 elements | 230.6 | 105.6 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.7 | 179.2 | 2.19× faster |
| where(condition): 2d | 512 × 2 | 4,445.9 | 2,033.3 | 2.19× faster |
| expm1 | 3 elements | 237.9 | 108.7 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,835.4 | 837.5 | 2.19× faster |
| logical or | 3 elements | 268.1 | 122.2 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 916.5 | 417.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 199.6 | 90.8 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.0 | 416.0 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 416.0 | 2.20× faster |
| log2 | 3 elements | 238.3 | 108.1 | 2.20× faster |
| sign | 1,024 elements | 986.7 | 447.5 | 2.20× faster |
| log | 3 elements | 239.0 | 108.1 | 2.21× faster |
| log10 | 3 elements | 239.0 | 108.1 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 195.9 | 2.21× faster |
| integer add | 3 elements, int64 | 261.9 | 118.4 | 2.21× faster |
| log1p | 1,024 elements | 4,599.8 | 2,077.9 | 2.21× faster |
| invert | 1,024 elements | 414.1 | 186.8 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,334.0 | 2.22× faster |
| fmin.different | 3 elements | 242.7 | 109.4 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.4 | 454.2 | 2.22× faster |
| concatenate | 3 elements | 392.9 | 176.9 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.5 | 187.5 | 2.22× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 333.3 | 150.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 375.0 | 2.22× faster |
| sinh | 3 elements | 242.5 | 109.0 | 2.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,135.4 | 958.3 | 2.23× faster |
| bitwise not | 1,024 elements | 416.2 | 186.5 | 2.23× faster |
| exp | 3 elements | 239.2 | 107.1 | 2.23× faster |
| random.rand | 1,024 elements | 3,769.6 | 1,682.9 | 2.24× faster |
| tan | 1,024 elements | 3,568.5 | 1,591.5 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.8 | 127.3 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 334.0 | 2.25× faster |
| Array method: min | 1,024 elements | 470.0 | 209.1 | 2.25× faster |
| Array method: max | 1,024 elements | 468.7 | 208.5 | 2.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.2 | 368.8 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| Output reuse: var | 512 × 3, float64 | 12,964.6 | 5,750.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,292.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| Output reuse: remainder | 8 × 3, float64 | 545.8 | 241.7 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 422.7 | 186.8 | 2.26× faster |
| copysign | 3 elements | 257.3 | 113.7 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| integer operator.positive | 1,024 elements, int64 | 432.2 | 190.5 | 2.27× faster |
| shape | 3 elements | 134.6 | 59.2 | 2.27× faster |
| logical and | 1,024 elements | 1,062.1 | 466.3 | 2.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 854.5 | 375.0 | 2.28× faster |
| operator.divmod | 3 elements | 620.5 | 271.8 | 2.28× faster |
| integer operator.absolute | 1,024 elements, int64 | 422.5 | 184.8 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,812.5 | 5,166.0 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.7 | 116.6 | 2.29× faster |
| integer divide | 1,024 elements, int64 | 1,554.0 | 678.7 | 2.29× faster |
| shape | 1,024 elements | 135.2 | 59.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| operator.divmod | 1,024 elements | 2,251.2 | 978.7 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,417.0 | 4,959.0 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 268.7 | 116.7 | 2.30× faster |
| atleast 1d | 3 elements | 165.2 | 71.7 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 334.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 5,145.5 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 419.0 | 181.5 | 2.31× faster |
| empty like | 1,024 elements | 210.8 | 91.3 | 2.31× faster |
| atleast 1d | 1,024 elements | 165.6 | 71.7 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 270.5 | 2.31× faster |
| Array method: all | 1,024 elements | 1,081.4 | 467.6 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 333.0 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 937.5 | 404.2 | 2.32× faster |
| integer divmod | 1,024 elements, int64 | 2,239.2 | 965.0 | 2.32× faster |
| Output reuse: sign | 8 × 3, float64 | 270.8 | 116.7 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,791.0 | 2.33× faster |
| integer subtract | 3 elements, int64 | 263.2 | 113.1 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.5 | 4,917.0 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,122.9 | 5,629.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| signbit | 3 elements | 226.7 | 97.1 | 2.33× faster |
| isinf | 3 elements | 233.1 | 99.8 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,093.7 | 5,604.2 | 2.34× faster |
| vstack | 1,024 elements | 1,478.5 | 630.2 | 2.35× faster |
| integer multiply | 3 elements, int64 | 263.6 | 112.2 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,611.1 | 685.7 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,791.0 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,012.5 | 5,529.1 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,523.0 | 5,739.6 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| integer divmod | 3 elements, int64 | 607.0 | 257.5 | 2.36× faster |
| integer floor divide | 1,024 elements, int64 | 1,616.9 | 685.1 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 1,958.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.0 | 3,792.0 | 2.36× faster |
| degrees | 3 elements | 236.5 | 99.8 | 2.37× faster |
| rad2deg | 3 elements | 236.6 | 99.7 | 2.37× faster |
| isnan | 3 elements | 233.3 | 98.3 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,606.6 | 676.7 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,666.0 | 1,958.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,996.0 | 9,223.5 | 2.38× faster |
| Output reuse: sqrt | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,167.0 | 2.39× faster |
| operator.floordiv | 1,024 elements | 1,629.4 | 681.2 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,604.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,604.5 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,833.5 | 4,937.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,750.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,458.0 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,354.0 | 4,729.5 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,406.2 | 585.4 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,604.5 | 1,084.0 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,277.1 | 531.3 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 4,729.5 | 2.41× faster |
| isfinite | 3 elements | 236.3 | 98.1 | 2.41× faster |
| reshape | 3 elements | 415.6 | 172.3 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 708.0 | 2.41× faster |
| integer pow | 3 elements, int64 | 263.5 | 109.1 | 2.42× faster |
| integer power | 3 elements, int64 | 263.5 | 109.0 | 2.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 4,875.0 | 2.42× faster |
| arctan2 | 3 elements | 274.2 | 113.3 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 245.8 | 2.42× faster |
| normalize | 1,024 elements | 1,474.9 | 607.8 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.5 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| 3D vector component-wise division | pre-existing rows | 273.7 | 112.4 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,666.6 | 5,608.3 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,595.8 | 5,575.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 375.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,167.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,556.2 | 5,522.9 | 2.45× faster |
| Output reuse: rint | 8 × 3, float64 | 256.2 | 104.2 | 2.46× faster |
| copy | 3 elements | 287.5 | 116.9 | 2.46× faster |
| integer minimum | 3 elements, int64 | 264.1 | 107.2 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,058.3 | 429.2 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 279.5 | 113.3 | 2.47× faster |
| copysign | 1,024 elements | 702.1 | 284.6 | 2.47× faster |
| integer maximum | 3 elements, int64 | 262.8 | 106.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| transpose | 1 × 3 | 240.6 | 97.3 | 2.47× faster |
| transpose | 16 × 64 | 240.6 | 97.3 | 2.47× faster |
| unravel index | 3 elements | 465.2 | 187.7 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,275.0 | 914.6 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 272.9 | 109.7 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 520.5 | 209.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| column stack | 1,024 elements | 1,865.2 | 748.7 | 2.49× faster |
| right shift | 3 elements | 262.9 | 105.4 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 958.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 833.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 260.4 | 104.1 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 333.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 2,375.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 812.5 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,445.8 | 575.0 | 2.51× faster |
| left shift | 3 elements | 265.4 | 105.5 | 2.52× faster |
| Output reuse: trunc | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Output reuse: ceil | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Output reuse: isnan | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 5,250.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,579.2 | 3,783.4 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.0 | 1,792.0 | 2.53× faster |
| hypot | 3 elements | 263.1 | 103.7 | 2.54× faster |
| Output reuse: isinf | 8 × 3, float64 | 264.5 | 104.2 | 2.54× faster |
| atleast 2d | 1,024 elements | 308.1 | 121.0 | 2.55× faster |
| around.decimals | 1,024 elements | 1,995.8 | 783.5 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 833.5 | 2.55× faster |
| round.decimals | 1,024 elements | 1,992.7 | 781.5 | 2.55× faster |
| unique: return counts | 512 elements | 7,593.7 | 2,975.0 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,225.0 | 870.8 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,792.0 | 2.56× faster |
| squared distance | 1,024 elements | 982.2 | 383.9 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 4,458.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 667.0 | 2.56× faster |
| arccos | 3 elements | 241.9 | 94.4 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 4,437.5 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 333.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.0 | 4,083.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 276.2 | 107.4 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.5 | 2.57× faster |
| atleast 2d | 3 elements | 311.3 | 120.8 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| nonzero | 3 elements | 343.1 | 133.1 | 2.58× faster |
| logical and | 3 elements | 268.0 | 103.9 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 258.3 | 100.0 | 2.58× faster |
| logical not | 3 elements | 241.6 | 93.4 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 280.5 | 108.4 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 4,041.0 | 2.59× faster |
| integer floor divide | 3 elements, int64 | 263.9 | 101.9 | 2.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 658.4 | 254.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| sin | 3 elements | 242.0 | 93.3 | 2.59× faster |
| count nonzero | 3 elements | 170.2 | 65.6 | 2.59× faster |
| isscalar | 3 elements | 468.3 | 180.2 | 2.60× faster |
| cos | 3 elements | 241.9 | 93.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,083.0 | 3,875.0 | 2.60× faster |
| tan | 3 elements | 242.6 | 93.2 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 254.2 | 2.61× faster |
| Output reuse: right shift | 512 × 3, int64 | 662.5 | 254.2 | 2.61× faster |
| integer mod | 3 elements, int64 | 263.9 | 101.2 | 2.61× faster |
| isscalar | 1,024 elements | 469.4 | 180.0 | 2.61× faster |
| maximum | 3 elements | 269.5 | 103.3 | 2.61× faster |
| integer remainder | 3 elements, int64 | 264.1 | 101.2 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.5 | 3,437.5 | 2.61× faster |
| result type | 1,024 elements | 134.3 | 51.4 | 2.61× faster |
| result type | 3 elements | 134.4 | 51.4 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| minimum | 3 elements | 270.0 | 103.1 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.5 | 262.5 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 141.6 | 2.62× faster |
| linalg.norm | 1,024 elements | 813.2 | 310.2 | 2.62× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 93.7 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,166.5 | 3,875.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 100.0 | 2.62× faster |
| integer operator.power | 3 elements, int64 | 274.1 | 104.2 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,125.0 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 917.0 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.5 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.5 | 4,334.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 606.2 | 229.1 | 2.65× faster |
| sign | 3 elements | 243.1 | 91.8 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,479.5 | 4,333.5 | 2.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 662.5 | 250.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,209.0 | 2.65× faster |
| bitwise or | 3 elements | 262.2 | 98.8 | 2.65× faster |
| bitwise and | 3 elements | 262.8 | 99.0 | 2.65× faster |
| integer positive | 3 elements, int64 | 238.2 | 89.7 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,208.0 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 917.0 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.5 | 154.2 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.0 | 4,395.5 | 2.66× faster |
| integer negative | 3 elements, int64 | 236.8 | 88.9 | 2.66× faster |
| unravel index | 1,024 elements | 1,883.1 | 706.9 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 3,375.0 | 2.67× faster |
| bitwise xor | 3 elements | 264.3 | 99.1 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,283.4 | 1,979.2 | 2.67× faster |
| integer less | 3 elements, int64 | 264.6 | 99.1 | 2.67× faster |
| count nonzero | 1,024 elements | 515.8 | 192.9 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,208.5 | 2.68× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| integer equal | 3 elements, int64 | 264.7 | 98.9 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.2 | 104.2 | 2.68× faster |
| arcsin | 1,024 elements | 4,540.6 | 1,693.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,854.5 | 4,417.0 | 2.68× faster |
| positive | 3 elements | 240.5 | 89.6 | 2.68× faster |
| searchsorted | 1,024 elements | 8,135.6 | 3,030.8 | 2.68× faster |
| invert | 3 elements | 236.5 | 88.1 | 2.68× faster |
| integer not equal | 3 elements, int64 | 264.3 | 98.4 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,459.0 | 5,000.0 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 265.9 | 98.7 | 2.69× faster |
| integer less equal | 3 elements, int64 | 265.2 | 98.4 | 2.70× faster |
| bitwise invert | 3 elements | 238.0 | 88.3 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,479.5 | 5,000.0 | 2.70× faster |
| integer greater | 3 elements, int64 | 265.6 | 98.5 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 958.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,375.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| operator.right shift | 3 elements | 275.8 | 101.8 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 291.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,125.0 | 4,833.0 | 2.72× faster |
| bitwise not | 3 elements | 239.0 | 88.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| less | 3 elements | 269.5 | 99.1 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| arange | 3 elements | 258.5 | 94.9 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,843.6 | 675.7 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,766.7 | 2,479.2 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,645.5 | 3,167.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,333.0 | 2.73× faster |
| integer abs | 3 elements, int64 | 239.0 | 87.5 | 2.73× faster |
| integer absolute | 3 elements, int64 | 239.0 | 87.5 | 2.73× faster |
| integer pow | 1,024 elements, int64 | 1,825.6 | 667.8 | 2.73× faster |
| equal | 3 elements | 270.4 | 98.9 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.5 | 792.0 | 2.74× faster |
| less equal | 3 elements | 270.0 | 98.7 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,229.5 | 4,833.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,843.9 | 673.3 | 2.74× faster |
| diag | 32 elements | 908.5 | 331.7 | 2.74× faster |
| integer power | 1,024 elements, int64 | 1,825.5 | 666.5 | 2.74× faster |
| operator.left shift | 3 elements | 276.7 | 101.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,333.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,854.5 | 1,041.5 | 2.74× faster |
| greater equal | 3 elements | 270.6 | 98.7 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 979.1 | 356.2 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,835.9 | 667.5 | 2.75× faster |
| not equal | 3 elements | 271.6 | 98.7 | 2.75× faster |
| greater | 3 elements | 270.6 | 98.3 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,851.9 | 671.7 | 2.76× faster |
| Array method: sum | 1,024 elements | 577.0 | 208.9 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 145.8 | 2.77× faster |
| Output reuse: minimum | 512 × 3, float64 | 983.3 | 354.2 | 2.78× faster |
| Array method: astype | 1,024 elements | 646.9 | 233.0 | 2.78× faster |
| diagonal | 32 × 32 | 401.0 | 144.2 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| operator.floordiv | 3 elements | 274.9 | 98.7 | 2.79× faster |
| flip | 1,024 elements | 272.7 | 97.9 | 2.79× faster |
| flip | 3 elements | 272.9 | 97.9 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 279.3 | 99.9 | 2.80× faster |
| integer operator.less equal | 3 elements, int64 | 278.1 | 99.3 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 833.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 833.0 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 279.2 | 99.6 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 279.2 | 99.5 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 272.5 | 97.1 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 280.9 | 99.8 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,727.1 | 612.5 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.3 | 614.6 | 2.82× faster |
| column stack | 3 elements | 1,090.4 | 386.5 | 2.82× faster |
| sqrt | 3 elements | 233.6 | 82.7 | 2.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| pow | 3 elements | 279.9 | 98.8 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.5 | 250.0 | 2.83× faster |
| diagonal | 1 × 3 | 406.3 | 143.3 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 281.6 | 99.3 | 2.84× faster |
| power | 3 elements | 280.0 | 98.7 | 2.84× faster |
| ix  | 1,024 elements | 1,297.3 | 457.1 | 2.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 312.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| vstack | 3 elements | 1,163.5 | 408.7 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,508.4 | 529.2 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 570.9 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| around.decimals | 3 elements | 1,452.9 | 507.1 | 2.87× faster |
| round.decimals | 3 elements | 1,448.5 | 504.4 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,604.5 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.9 | 345.9 | 2.88× faster |
| stack | 1,024 elements | 1,581.8 | 548.7 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 408.3 | 141.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,125.0 | 735.4 | 2.89× faster |
| bool | scalar 3 | 162.7 | 56.3 | 2.89× faster |
| floor divide | 1,024 elements | 5,199.2 | 1,797.0 | 2.89× faster |
| absolute | 3 elements | 241.6 | 83.4 | 2.90× faster |
| bool | scalar 1,024 | 163.7 | 56.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,896.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 229.5 | 2.90× faster |
| negative | 3 elements | 241.3 | 83.0 | 2.91× faster |
| operator.xor | 3 elements | 279.7 | 96.2 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 243.1 | 83.6 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| take | 1,024 elements | 2,894.8 | 995.2 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,406.3 | 483.4 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,291.5 | 4,562.5 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.0 | 96.1 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 750.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 250.1 | 85.6 | 2.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,254.2 | 429.2 | 2.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,570.8 | 537.5 | 2.92× faster |
| abs | 3 elements | 242.7 | 83.0 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 833.0 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 280.2 | 95.7 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.6 | 2,766.7 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,896.0 | 4,395.5 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,375.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 616.6 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 792.0 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 245.8 | 83.4 | 2.95× faster |
| integer operator.negative | 3 elements, int64 | 248.2 | 84.2 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,334.0 | 791.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,086.9 | 1,720.0 | 2.96× faster |
| fliplr | 3 elements | 228.7 | 77.3 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,604.5 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,491.7 | 1,179.2 | 2.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 952.0 | 320.9 | 2.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.7 | 81.7 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.0 | 750.0 | 2.97× faster |
| ix  | 3 elements | 1,305.1 | 439.0 | 2.97× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,054.2 | 354.2 | 2.98× faster |
| dot | 1,024 elements | 504.2 | 169.4 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 253.9 | 85.3 | 2.98× faster |
| matmul | 1,024 elements | 662.2 | 222.4 | 2.98× faster |
| 3D vector unary plus | pre-existing rows | 254.9 | 85.6 | 2.98× faster |
| fliplr | 1,024 elements | 229.6 | 77.1 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 4,416.0 | 2.99× faster |
| squeeze | 1 × 3 | 197.5 | 66.0 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,645.9 | 550.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| diag | 3 elements | 639.2 | 213.3 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 4,542.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 664.5 | 220.8 | 3.01× faster |
| array | 1,024 elements | 20,029.2 | 6,654.2 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 251.1 | 83.3 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,229.0 | 4,375.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.5 | 750.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,500.0 | 3.03× faster |
| linalg.det | 32 × 32 | 4,845.6 | 1,598.4 | 3.03× faster |
| ceil | 3 elements | 239.0 | 78.8 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 250.9 | 82.7 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,656.2 | 545.9 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 262.5 | 3.05× faster |
| broadcast arrays | 3 elements | 740.4 | 242.7 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,741.6 | 1,554.2 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 791.0 | 3.05× faster |
| determinant | 32 × 32 | 4,894.5 | 1,600.7 | 3.06× faster |
| array equiv | 3 elements | 919.0 | 300.4 | 3.06× faster |
| Output reuse: round | 512 × 3, float64 | 816.7 | 266.7 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,079.2 | 3,941.7 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 744.0 | 242.5 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| floor | 3 elements | 240.5 | 78.2 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,459.0 | 3.08× faster |
| diff | 1,024 elements | 1,344.8 | 435.8 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 320.8 | 3.09× faster |
| Array method: max | 3 elements | 375.3 | 121.3 | 3.09× faster |
| eye | 32 × 32 | 955.2 | 308.5 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 834.0 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 208.0 | 3.10× faster |
| Output reuse: minimum | 8 × 3, float64 | 414.6 | 133.4 | 3.11× faster |
| Output reuse: logical not | 512 × 3, float64 | 804.1 | 258.4 | 3.11× faster |
| inner | 1,024 elements | 612.9 | 196.3 | 3.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 416.6 | 133.4 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 958.0 | 3.13× faster |
| Array method: prod | 3 elements | 447.7 | 142.9 | 3.13× faster |
| sort | 3 elements, non-monotonic | 524.2 | 167.3 | 3.13× faster |
| Array method: min | 3 elements | 376.1 | 120.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| frombuffer.offset | 3 elements | 317.5 | 100.8 | 3.15× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.4 | 304.2 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 764.5 | 241.7 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,280.0 | 720.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| flatnonzero | 3 elements | 584.6 | 184.4 | 3.17× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 227.0 | 3.18× faster |
| add | 3 elements | 266.8 | 84.0 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,529.2 | 2,366.7 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 321.5 | 100.8 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| in-place left shift | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,304.2 | 1,975.0 | 3.19× faster |
| not equal | 1,024 elements | 675.2 | 211.5 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 4,187.5 | 3.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,197.9 | 687.5 | 3.20× faster |
| equal | 1,024 elements | 676.2 | 211.5 | 3.20× faster |
| less | 1,024 elements | 676.0 | 211.4 | 3.20× faster |
| distance | 1,024 elements | 1,318.0 | 412.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.5 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| greater | 1,024 elements | 676.5 | 211.3 | 3.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 520.5 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| greater equal | 1,024 elements | 676.1 | 211.1 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 304.2 | 3.21× faster |
| less equal | 1,024 elements | 676.6 | 211.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.0 | 1,000.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,262.5 | 704.2 | 3.21× faster |
| random.rand | 3 elements | 355.4 | 110.6 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 937.5 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,229.5 | 1,000.0 | 3.23× faster |
| logical xor | 1,024 elements | 976.0 | 302.2 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| hstack | 1,024 elements | 1,159.0 | 358.3 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| squared length | 1,024 elements | 520.5 | 160.6 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,308.4 | 1,020.8 | 3.24× faster |
| moveaxis | 1 × 3 | 1,555.8 | 480.0 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 854.5 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,195.9 | 677.1 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,312.5 | 4,104.5 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 937.5 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,150.0 | 354.1 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 917.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,563.5 | 479.6 | 3.26× faster |
| positive | 1,024 elements | 639.7 | 196.2 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 854.5 | 3.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 229.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,958.0 | 3,958.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 254.9 | 77.7 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,570.8 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,917.0 | 2,708.5 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,679.1 | 812.5 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 479.5 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 479.5 | 3.30× faster |
| 2D vector negation | pre-existing rows | 254.8 | 77.1 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 958.0 | 3.31× faster |
| vecdot | 1,024 elements | 614.4 | 185.8 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,708.5 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 541.5 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| array equiv | 1,024 elements | 1,379.0 | 416.3 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.0 | 3,917.0 | 3.31× faster |
| cumprod | 1,024 elements | 4,528.6 | 1,366.6 | 3.31× faster |
| Arguments: full like shape | 512 × 3, float64 | 995.8 | 300.0 | 3.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.5 | 3.32× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.0 | 125.0 | 3.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.8 | 366.6 | 3.33× faster |
| Output reuse: prod | 512 × 3, float64 | 3,843.7 | 1,154.1 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| multiply | 3 elements | 265.6 | 79.7 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 562.5 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 14,222.9 | 4,260.8 | 3.34× faster |
| subtract | 3 elements | 265.1 | 79.4 | 3.34× faster |
| eye | 2 × 2 | 658.3 | 196.5 | 3.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| all | 1,024 elements | 1,461.8 | 434.3 | 3.37× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,283.3 | 381.2 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.0 | 958.0 | 3.37× faster |
| full | 1,024 elements | 620.2 | 183.8 | 3.37× faster |
| rollaxis | 16 × 64 | 386.2 | 114.4 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 541.5 | 3.39× faster |
| rollaxis | 1 × 3 | 387.7 | 114.4 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,172.9 | 345.8 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 459.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,756.3 | 1,391.7 | 3.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 250.0 | 3.42× faster |
| intp | scalar 1,024 | 188.7 | 55.2 | 3.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.6 | 216.7 | 3.42× faster |
| int64 | scalar 3 | 188.3 | 55.0 | 3.42× faster |
| int64 | scalar 1,024 | 189.0 | 55.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| array equal | 3 elements | 787.3 | 229.0 | 3.44× faster |
| intp | scalar 3 | 188.5 | 54.8 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 2,543.8 | 3.44× faster |
| 3D vector addition | pre-existing rows | 283.3 | 82.3 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,167.0 | 1,791.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 750.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 459.0 | 3.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,150.0 | 333.4 | 3.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 229.5 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 1,084.0 | 3.46× faster |
| operator.matmul | 1,024 elements | 670.4 | 192.9 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,247.9 | 645.9 | 3.48× faster |
| 2D vector addition | pre-existing rows | 282.4 | 81.1 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,292.0 | 3.48× faster |
| logical or | 1,024 elements | 1,062.5 | 304.8 | 3.49× faster |
| Output reuse: stack | 8 × 3, float64 | 1,512.5 | 433.3 | 3.49× faster |
| Array method: prod | 1,024 elements | 1,741.9 | 498.8 | 3.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,004.2 | 287.5 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,667.0 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,270.5 | 1,792.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,834.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,041.0 | 583.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.5 | 1,083.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 833.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 6,338.5 | 1,799.2 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,750.0 | 3.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 875.0 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 422.2 | 119.8 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.3 | 250.0 | 3.53× faster |
| trace | 32 × 32 | 708.5 | 200.6 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| Array method: any | 3 elements | 725.0 | 204.6 | 3.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 917.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.5 | 1,750.0 | 3.55× faster |
| diff | 3 elements | 1,136.9 | 320.4 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 833.5 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,625.0 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 187.5 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 854.5 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 584.0 | 3.57× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,814.5 | 508.3 | 3.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,813.0 | 1,625.0 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 968.8 | 270.8 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,625.0 | 3.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 834.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| array equal | 1,024 elements | 1,242.1 | 345.2 | 3.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 125.0 | 3.60× faster |
| where | 1,024 elements | 1,048.6 | 291.1 | 3.60× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,354.0 | 1,208.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 854.5 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 542.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 973.0 | 268.8 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,187.5 | 1,708.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| divmod | 3 elements | 624.0 | 172.1 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,939.6 | 6,591.7 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,754.2 | 1,308.3 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,920.9 | 6,575.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,193.8 | 1,975.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,195.8 | 1,975.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,666.0 | 2,375.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 420.8 | 3.65× faster |
| full like | 1,024 elements | 742.1 | 202.9 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,416.5 | 1,479.5 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,604.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,562.5 | 1,791.0 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.5 | 1,000.0 | 3.67× faster |
| 3D vector subtraction | pre-existing rows | 279.5 | 76.2 | 3.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 125.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,666.0 | 1,542.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,729.5 | 2,375.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,804.2 | 3.68× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 208.0 | 3.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.4 | 76.5 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,416.7 | 6,581.3 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,583.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 875.0 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 875.0 | 3.71× faster |
| 2D vector subtraction | pre-existing rows | 277.7 | 74.7 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,187.5 | 3.72× faster |
| identity | 32 × 32 | 1,214.2 | 326.3 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,521.0 | 1,750.0 | 3.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 854.5 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 458.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 770.5 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,479.1 | 6,552.1 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 959.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,459.0 | 1,458.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| repeat | 1,024 elements | 1,270.8 | 338.8 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 833.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 833.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 833.0 | 3.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.1 | 75.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,459.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.7 | 110.4 | 3.77× faster |
| trace | 1 × 3 | 710.6 | 188.1 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 583.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 208.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.5 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,541.5 | 1,458.0 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 208.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 416.5 | 3.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.9 | 445.9 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 214.6 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 825.0 | 216.6 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,202.1 | 6,604.1 | 3.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 666.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 479.5 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,312.5 | 604.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 500.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,500.0 | 3.83× faster |
| stack | 3 elements | 1,234.9 | 321.8 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,041.0 | 2,875.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,520.5 | 916.5 | 3.84× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.1 | 1,425.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,479.2 | 1,425.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,583.5 | 1,709.0 | 3.85× faster |
| ones | 1,024 elements | 705.9 | 183.1 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,341.7 | 6,573.0 | 3.86× faster |
| take | 3 elements | 592.9 | 153.3 | 3.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.0 | 2,541.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 667.0 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 500.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,514.5 | 6,581.3 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 534.9 | 137.9 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| around | 1,024 elements | 787.1 | 201.7 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 458.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 895.5 | 3.91× faster |
| expand dims | 3 elements | 917.3 | 234.6 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,958.5 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 425.0 | 108.4 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,209.0 | 1,583.0 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,675.0 | 6,537.5 | 3.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.8 | 406.2 | 3.93× faster |
| expand dims | 1,024 elements | 921.3 | 234.4 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 666.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,584.0 | 3.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.8 | 245.8 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.9 | 129.6 | 3.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 791.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,770.5 | 1,458.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| round | 1,024 elements | 783.8 | 197.1 | 3.98× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.6 | 1,537.5 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| ravel multi index | 3 elements | 601.7 | 150.4 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.5 | 166.5 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,666.5 | 416.0 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 525.8 | 131.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| isneginf | 1,024 elements | 1,193.1 | 297.1 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 534.4 | 132.9 | 4.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,520.5 | 875.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.0 | 1,542.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,542.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 462.9 | 114.7 | 4.04× faster |
| broadcast shapes | 3 elements | 754.8 | 186.5 | 4.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.5 | 833.5 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 750.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 756.0 | 186.2 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,333.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 875.0 | 4.07× faster |
| in-place mod | 1,024 elements | 2,042.0 | 500.0 | 4.08× faster |
| Output reuse: equal | 512 × 3, float64 | 970.9 | 237.5 | 4.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,562.5 | 625.0 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 550.5 | 134.2 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,145.9 | 279.2 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,209.0 | 2,000.0 | 4.10× faster |
| integer divide | 3 elements, int64 | 547.0 | 133.1 | 4.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 479.2 | 116.6 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.2 | 131.4 | 4.11× faster |
| integer true divide | 3 elements, int64 | 549.1 | 133.2 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 556.9 | 134.8 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.5 | 625.0 | 4.13× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,041.5 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 542.0 | 4.15× faster |
| argmax | 1,024 elements | 1,293.7 | 311.5 | 4.15× faster |
| 2D vector addition | indexed row, tuple as right operand | 536.5 | 129.1 | 4.16× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 532.8 | 128.1 | 4.16× faster |
| fromiter | 1,024 elements | 11,790.4 | 2,834.4 | 4.16× faster |
| Arguments: full like shape | 8 × 3, float64 | 814.6 | 195.8 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.3 | 404.2 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 520.9 | 124.9 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,395.5 | 1,292.0 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 557.6 | 133.5 | 4.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 531.2 | 126.8 | 4.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,679.2 | 400.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 604.5 | 4.21× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,233.4 | 768.8 | 4.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 483.3 | 114.6 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 791.6 | 187.5 | 4.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 750.0 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,844.2 | 4,692.3 | 4.23× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.4 | 800.0 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,247.9 | 766.7 | 4.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| identity | 2 × 2 | 898.8 | 211.9 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.5 | 4.25× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.1 | 112.5 | 4.26× faster |
| ptp | 1,024 elements | 1,499.6 | 352.1 | 4.26× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.2 | 112.5 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 479.2 | 112.5 | 4.26× faster |
| interp.unordered | 3 elements | 500.6 | 117.5 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,420.9 | 333.3 | 4.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 979.2 | 229.2 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 558.8 | 130.7 | 4.28× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.3 | 270.8 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 487.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 583.5 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| Array method: sum | 3 elements | 378.4 | 88.2 | 4.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 608.3 | 141.7 | 4.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,208.0 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 555.1 | 128.9 | 4.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,771.0 | 875.0 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 266.6 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.3 | 126.4 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 541.0 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,158.4 | 500.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 559.0 | 129.4 | 4.32× faster |
| cumsum | 1,024 elements | 4,523.3 | 1,046.5 | 4.32× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.5 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 541.5 | 125.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 500.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,270.5 | 292.0 | 4.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 541.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,100.8 | 4,617.7 | 4.35× faster |
| Array method: mean | 1,024 elements | 1,375.0 | 315.8 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| meshgrid | two 3-element vectors | 5,818.3 | 1,334.4 | 4.36× faster |
| bincount | 1,024 elements | 1,549.4 | 355.2 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 818.8 | 187.5 | 4.37× faster |
| integer operator.true divide | 3 elements, int64 | 547.9 | 125.4 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,042.0 | 2,520.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| array split | 1,024 elements | 3,531.0 | 805.2 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| interp | 3 elements | 500.6 | 114.0 | 4.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 916.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.5 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 145.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.5 | 2,500.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 666.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,191.7 | 941.7 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 729.5 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 542.0 | 4.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.4 | 466.7 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,792.0 | 625.0 | 4.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.0 | 4.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 708.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,964.6 | 1,104.2 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 562.5 | 4.52× faster |
| split | 1,024 elements | 3,894.6 | 859.4 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 583.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 291.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 583.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 666.5 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.5 | 145.5 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 500.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 291.0 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 708.0 | 4.59× faster |
| prod | 1,024 elements | 2,158.3 | 469.2 | 4.60× faster |
| array split | 3 elements | 3,063.8 | 666.0 | 4.60× faster |
| broadcast to | 1,024 elements | 1,393.3 | 302.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 447.3 | 96.2 | 4.65× faster |
| indices | 32 × 32 | 2,069.2 | 444.8 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| broadcast to | 3 elements | 1,399.8 | 300.0 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,829.2 | 1,462.5 | 4.67× faster |
| full | 3 elements | 471.5 | 100.8 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 542.0 | 4.69× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 448.4 | 95.6 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 750.0 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,354.1 | 287.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| ones like | 1,024 elements | 864.4 | 182.9 | 4.73× faster |
| split | 3 elements | 3,411.7 | 721.5 | 4.73× faster |
| zeros like: dtype=int | 512 elements | 818.7 | 173.0 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,566.7 | 541.7 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.9 | 479.1 | 4.74× faster |
| vecdot | 3 elements | 465.6 | 98.1 | 4.75× faster |
| 2D vector addition | existing row, tuple as right operand | 461.4 | 97.2 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.3 | 95.6 | 4.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,179.2 | 458.4 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 416.0 | 4.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.6 | 329.2 | 4.76× faster |
| where | 3 elements | 520.5 | 109.3 | 4.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 625.0 | 4.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 917.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 959.0 | 4.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,791.5 | 584.0 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,729.2 | 6,841.7 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 457.4 | 95.3 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 470.9 | 98.1 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 820.8 | 170.8 | 4.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 875.0 | 4.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 917.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 462.4 | 96.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 459.2 | 95.3 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,885.5 | 1,012.5 | 4.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 443.7 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 472.0 | 97.4 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,416.5 | 292.0 | 4.85× faster |
| full like | 3 elements | 576.0 | 118.7 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D vector addition | existing row, tuple as left operand | 463.5 | 95.4 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.5 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 625.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| matmul | 3 elements | 525.0 | 107.8 | 4.87× faster |
| zeros like | 1,024 elements | 802.8 | 164.7 | 4.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 917.0 | 4.91× faster |
| 3D vector addition | existing row, tuple as right operand | 484.6 | 98.7 | 4.91× faster |
| flatnonzero | 1,024 elements | 2,649.6 | 538.8 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 585.4 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.1 | 97.1 | 4.92× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 585.4 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 541.0 | 4.93× faster |
| nonzero | 1,024 elements | 2,416.9 | 490.0 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,084.0 | 625.0 | 4.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 542.0 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 812.5 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 482.2 | 96.9 | 4.98× faster |
| sum | 1,024 elements | 1,043.5 | 209.6 | 4.98× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,843.8 | 570.8 | 4.98× faster |
| std | 1,024 elements | 5,426.0 | 1,088.1 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 483.6 | 96.8 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 487.1 | 97.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as left operand | 488.3 | 96.9 | 5.04× faster |
| mod | 1,024 elements | 5,267.5 | 1,044.8 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,702.0 | 5,885.4 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.0 | 291.5 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.0 | 2,167.0 | 5.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 325.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 458.0 | 5.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 875.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 417.0 | 5.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,806.3 | 354.2 | 5.10× faster |
| remainder | 1,024 elements | 5,339.4 | 1,044.9 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 542.0 | 5.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.5 | 917.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| repeat | 3 elements | 572.1 | 111.7 | 5.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,042.0 | 1,937.5 | 5.18× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 858.3 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,318.8 | 5,841.7 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 833.0 | 5.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,297.9 | 441.7 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 833.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Output reuse: round | 8 × 3, float64 | 629.1 | 120.8 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 584.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 584.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| amin | 1,024 elements | 914.8 | 174.9 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,312.5 | 250.0 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 504.5 | 95.7 | 5.27× faster |
| amax | 1,024 elements | 920.0 | 174.5 | 5.27× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,104.5 | 1,916.5 | 5.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 791.7 | 150.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,888.2 | 357.5 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.5 | 583.5 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 301.8 | 57.1 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.5 | 708.0 | 5.30× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,792.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 291.5 | 5.36× faster |
| Output reuse: stack | 512 × 3, float64 | 6,122.9 | 1,141.7 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,522.9 | 283.3 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 500.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 541.0 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,522.9 | 279.1 | 5.46× faster |
| random.randint | 1,024 elements | 8,372.5 | 1,534.0 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 542.0 | 5.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,504.2 | 275.0 | 5.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,437.5 | 443.8 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 137.5 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 129.2 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 718.8 | 129.2 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,621.2 | 650.8 | 5.56× faster |
| zeros like: dtype=bool | 8 elements | 720.9 | 129.2 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 709.0 | 5.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 417.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 520.5 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 542.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| interp.unordered | 1,024 elements | 52,076.0 | 9,259.6 | 5.62× faster |
| Array method: all | 3 elements | 666.7 | 118.2 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.8 | 312.5 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,841.7 | 500.0 | 5.68× faster |
| deg2rad | 1,024 elements | 1,279.2 | 224.7 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 270.5 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,395.9 | 770.8 | 5.70× faster |
| linspace: dtype=float64 | 512 samples | 3,025.0 | 529.2 | 5.72× faster |
| radians | 1,024 elements | 1,278.9 | 223.6 | 5.72× faster |
| Array method: any | 1,024 elements | 1,122.7 | 195.4 | 5.75× faster |
| rad2deg | 1,024 elements | 1,279.2 | 222.6 | 5.75× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,739.6 | 650.0 | 5.75× faster |
| Output reuse: amin | 512 × 3, float64 | 6,652.0 | 1,154.1 | 5.76× faster |
| tile | 1,024 elements | 1,881.7 | 326.3 | 5.77× faster |
| degrees | 1,024 elements | 1,279.7 | 221.8 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.5 | 5.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,093.8 | 1,225.0 | 5.79× faster |
| Array method: mean | 3 elements | 1,181.0 | 203.3 | 5.81× faster |
| argwhere | 1,024 elements | 3,740.6 | 641.7 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 542.0 | 5.84× faster |
| argmax | 3 elements | 614.4 | 105.0 | 5.85× faster |
| fabs | 1,024 elements | 1,294.6 | 220.4 | 5.87× faster |
| argmin | 3 elements | 615.8 | 104.6 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.5 | 417.0 | 5.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.8 | 300.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,937.5 | 667.0 | 5.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 437.5 | 5.91× faster |
| searchsorted | 3 elements | 570.6 | 96.5 | 5.91× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 583.0 | 5.93× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,408.3 | 404.2 | 5.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,479.5 | 583.0 | 5.97× faster |
| Output reuse: sum | 8 × 3, float64 | 1,220.9 | 204.2 | 5.98× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,222.9 | 370.8 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| inner | 3 elements | 468.3 | 77.9 | 6.01× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,252.1 | 372.9 | 6.04× faster |
| unique: return index | 512 elements | 13,535.4 | 2,239.5 | 6.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,792.0 | 792.0 | 6.05× faster |
| operator.matmul | 3 elements | 514.6 | 84.6 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,337.5 | 545.8 | 6.11× faster |
| hstack | 3 elements | 840.9 | 137.1 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 209.0 | 6.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 417.0 | 6.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,575.0 | 412.5 | 6.24× faster |
| around | 3 elements | 620.8 | 99.4 | 6.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 185.4 | 6.25× faster |
| argsort | 3 elements, non-monotonic | 719.0 | 114.4 | 6.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,668.7 | 264.6 | 6.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,118.8 | 177.1 | 6.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 975.0 | 154.2 | 6.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,268.7 | 200.0 | 6.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 459.0 | 6.35× faster |
| mean | 1,024 elements | 1,577.1 | 246.7 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.5 | 500.0 | 6.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,693.7 | 1,345.8 | 6.46× faster |
| dot | 3 elements | 363.0 | 56.0 | 6.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,084.0 | 625.0 | 6.53× faster |
| Output reuse: amax | 8 × 3, float64 | 1,254.1 | 191.6 | 6.55× faster |
| linspace: dtype=int64 | 512 samples | 3,820.8 | 579.1 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,593.8 | 845.9 | 6.61× faster |
| ones | 3 elements | 545.1 | 82.1 | 6.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 708.0 | 6.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,858.4 | 1,175.0 | 6.69× faster |
| diagflat | 32 elements | 2,480.4 | 369.8 | 6.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,233.3 | 779.2 | 6.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 152.1 | 6.74× faster |
| unique: return index | 8 elements | 2,662.5 | 393.8 | 6.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,375.0 | 792.0 | 6.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.4 | 137.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D vector dot product | pre-existing rows | 371.3 | 54.5 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,250.0 | 183.4 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 250.0 | 6.83× faster |
| Output reuse: all | 512 × 3, float64 | 4,500.0 | 658.3 | 6.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,417.0 | 792.0 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.9 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,258.4 | 2,941.7 | 6.89× faster |
| 3D vector dot product | pre-existing rows | 380.4 | 55.2 | 6.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 137.5 | 6.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,183.3 | 170.8 | 6.93× faster |
| round | 3 elements | 596.2 | 85.9 | 6.94× faster |
| ones like | 3 elements | 691.7 | 99.6 | 6.94× faster |
| squared length | 3 elements | 379.2 | 54.6 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.5 | 292.0 | 6.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,764.6 | 1,808.4 | 7.06× faster |
| isclose | 1,024 elements | 9,640.2 | 1,362.7 | 7.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.9 | 250.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| argmin | 1,024 elements | 1,296.2 | 182.1 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 381.0 | 53.5 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,489.6 | 1,747.9 | 7.15× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.2 | 304.2 | 7.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,447.9 | 1,737.5 | 7.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 709.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 708.0 | 7.18× faster |
| 3D vector squared length | pre-existing rows | 387.7 | 53.9 | 7.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,489.6 | 345.8 | 7.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,529.1 | 350.0 | 7.23× faster |
| linspace: dtype=bool | 512 samples | 3,408.3 | 470.9 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,792.0 | 1,625.0 | 7.26× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,839.6 | 387.5 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,064.6 | 6,804.2 | 7.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 458.0 | 7.37× faster |
| Output reuse: logical or | 8 × 3, float64 | 956.3 | 129.2 | 7.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,104.5 | 417.0 | 7.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 375.0 | 7.45× faster |
| allclose | 1,024 elements | 10,617.9 | 1,425.8 | 7.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| linspace: dtype=float64 | 8 samples | 2,618.8 | 345.8 | 7.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 458.0 | 7.60× faster |
| ptp | 3 elements | 1,312.3 | 172.5 | 7.61× faster |
| linspace: dtype=int64 | 8 samples | 3,002.0 | 393.8 | 7.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,187.0 | 417.0 | 7.64× faster |
| outer | 3 elements | 1,092.3 | 142.9 | 7.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,521.0 | 459.0 | 7.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,537.5 | 200.0 | 7.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 375.0 | 7.78× faster |
| nansum | 1,024 elements, finite/NaN | 4,158.8 | 533.1 | 7.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,165.4 | 149.1 | 7.82× faster |
| cumsum | 3 elements | 868.1 | 111.0 | 7.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,989.5 | 2,679.2 | 7.83× faster |
| isposinf | 1,024 elements | 1,539.6 | 196.3 | 7.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,589.6 | 202.0 | 7.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 459.0 | 7.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.0 | 416.0 | 7.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 975.0 | 122.9 | 7.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,624.5 | 708.0 | 7.94× faster |
| random.uniform | 3 elements | 1,059.0 | 132.7 | 7.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,572.9 | 695.9 | 8.01× faster |
| outer | 1,024 elements | 8,639.6 | 1,074.2 | 8.04× faster |
| zeros like | 3 elements | 641.0 | 79.5 | 8.06× faster |
| isneginf | 3 elements | 790.8 | 97.1 | 8.14× faster |
| squared distance | 3 elements | 628.1 | 76.9 | 8.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,160.5 | 141.7 | 8.19× faster |
| Output reuse: isneginf | 8 × 3, float64 | 837.5 | 102.1 | 8.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 995.8 | 120.9 | 8.24× faster |
| 3D vector squared distance | pre-existing rows | 633.8 | 76.9 | 8.24× faster |
| prod | 3 elements | 845.8 | 102.5 | 8.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,658.3 | 200.0 | 8.29× faster |
| diagflat | 3 elements | 2,164.8 | 261.0 | 8.29× faster |
| cross | 1,024 × 3 | 14,962.5 | 1,796.5 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,666.7 | 200.0 | 8.33× faster |
| linspace: retstep=True | 512 samples | 2,860.4 | 341.7 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| linspace: dtype=bool | 8 samples | 2,762.5 | 329.1 | 8.39× faster |
| cumprod | 3 elements | 808.7 | 96.0 | 8.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,481.3 | 645.9 | 8.49× faster |
| 2D vector squared distance | pre-existing rows | 631.4 | 74.4 | 8.49× faster |
| indices | 2 × 2 | 1,516.5 | 178.5 | 8.50× faster |
| linspace: endpoint=False | 512 samples | 2,664.5 | 312.5 | 8.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,833.5 | 1,375.0 | 8.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,258.4 | 145.9 | 8.63× faster |
| in-place floor divide | 1,024 elements | 1,833.5 | 208.0 | 8.81× faster |
| Output reuse: take | 512 × 3, float64 | 3,914.5 | 441.7 | 8.86× faster |
| any | 3 elements | 1,100.8 | 124.2 | 8.86× faster |
| linspace: retstep=True | 8 samples | 2,441.6 | 275.0 | 8.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.8 | 125.0 | 8.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,270.5 | 250.0 | 9.08× faster |
| interp.periodic | 3 elements | 5,133.5 | 564.6 | 9.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,200.0 | 2,220.8 | 9.10× faster |
| linspace: endpoint=False | 8 samples | 2,237.5 | 245.9 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| distance | 3 elements | 968.6 | 103.4 | 9.37× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,366.6 | 358.3 | 9.40× faster |
| 3D vector distance | pre-existing rows | 971.6 | 103.4 | 9.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| amax | 3 elements | 821.9 | 86.4 | 9.51× faster |
| linspace | 1,024 elements | 2,983.4 | 313.6 | 9.51× faster |
| sum | 3 elements | 847.7 | 89.0 | 9.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 125.0 | 9.60× faster |
| 2D vector distance | pre-existing rows | 965.6 | 100.3 | 9.63× faster |
| amin | 3 elements | 820.3 | 85.1 | 9.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.0 | 625.0 | 9.73× faster |
| clip | 3 elements | 1,156.4 | 117.9 | 9.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,146.0 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,166.5 | 625.0 | 9.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,229.2 | 225.0 | 9.91× faster |
| Output reuse: any | 512 × 3, float64 | 4,995.8 | 504.2 | 9.91× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,239.6 | 225.0 | 9.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 625.0 | 10.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,085.4 | 208.3 | 10.01× faster |
| roll | 1,024 elements | 3,497.3 | 349.2 | 10.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.5 | 625.0 | 10.33× faster |
| isposinf | 3 elements | 1,020.0 | 98.1 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 167.0 | 10.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,675.0 | 158.3 | 10.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,852.0 | 175.0 | 10.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.8 | 100.0 | 10.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,322.9 | 675.0 | 10.85× faster |
| mean | 3 elements | 1,377.7 | 125.8 | 10.95× faster |
| linalg.norm | 3 elements | 678.1 | 61.7 | 10.99× faster |
| 3D vector length (norm) | pre-existing rows | 678.3 | 61.7 | 10.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.0 | 208.0 | 11.32× faster |
| 2D vector length (norm) | pre-existing rows | 691.3 | 60.7 | 11.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 208.0 | 11.52× faster |
| random.randint | 3 elements | 2,142.1 | 184.8 | 11.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,845.8 | 1,266.7 | 11.72× faster |
| nansum | 3 elements, finite/NaN | 2,138.5 | 182.1 | 11.74× faster |
| any | 1,024 elements | 1,483.5 | 124.4 | 11.93× faster |
| interp | 1,024 elements | 4,865.8 | 401.5 | 12.12× faster |
| all | 3 elements | 1,055.2 | 84.4 | 12.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,123.0 | 408.3 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.5 | 459.0 | 12.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,527.0 | 120.8 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.5 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 459.0 | 12.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,834.0 | 459.0 | 12.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,616.7 | 204.1 | 12.82× faster |
| unique: return counts | 8 elements | 4,489.6 | 345.9 | 12.98× faster |
| roll | 3 elements | 3,277.1 | 250.6 | 13.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,727.1 | 2,325.0 | 13.22× faster |
| linalg.det | 3 × 3 | 1,463.4 | 110.3 | 13.27× faster |
| determinant | 3 × 3 | 1,469.6 | 110.3 | 13.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,166.5 | 458.0 | 13.46× faster |
| argwhere | 3 elements | 1,264.4 | 93.7 | 13.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,727.0 | 570.8 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.5 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.2 | 2,304.2 | 13.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| Output reuse: std | 8 × 3, float64 | 5,408.3 | 395.8 | 13.66× faster |
| Arguments: unique equal nan | 8 elements | 4,347.9 | 314.6 | 13.82× faster |
| tile | 3 elements | 1,620.4 | 116.5 | 13.91× faster |
| normalize | 3 elements | 1,086.0 | 77.9 | 13.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,312.5 | 375.0 | 14.17× faster |
| linspace | 3 elements | 2,279.8 | 160.9 | 14.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.5 | 14.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 375.0 | 14.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,354.0 | 375.0 | 14.28× faster |
| 3D vector normalization | pre-existing rows | 1,127.8 | 77.9 | 14.48× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,777.1 | 2,329.2 | 14.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,366.6 | 1,879.2 | 14.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,383.3 | 1,875.0 | 14.60× faster |
| 2D vector normalization | pre-existing rows | 1,123.9 | 76.6 | 14.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,941.7 | 131.3 | 14.79× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 333.0 | 15.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.5 | 333.0 | 15.27× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,345.9 | 1,854.2 | 15.29× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,841.7 | 445.8 | 15.35× faster |
| Arguments: unique options | 8 elements | 7,737.5 | 504.1 | 15.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,564.6 | 1,854.1 | 15.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,252.1 | 337.5 | 15.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 208.0 | 15.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,791.7 | 816.7 | 15.66× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,679.1 | 1,604.2 | 16.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,045.8 | 439.6 | 16.03× faster |
| Arguments: var correction | 8 × 3, float64 | 5,222.9 | 325.0 | 16.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,343.8 | 145.8 | 16.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 354.5 | 16.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,256.3 | 1,612.5 | 16.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,214.5 | 1,581.3 | 16.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,541.5 | 334.0 | 16.59× faster |
| nanmin | 3 elements, finite/NaN | 1,518.1 | 91.0 | 16.68× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,288.3 | 1,635.2 | 16.69× faster |
| nanmax | 3 elements, finite/NaN | 1,517.7 | 90.8 | 16.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,667.0 | 334.0 | 16.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,031.3 | 1,583.4 | 17.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,687.5 | 333.0 | 17.08× faster |
| random.seed | seed value | 1,512.1 | 87.9 | 17.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,177.1 | 300.0 | 17.26× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,550.0 | 316.7 | 17.52× faster |
| Arguments: std correction | 8 × 3, float64 | 5,514.6 | 304.2 | 18.13× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,445.9 | 300.0 | 18.15× faster |
| Array protocol: contains | 3 int64 elements | 966.8 | 50.5 | 19.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,641.7 | 706.2 | 19.32× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,489.6 | 2,308.3 | 22.31× faster |
| unique | 1,024 elements | 13,593.8 | 521.9 | 26.05× faster |
| unique | 3 elements | 4,833.0 | 184.5 | 26.20× faster |
| std | 3 elements | 4,654.8 | 175.0 | 26.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,960.5 | 595.9 | 26.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,161.9 | 1,299.4 | 28.60× faster |
| unique: axis=0, return index | 8 × 2 | 12,900.0 | 435.4 | 29.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,054.1 | 600.0 | 30.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,339.6 | 5,585.4 | 30.86× faster |
| unique: axis=0, return counts | 512 × 2 | 126,293.8 | 3,929.2 | 32.14× faster |
| unique: axis=0, return counts | 8 × 2 | 14,720.8 | 445.8 | 33.02× faster |
| isclose | 3 elements | 7,385.8 | 216.2 | 34.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,485.4 | 3,985.4 | 35.50× faster |
| unique: axis=0, return index | 512 × 2 | 134,329.1 | 3,408.3 | 39.41× faster |
| allclose | 3 elements | 8,293.3 | 122.3 | 67.81× faster |
| cross | 3 elements | 9,600.8 | 82.9 | 115.81× faster |
| 3D vector cross product | pre-existing rows | 9,589.3 | 81.7 | 117.37× faster |
| Array protocol: repr | 3 int64 elements | 9,950.8 | 81.5 | 122.10× faster |
| coplanar | 4 points | 11,722.1 | 49.4 | 237.29× faster |
| coplanar | 1,024 points | 691,667.5 | 1,081.3 | 639.66× faster |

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

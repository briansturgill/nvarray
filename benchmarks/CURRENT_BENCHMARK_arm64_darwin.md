# nvarray full benchmark (arm64, darwin)

**2026-12-16 06:16 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.4 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.2 | 2,800.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,985.4 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 58.7 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.3 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,929.2 | 1.01× faster |
| Output reuse: exp | 8 × 3, float64 | 304.1 | 300.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,841.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 212.4 | 207.7 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 201.8 | 193.8 | 1.04× faster |
| Array method: reshape | 1,024 elements | 143.3 | 135.8 | 1.06× faster |
| Array method: tolist | 3 elements | 110.6 | 101.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,041.7 | 10,897.1 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,508.5 | 46,657.9 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 95.9 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 95.8 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,570.4 | 51,217.1 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,589.2 | 58,197.3 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.5 | 1,075.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,836.5 | 38,439.0 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 1,024 elements | 153.1 | 128.1 | 1.20× faster |
| Array method: transpose | 3 elements | 152.3 | 127.1 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,293.8 | 5,137.5 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.4 | 137.1 | 1.24× faster |
| Array method: reshape | 3 elements | 143.4 | 114.7 | 1.25× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,316.6 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,775.0 | 5,279.2 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.3 | 1.30× faster |
| arcsinh | 1,024 elements | 7,266.9 | 5,584.6 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.0 | 16,875.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 577.1 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 16,750.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 97.2 | 72.2 | 1.35× faster |
| Array method: ravel | 1,024 elements | 97.2 | 72.2 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,404.1 | 11,302.1 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.3 | 1,078.8 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,481.2 | 11,297.9 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,683.3 | 11,404.2 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| float64 | scalar 1,024 | 87.1 | 63.3 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| float64 | scalar 3 | 87.1 | 63.1 | 1.38× faster |
| zeros | 1,024 elements | 243.7 | 176.1 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 5,291.0 | 1.40× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,065.5 | 1,432.1 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,687.5 | 1,166.5 | 1.45× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 5,291.0 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 220.9 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| nvarray | 1,024 elements | 237.3 | 161.1 | 1.47× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 5,041.5 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,712.5 | 2,483.4 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 334.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| sqrt | 1,024 elements | 597.6 | 392.6 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.6 | 204.2 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| iterable | 3 elements | 92.7 | 59.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.5 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 220.9 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| iterable | 1,024 elements | 92.9 | 59.2 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.8 | 870.9 | 1.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 6,084.0 | 1.58× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,875.0 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 650.0 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,358.3 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,704.2 | 2,937.5 | 1.60× faster |
| maximum | 1,024 elements | 497.4 | 309.8 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 322.9 | 200.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.8 | 737.5 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| isnan | 1,024 elements | 379.8 | 234.0 | 1.62× faster |
| log | 1,024 elements | 3,247.9 | 2,000.6 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,770.5 | 1.62× faster |
| var | 1,024 elements | 5,161.7 | 3,174.4 | 1.63× faster |
| isinf | 1,024 elements | 385.8 | 237.1 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 1,903.6 | 1,168.9 | 1.63× faster |
| minimum | 1,024 elements | 497.8 | 304.8 | 1.63× faster |
| sqrt out | 512 elements | 425.0 | 258.4 | 1.64× faster |
| array | 3 elements | 224.5 | 136.4 | 1.65× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 354.5 | 1.65× faster |
| empty | 1,024 elements | 146.5 | 88.8 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 258.3 | 1.66× faster |
| Array method: copy | 1,024 elements | 336.1 | 201.7 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 2,841.7 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.3 | 1.69× faster |
| Array method: flatten | 1,024 elements | 341.2 | 201.6 | 1.69× faster |
| ndim | 3 elements | 120.0 | 70.4 | 1.70× faster |
| log2 | 1,024 elements | 3,302.9 | 1,936.0 | 1.71× faster |
| empty | 3 elements | 120.1 | 70.0 | 1.72× faster |
| var | 3 elements | 4,405.6 | 2,567.1 | 1.72× faster |
| ndim | 1,024 elements | 120.2 | 70.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 5,333.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| frombuffer.writable | 3 elements | 141.5 | 81.3 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 141.3 | 81.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,584.0 | 2,625.0 | 1.75× faster |
| zeros | 3 elements | 129.0 | 73.8 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,060.0 | 1,747.4 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| nvarray | 3 elements | 129.7 | 73.8 | 1.76× faster |
| trunc | 1,024 elements | 409.0 | 232.1 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 245.9 | 1.76× faster |
| logical not | 1,024 elements | 635.8 | 359.7 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,941.7 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 408.4 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| trunc | 3 elements | 237.5 | 133.5 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,037.5 | 5,641.7 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 5,792.0 | 1.78× faster |
| log10 | 1,024 elements | 3,573.5 | 2,000.2 | 1.79× faster |
| cos | 1,024 elements | 2,850.5 | 1,590.3 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 241.7 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,645.5 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 583.4 | 325.0 | 1.80× faster |
| isfinite | 1,024 elements | 369.6 | 205.8 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 245.8 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 245.8 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.1 | 154.2 | 1.80× faster |
| Array method: flatten | 3 elements | 173.7 | 96.6 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 170.8 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,354.5 | 5,167.0 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 375.0 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 447.2 | 245.8 | 1.82× faster |
| add | 1,024 elements | 460.0 | 252.3 | 1.82× faster |
| concatenate | 1,024 elements | 695.8 | 381.0 | 1.83× faster |
| multiply | 1,024 elements | 456.0 | 249.5 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,145.5 | 1.83× faster |
| subtract | 1,024 elements | 456.1 | 248.5 | 1.84× faster |
| sin | 1,024 elements | 2,771.3 | 1,509.5 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| Array method: copy | 3 elements | 169.6 | 92.3 | 1.84× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.6 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,187.5 | 1.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 5,542.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| fmax | 1,024 elements | 506.5 | 271.2 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 2,416.0 | 1.87× faster |
| fmin | 1,024 elements | 507.5 | 270.8 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 500.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,541.5 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 598.0 | 316.7 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,125.0 | 1.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,083.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.4 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 237.5 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 503.7 | 264.9 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 431.3 | 1.90× faster |
| square | 1,024 elements | 409.6 | 215.2 | 1.90× faster |
| right shift | 1,024 elements | 489.8 | 257.3 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| divide | 1,024 elements | 483.9 | 253.5 | 1.91× faster |
| mod | 3 elements | 273.9 | 143.3 | 1.91× faster |
| true divide | 1,024 elements | 485.5 | 253.6 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 500.0 | 1.92× faster |
| remainder | 3 elements | 274.6 | 143.1 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.0 | 239.7 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,354.2 | 1.92× faster |
| size | 3 elements | 144.6 | 75.2 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.0 | 1,125.0 | 1.93× faster |
| size | 1,024 elements | 145.0 | 75.2 | 1.93× faster |
| fromiter | 3 elements | 355.0 | 184.0 | 1.93× faster |
| fmin.different | 1,024 elements | 482.1 | 249.8 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,791.5 | 1.93× faster |
| bitwise or | 1,024 elements | 450.2 | 233.1 | 1.93× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 131.3 | 1.94× faster |
| rint | 1,024 elements | 400.2 | 206.5 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,496.2 | 1,802.5 | 1.94× faster |
| left shift | 1,024 elements | 461.3 | 237.5 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.6 | 432.5 | 1.95× faster |
| bitwise and | 1,024 elements | 449.8 | 230.7 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.2 | 2,412.5 | 1.95× faster |
| operator.left shift | 1,024 elements | 477.8 | 244.7 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,791.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 450.3 | 230.2 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 723.2 | 369.4 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 302.1 | 154.2 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| bincount | 3 elements | 235.0 | 119.6 | 1.96× faster |
| expm1 | 1,024 elements | 3,238.5 | 1,644.4 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 291.7 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 6,000.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.5 | 1.97× faster |
| arccos | 1,024 elements | 4,176.2 | 2,112.2 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,687.5 | 6,416.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,604.5 | 1.99× faster |
| arcsinh | 3 elements | 250.8 | 125.8 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,222.9 | 3,118.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 270.8 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,583.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.6 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| copy | 1,024 elements | 442.1 | 220.4 | 2.01× faster |
| empty like | 3 elements | 179.2 | 89.2 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,200.0 | 2.02× faster |
| fabs | 3 elements | 233.7 | 115.8 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 738.0 | 365.2 | 2.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 6,000.0 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 195.8 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 158.3 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 283.3 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,605.2 | 790.6 | 2.03× faster |
| signbit | 1,024 elements | 347.5 | 170.8 | 2.03× faster |
| sqrt out | 8 elements | 245.8 | 120.8 | 2.03× faster |
| abs | 1,024 elements | 408.4 | 200.7 | 2.03× faster |
| fmin | 3 elements | 266.5 | 130.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,083.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,608.5 | 787.7 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.8 | 226.7 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.8 | 227.0 | 2.05× faster |
| fmax | 3 elements | 266.5 | 129.8 | 2.05× faster |
| operator.xor | 1,024 elements | 468.1 | 227.6 | 2.06× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 202.1 | 2.06× faster |
| arctan | 1,024 elements | 3,982.3 | 1,926.3 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.8 | 2,825.0 | 2.07× faster |
| absolute | 1,024 elements | 408.4 | 197.2 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 2,645.8 | 2.07× faster |
| pow | 1,024 elements | 7,680.2 | 3,704.1 | 2.07× faster |
| power | 1,024 elements | 7,679.7 | 3,701.9 | 2.07× faster |
| deg2rad | 3 elements | 229.6 | 110.6 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 433.3 | 2.08× faster |
| integer less | 1,024 elements, int64 | 431.1 | 207.5 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 403.1 | 194.0 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,416.5 | 2.08× faster |
| sin out | 512 elements | 1,770.9 | 852.0 | 2.08× faster |
| arange | 1,024 elements | 429.5 | 206.6 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 537.5 | 258.3 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 431.8 | 207.4 | 2.08× faster |
| integer less equal | 1,024 elements, int64 | 432.3 | 207.5 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| divmod | 1,024 elements | 5,233.4 | 2,508.7 | 2.09× faster |
| integer positive | 1,024 elements, int64 | 397.3 | 190.3 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,890.7 | 1,384.2 | 2.09× faster |
| integer abs | 1,024 elements, int64 | 403.0 | 192.9 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| arctan2 | 1,024 elements | 6,827.1 | 3,261.1 | 2.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| frombuffer | 3 elements | 160.0 | 76.2 | 2.10× faster |
| frombuffer | 1,024 elements | 160.0 | 76.2 | 2.10× faster |
| integer maximum | 1,024 elements, int64 | 505.0 | 240.5 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 436.1 | 207.5 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 436.3 | 207.5 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| negative | 1,024 elements | 423.1 | 200.9 | 2.11× faster |
| radians | 3 elements | 230.4 | 109.4 | 2.11× faster |
| integer minimum | 1,024 elements, int64 | 506.8 | 240.6 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 403.8 | 191.6 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| Array method: astype | 3 elements | 212.5 | 100.4 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| floor | 1,024 elements | 404.0 | 190.7 | 2.12× faster |
| floor divide | 3 elements | 272.8 | 128.7 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 441.4 | 208.2 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 709.0 | 334.0 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,812.5 | 7,910.4 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| ceil | 1,024 elements | 405.4 | 190.6 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,208.4 | 1,975.0 | 2.13× faster |
| reshape | 1,024 elements | 410.2 | 192.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 283.4 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.5 | 2.13× faster |
| integer add | 1,024 elements, int64 | 448.8 | 210.3 | 2.13× faster |
| logical xor | 3 elements | 259.3 | 121.4 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.6 | 107.4 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 466.2 | 216.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,209.0 | 2.15× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,292.0 | 2.15× faster |
| invert | 1,024 elements | 404.5 | 187.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 270.5 | 2.16× faster |
| arcsin | 3 elements | 246.0 | 114.0 | 2.16× faster |
| integer add | 3 elements, int64 | 254.8 | 117.9 | 2.16× faster |
| square | 3 elements | 236.2 | 109.2 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 4,333.0 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 279.2 | 2.16× faster |
| divide | 3 elements | 251.9 | 116.4 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 152.1 | 2.16× faster |
| true divide | 3 elements | 252.2 | 116.5 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 448.8 | 207.2 | 2.17× faster |
| integer operator.less | 1,024 elements, int64 | 449.4 | 207.3 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 345.9 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 412.4 | 190.1 | 2.17× faster |
| log1p | 3 elements | 240.4 | 110.8 | 2.17× faster |
| bitwise not | 1,024 elements | 405.1 | 186.6 | 2.17× faster |
| log | 3 elements | 236.7 | 109.0 | 2.17× faster |
| arctan | 3 elements | 239.8 | 110.4 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 241.7 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 450.5 | 207.3 | 2.17× faster |
| logical or | 3 elements | 262.1 | 120.6 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 411.1 | 189.1 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.7 | 207.3 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.1 | 162.5 | 2.18× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 128.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 3,054.2 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| rint | 3 elements | 232.1 | 106.3 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,354.5 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.3 | 207.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,334.0 | 2.19× faster |
| bitwise invert | 1,024 elements | 408.2 | 186.6 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 837.5 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 770.5 | 2.19× faster |
| log10 | 3 elements | 238.1 | 108.5 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,112.5 | 962.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.5 | 4,458.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.0 | 4,458.0 | 2.20× faster |
| sign | 1,024 elements | 979.4 | 445.9 | 2.20× faster |
| operator.divmod | 3 elements | 606.5 | 276.0 | 2.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 312.5 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.6 | 207.7 | 2.20× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 150.0 | 2.21× faster |
| log1p | 1,024 elements | 4,583.3 | 2,075.6 | 2.21× faster |
| sinh | 3 elements | 238.3 | 107.9 | 2.21× faster |
| concatenate | 3 elements | 392.5 | 177.5 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 395.5 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,459.0 | 4,270.5 | 2.21× faster |
| log2 | 3 elements | 237.7 | 107.3 | 2.22× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 116.6 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,002.0 | 450.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 458.0 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 179.1 | 2.23× faster |
| exp | 3 elements | 235.4 | 105.4 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 354.5 | 2.23× faster |
| copysign | 3 elements | 257.5 | 115.2 | 2.24× faster |
| integer multiply | 3 elements, int64 | 254.6 | 113.9 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 90.2 | 2.24× faster |
| tan | 1,024 elements | 3,561.5 | 1,591.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,291.5 | 2.24× faster |
| random.rand | 1,024 elements | 3,778.1 | 1,683.5 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| fmin.different | 3 elements | 242.3 | 107.9 | 2.25× faster |
| integer subtract | 3 elements, int64 | 253.5 | 112.8 | 2.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.1 | 368.7 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.0 | 184.5 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 333.0 | 2.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,603.0 | 711.6 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 112.5 | 2.26× faster |
| shape | 3 elements | 134.0 | 59.2 | 2.26× faster |
| degrees | 3 elements | 229.1 | 101.1 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,270.5 | 1,000.0 | 2.27× faster |
| empty like | 1,024 elements | 208.5 | 91.7 | 2.27× faster |
| logical and | 1,024 elements | 1,055.3 | 464.1 | 2.27× faster |
| expm1 | 3 elements | 243.1 | 106.9 | 2.27× faster |
| Array method: max | 1,024 elements | 479.3 | 210.7 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.9 | 404.2 | 2.28× faster |
| rad2deg | 3 elements | 230.6 | 101.1 | 2.28× faster |
| isfinite | 3 elements | 232.5 | 101.9 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,791.5 | 5,166.5 | 2.28× faster |
| Array method: min | 1,024 elements | 479.7 | 210.1 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 116.7 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| shape | 1,024 elements | 134.6 | 58.8 | 2.29× faster |
| isinf | 3 elements | 232.9 | 101.7 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 411.6 | 179.7 | 2.29× faster |
| Array method: all | 1,024 elements | 1,068.3 | 466.2 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| atleast 1d | 3 elements | 159.0 | 69.2 | 2.30× faster |
| Output reuse: var | 512 × 3, float64 | 13,008.3 | 5,658.3 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,104.5 | 2.30× faster |
| operator.floordiv | 1,024 elements | 1,611.3 | 700.1 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,242.8 | 974.4 | 2.30× faster |
| arctan2 | 3 elements | 268.2 | 116.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,791.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 159.0 | 69.0 | 2.30× faster |
| signbit | 3 elements | 225.0 | 97.5 | 2.31× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,224.4 | 962.7 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,771.0 | 5,083.5 | 2.32× faster |
| integer power | 3 elements, int64 | 253.5 | 109.2 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,590.1 | 684.7 | 2.32× faster |
| integer pow | 3 elements, int64 | 253.6 | 109.2 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,590.3 | 684.4 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,792.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.5 | 4,916.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| integer divmod | 3 elements, int64 | 599.9 | 257.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 729.5 | 312.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,396.0 | 4,875.0 | 2.34× faster |
| vstack | 1,024 elements | 1,489.6 | 637.1 | 2.34× faster |
| isnan | 3 elements | 233.1 | 99.6 | 2.34× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 108.4 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,208.0 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| integer maximum | 3 elements, int64 | 253.5 | 107.9 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 354.5 | 2.35× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| integer minimum | 3 elements, int64 | 253.5 | 107.4 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 1,958.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,991.7 | 5,500.0 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,075.0 | 5,533.3 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,389.6 | 587.5 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,072.9 | 5,520.8 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 527.1 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 281.0 | 117.7 | 2.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,491.7 | 5,648.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.0 | 3,750.0 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 4,917.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 1,167.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,167.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,071.9 | 9,225.2 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,750.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 312.5 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,620.3 | 675.1 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 833.0 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 104.1 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 269.2 | 112.0 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,043.7 | 433.3 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,708.5 | 4,854.5 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 708.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 1,917.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 4,666.5 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,583.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 334.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 334.0 | 2.43× faster |
| left shift | 3 elements | 255.7 | 105.1 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,541.0 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 245.9 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,237.5 | 916.7 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 4,666.5 | 2.44× faster |
| right shift | 3 elements | 254.7 | 104.2 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 375.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,489.6 | 5,497.9 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,579.1 | 5,529.2 | 2.46× faster |
| Arguments: interp period | 512 elements | 9,329.2 | 3,791.6 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,543.8 | 5,497.9 | 2.46× faster |
| maximum | 3 elements | 259.9 | 105.5 | 2.46× faster |
| normalize | 1,024 elements | 1,485.3 | 601.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 270.3 | 109.2 | 2.48× faster |
| transpose | 1 × 3 | 237.7 | 96.0 | 2.48× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 5,334.0 | 2.48× faster |
| minimum | 3 elements | 260.8 | 105.3 | 2.48× faster |
| unravel index | 3 elements | 467.9 | 188.8 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| integer operator.subtract | 3 elements, int64 | 265.8 | 107.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| around.decimals | 1,024 elements | 1,960.8 | 787.9 | 2.49× faster |
| transpose | 16 × 64 | 239.0 | 96.0 | 2.49× faster |
| 3D vector component-wise division | pre-existing rows | 266.7 | 107.1 | 2.49× faster |
| arccos | 3 elements | 236.6 | 95.0 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 265.5 | 106.6 | 2.49× faster |
| reshape | 3 elements | 426.3 | 171.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 834.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 729.5 | 292.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| integer floor divide | 3 elements, int64 | 253.3 | 101.3 | 2.50× faster |
| count nonzero | 3 elements | 167.3 | 66.9 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 108.3 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 166.5 | 2.50× faster |
| copysign | 1,024 elements | 703.5 | 280.2 | 2.51× faster |
| tan | 3 elements | 236.1 | 94.0 | 2.51× faster |
| unique: return counts | 512 elements | 7,506.2 | 2,983.3 | 2.52× faster |
| column stack | 1,024 elements | 1,872.7 | 744.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 875.0 | 2.52× faster |
| round.decimals | 1,024 elements | 1,958.1 | 775.6 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 312.5 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,791.0 | 2.54× faster |
| squared distance | 1,024 elements | 970.2 | 382.4 | 2.54× faster |
| integer mod | 3 elements, int64 | 253.1 | 99.7 | 2.54× faster |
| cos | 3 elements | 236.2 | 93.0 | 2.54× faster |
| integer remainder | 3 elements, int64 | 253.5 | 99.7 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 879.2 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| logical not | 3 elements | 235.7 | 92.5 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,354.5 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 265.6 | 104.2 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.6 | 575.0 | 2.55× faster |
| hypot | 3 elements | 259.4 | 101.6 | 2.55× faster |
| bitwise or | 3 elements | 256.2 | 100.2 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,792.0 | 2.56× faster |
| integer negative | 3 elements, int64 | 227.2 | 88.8 | 2.56× faster |
| sin | 3 elements | 235.7 | 92.1 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 667.0 | 2.56× faster |
| logical and | 3 elements | 261.2 | 101.8 | 2.57× faster |
| integer positive | 3 elements, int64 | 229.0 | 89.2 | 2.57× faster |
| nonzero | 3 elements | 337.7 | 131.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.1 | 254.2 | 2.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 254.2 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 4,417.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 4,417.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| atleast 2d | 1,024 elements | 307.5 | 119.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,089.5 | 420.9 | 2.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 141.6 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 917.0 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 917.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 228.9 | 88.0 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,209.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,416.5 | 4,000.0 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 662.5 | 254.2 | 2.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 598.0 | 229.2 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,687.5 | 4,479.5 | 2.61× faster |
| integer abs | 3 elements, int64 | 229.7 | 88.0 | 2.61× faster |
| sign | 3 elements | 236.4 | 90.5 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| atleast 2d | 3 elements | 307.7 | 117.3 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,375.0 | 4,334.0 | 2.62× faster |
| isscalar | 3 elements | 467.7 | 178.1 | 2.63× faster |
| bitwise and | 3 elements | 256.6 | 97.7 | 2.63× faster |
| bitwise not | 3 elements | 231.1 | 87.9 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| positive | 3 elements | 234.1 | 89.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 792.0 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,125.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.5 | 4,333.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,541.0 | 4,000.0 | 2.64× faster |
| bitwise xor | 3 elements | 255.9 | 97.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 3,833.0 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.5 | 2.64× faster |
| isscalar | 1,024 elements | 470.8 | 177.9 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,437.0 | 2.65× faster |
| linalg.norm | 1,024 elements | 821.5 | 310.2 | 2.65× faster |
| bitwise invert | 3 elements | 232.3 | 87.7 | 2.65× faster |
| invert | 3 elements | 232.5 | 87.6 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,247.9 | 1,977.1 | 2.65× faster |
| operator.right shift | 3 elements | 269.7 | 101.6 | 2.65× faster |
| count nonzero | 1,024 elements | 511.7 | 192.5 | 2.66× faster |
| operator.left shift | 3 elements | 271.1 | 101.8 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,884.4 | 707.1 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 187.5 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 312.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 3,791.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,118.8 | 3,033.7 | 2.68× faster |
| arcsin | 1,024 elements | 4,531.5 | 1,690.8 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,354.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| integer pow | 1,024 elements, int64 | 1,814.9 | 676.0 | 2.68× faster |
| integer not equal | 3 elements, int64 | 255.4 | 95.1 | 2.69× faster |
| integer less | 3 elements, int64 | 255.1 | 94.9 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,000.0 | 4,834.0 | 2.69× faster |
| floor | 3 elements | 232.8 | 86.5 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,479.5 | 5,000.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 958.0 | 2.70× faster |
| integer greater equal | 3 elements, int64 | 255.7 | 94.8 | 2.70× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.3 | 262.5 | 2.70× faster |
| diag | 32 elements | 887.9 | 329.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,187.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,708.0 | 4,333.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,854.5 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 5,000.0 | 2.70× faster |
| integer equal | 3 elements, int64 | 255.8 | 94.5 | 2.71× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.2 | 150.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| integer less equal | 3 elements, int64 | 256.0 | 94.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,833.4 | 675.7 | 2.71× faster |
| integer greater | 3 elements, int64 | 255.9 | 94.3 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,813.4 | 667.1 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 3,292.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,479.2 | 2.73× faster |
| flip | 1,024 elements | 269.0 | 98.5 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,791.0 | 4,312.5 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 792.0 | 2.73× faster |
| flip | 3 elements | 270.8 | 99.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| around.decimals | 3 elements | 1,433.5 | 523.1 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,146.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,830.8 | 666.6 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,844.2 | 669.8 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,722.9 | 625.0 | 2.76× faster |
| integer operator.power | 1,024 elements, int64 | 1,825.7 | 661.4 | 2.76× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| operator.floordiv | 3 elements | 272.1 | 98.2 | 2.77× faster |
| pow | 3 elements | 273.6 | 98.7 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 95.0 | 2.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,667.0 | 3,125.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.5 | 2.77× faster |
| less | 3 elements | 263.0 | 94.8 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.0 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.2 | 622.9 | 2.78× faster |
| power | 3 elements | 273.8 | 98.6 | 2.78× faster |
| Array method: sum | 1,024 elements | 581.0 | 209.2 | 2.78× faster |
| column stack | 3 elements | 1,070.8 | 385.2 | 2.78× faster |
| round.decimals | 3 elements | 1,430.0 | 514.4 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| greater equal | 3 elements | 264.7 | 95.0 | 2.79× faster |
| equal | 3 elements | 263.8 | 94.5 | 2.79× faster |
| not equal | 3 elements | 264.8 | 94.8 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 208.5 | 2.80× faster |
| less equal | 3 elements | 264.3 | 94.5 | 2.80× faster |
| greater | 3 elements | 264.2 | 94.4 | 2.80× faster |
| stack | 1,024 elements | 1,558.7 | 554.4 | 2.81× faster |
| Array method: astype | 1,024 elements | 651.0 | 231.4 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| vstack | 3 elements | 1,160.6 | 411.0 | 2.82× faster |
| negative | 3 elements | 234.7 | 83.1 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.5 | 83.0 | 2.83× faster |
| sqrt | 3 elements | 227.8 | 80.6 | 2.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 889.5 | 314.5 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| absolute | 3 elements | 235.4 | 83.1 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 750.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 709.0 | 250.0 | 2.84× faster |
| ix  | 1,024 elements | 1,292.1 | 455.2 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,095.8 | 737.5 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 240.1 | 84.4 | 2.84× faster |
| arange | 3 elements | 260.3 | 91.5 | 2.84× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 269.8 | 94.7 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 570.8 | 2.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.4 | 493.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 237.1 | 83.1 | 2.85× faster |
| abs | 3 elements | 236.6 | 82.9 | 2.85× faster |
| integer operator.greater equal | 3 elements, int64 | 270.0 | 94.6 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 270.1 | 94.6 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 269.3 | 94.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,537.5 | 537.5 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 269.8 | 94.3 | 2.86× faster |
| bool | scalar 3 | 161.7 | 56.5 | 2.86× faster |
| diagonal | 1 × 3 | 406.7 | 142.1 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,459.0 | 1,208.0 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.5 | 94.4 | 2.87× faster |
| bool | scalar 1,024 | 161.9 | 56.5 | 2.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,270.5 | 792.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 238.6 | 83.2 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.8 | 94.3 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 812.5 | 2.87× faster |
| matmul | 1,024 elements | 661.4 | 230.1 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,187.5 | 4,583.5 | 2.88× faster |
| diagonal | 32 × 32 | 410.2 | 142.5 | 2.88× faster |
| floor divide | 1,024 elements | 5,162.5 | 1,792.3 | 2.88× faster |
| operator.xor | 3 elements | 275.0 | 95.4 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 271.0 | 94.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 236.2 | 81.9 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,292.0 | 2.89× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,229.0 | 4,562.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 833.0 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 229.5 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.5 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,916.5 | 1,000.0 | 2.92× faster |
| take | 1,024 elements | 2,900.0 | 993.1 | 2.92× faster |
| squeeze | 1 × 3 | 194.0 | 66.2 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,764.6 | 2.93× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 242.0 | 82.3 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,604.5 | 4,625.0 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 429.2 | 2.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 320.8 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,375.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,375.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 792.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 1,175.0 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,806.2 | 612.5 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,475.0 | 500.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 350.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 245.5 | 82.9 | 2.96× faster |
| ix  | 3 elements | 1,292.6 | 436.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,097.9 | 1,719.2 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 247.0 | 83.2 | 2.97× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 792.0 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 241.1 | 81.1 | 2.97× faster |
| dot | 1,024 elements | 505.8 | 170.1 | 2.97× faster |
| fliplr | 3 elements | 228.7 | 76.7 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 4,520.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 270.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 208.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| diag | 3 elements | 642.1 | 213.5 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 739.6 | 245.9 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,167.0 | 4,375.0 | 3.01× faster |
| array | 1,024 elements | 20,031.7 | 6,655.1 | 3.01× faster |
| ceil | 3 elements | 233.1 | 77.4 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 166.0 | 3.01× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 220.9 | 3.02× faster |
| determinant | 32 × 32 | 4,828.0 | 1,598.9 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 545.8 | 3.02× faster |
| fliplr | 1,024 elements | 230.6 | 76.2 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,541.5 | 1,500.0 | 3.03× faster |
| linalg.det | 32 × 32 | 4,841.5 | 1,599.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,500.0 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,743.7 | 1,558.3 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,208.0 | 4,334.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.2 | 3,954.2 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.5 | 3.05× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 1,791.0 | 3.06× faster |
| diff | 1,024 elements | 1,322.5 | 431.7 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.7 | 543.7 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 743.8 | 242.3 | 3.07× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 985.4 | 320.9 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,125.0 | 3.07× faster |
| Array method: min | 3 elements | 372.9 | 121.3 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.4 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 937.5 | 304.2 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 797.9 | 258.3 | 3.09× faster |
| array equiv | 3 elements | 914.0 | 295.8 | 3.09× faster |
| broadcast arrays | 3 elements | 746.9 | 241.7 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| eye | 32 × 32 | 962.5 | 310.4 | 3.10× faster |
| random.rand | 3 elements | 343.7 | 110.8 | 3.10× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 187.5 | 3.11× faster |
| inner | 1,024 elements | 613.5 | 197.3 | 3.11× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,209.0 | 3.12× faster |
| Array method: prod | 3 elements | 439.0 | 140.6 | 3.12× faster |
| add | 3 elements | 261.1 | 83.6 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,183.3 | 697.9 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| Array method: max | 3 elements | 385.0 | 122.8 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 584.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.8 | 712.5 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.5 | 542.0 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 352.1 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 312.5 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 687.5 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,250.0 | 1,975.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 500.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,276.3 | 717.7 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,229.5 | 4,166.0 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,491.7 | 2,358.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| hstack | 1,024 elements | 1,137.7 | 356.5 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,029.1 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| distance | 1,024 elements | 1,318.0 | 411.5 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| less | 1,024 elements | 666.5 | 207.7 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,125.0 | 3.21× faster |
| not equal | 1,024 elements | 669.1 | 208.2 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| less equal | 1,024 elements | 668.1 | 207.6 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| greater equal | 1,024 elements | 669.1 | 207.7 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 324.2 | 100.6 | 3.22× faster |
| equal | 1,024 elements | 669.4 | 207.7 | 3.22× faster |
| greater | 1,024 elements | 669.5 | 207.7 | 3.22× faster |
| sort | 3 elements, non-monotonic | 521.3 | 161.7 | 3.22× faster |
| moveaxis | 1 × 3 | 1,557.5 | 483.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| moveaxis | 16 × 64 | 1,560.0 | 483.3 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,145.5 | 2,833.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,021.0 | 625.0 | 3.23× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| positive | 1,024 elements | 634.1 | 194.9 | 3.25× faster |
| multiply | 3 elements | 258.0 | 79.3 | 3.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,188.0 | 979.5 | 3.25× faster |
| squared length | 1,024 elements | 521.2 | 160.1 | 3.26× faster |
| subtract | 3 elements | 257.2 | 79.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 327.7 | 100.6 | 3.26× faster |
| flatnonzero | 3 elements | 587.7 | 180.2 | 3.26× faster |
| 3D vector negation | pre-existing rows | 246.6 | 75.6 | 3.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 979.1 | 300.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.8 | 816.6 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,233.3 | 377.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 246.8 | 75.3 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 225.0 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,179.2 | 1,575.0 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.0 | 3,916.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,063.0 | 3,958.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,095.0 | 4,261.3 | 3.31× faster |
| logical xor | 1,024 elements | 969.0 | 292.7 | 3.31× faster |
| cumprod | 1,024 elements | 4,520.3 | 1,365.0 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,162.5 | 350.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.5 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| array equiv | 1,024 elements | 1,372.5 | 410.6 | 3.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 2,666.5 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 541.0 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,084.0 | 1,812.5 | 3.36× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,273.0 | 379.2 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,666.0 | 3.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,666.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,833.0 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 604.5 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,141.7 | 337.5 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.5 | 541.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| all | 1,024 elements | 1,467.5 | 433.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 583.0 | 3.40× faster |
| eye | 2 × 2 | 653.7 | 192.5 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,645.5 | 3.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,239.6 | 658.3 | 3.40× faster |
| array equal | 3 elements | 777.5 | 228.5 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 708.5 | 208.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| int64 | scalar 3 | 188.3 | 55.2 | 3.41× faster |
| 3D vector addition | pre-existing rows | 275.8 | 80.7 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,758.3 | 1,391.7 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.0 | 1,666.0 | 3.43× faster |
| int64 | scalar 1,024 | 188.5 | 55.0 | 3.43× faster |
| vecdot | 1,024 elements | 617.3 | 180.0 | 3.43× faster |
| trace | 32 × 32 | 693.1 | 202.1 | 3.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 1,516.6 | 441.7 | 3.43× faster |
| intp | scalar 1,024 | 189.6 | 55.2 | 3.43× faster |
| intp | scalar 3 | 189.8 | 55.2 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,543.8 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 459.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,875.0 | 3.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 2,500.0 | 3.45× faster |
| 2D vector addition | pre-existing rows | 274.5 | 79.4 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| operator.matmul | 1,024 elements | 666.7 | 192.7 | 3.46× faster |
| logical or | 1,024 elements | 1,055.7 | 305.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 1,667.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,750.0 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,770.5 | 1,083.5 | 3.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 216.7 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,500.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| Array method: prod | 1,024 elements | 1,761.9 | 505.0 | 3.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 209.0 | 3.49× faster |
| diff | 3 elements | 1,119.6 | 320.0 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.0 | 875.0 | 3.50× faster |
| divmod | 3 elements | 607.8 | 173.6 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.7 | 283.4 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 729.5 | 208.0 | 3.51× faster |
| full | 1,024 elements | 639.0 | 182.1 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.5 | 937.5 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 604.5 | 3.52× faster |
| rollaxis | 1 × 3 | 399.2 | 113.5 | 3.52× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,479.5 | 1,270.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 424.5 | 120.3 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,604.0 | 3.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 250.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,187.5 | 1,750.0 | 3.54× faster |
| Array method: any | 3 elements | 727.9 | 205.4 | 3.54× faster |
| rollaxis | 16 × 64 | 402.5 | 113.5 | 3.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 458.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,146.0 | 604.5 | 3.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 77.4 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 854.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,625.0 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 952.0 | 266.7 | 3.57× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 116.6 | 3.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 500.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,604.5 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 709.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,427.5 | 1,792.3 | 3.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 958.4 | 266.7 | 3.59× faster |
| 3D vector subtraction | pre-existing rows | 271.4 | 75.5 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.2 | 175.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 1,792.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 958.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,733.3 | 1,310.4 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.4 | 75.6 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,147.9 | 1,975.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 541.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,375.0 | 1,208.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,812.5 | 500.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,162.5 | 1,975.0 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,927.1 | 6,595.8 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,791.5 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| 2D vector subtraction | pre-existing rows | 269.7 | 74.2 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.8 | 425.0 | 3.64× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 114.5 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 637.5 | 175.0 | 3.64× faster |
| array equal | 1,024 elements | 1,239.6 | 340.2 | 3.64× faster |
| full like | 1,024 elements | 733.1 | 201.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,977.0 | 6,570.9 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 833.0 | 3.65× faster |
| where | 1,024 elements | 1,049.5 | 287.1 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,479.5 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| trace | 1 × 3 | 685.2 | 186.7 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 834.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 1,458.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,633.3 | 1,804.2 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,583.0 | 2,875.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 520.5 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,834.0 | 1,583.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 208.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 1,583.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,458.0 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 416.6 | 112.5 | 3.70× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,487.5 | 6,568.7 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,520.8 | 6,554.2 | 3.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,729.5 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.9 | 450.0 | 3.77× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 110.4 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 750.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,709.0 | 3.78× faster |
| identity | 32 × 32 | 1,201.5 | 317.7 | 3.78× faster |
| repeat | 1,024 elements | 1,275.8 | 336.9 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,167.0 | 833.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 833.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.4 | 212.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,197.9 | 6,600.0 | 3.82× faster |
| isneginf | 1,024 elements | 1,140.0 | 298.5 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 212.5 | 3.82× faster |
| Output reuse: less equal | 8 × 3, float64 | 414.6 | 108.4 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,277.1 | 6,585.4 | 3.84× faster |
| stack | 3 elements | 1,229.3 | 320.1 | 3.84× faster |
| take | 3 elements | 592.5 | 154.0 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 417.0 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 417.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.9 | 1,420.9 | 3.85× faster |
| round | 1,024 elements | 772.9 | 200.3 | 3.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 895.5 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.6 | 131.1 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,479.5 | 1,417.0 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,483.4 | 1,416.7 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,839.6 | 987.5 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,572.9 | 404.1 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.8 | 132.9 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,554.2 | 6,539.6 | 3.91× faster |
| ones | 1,024 elements | 706.9 | 180.9 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,673.0 | 6,566.7 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,500.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| around | 1,024 elements | 794.4 | 202.7 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,084.0 | 1,042.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.5 | 1,583.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,209.0 | 1,583.0 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| Arguments: fromiter count | 512 Python integers | 6,114.6 | 1,554.1 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.8 | 133.5 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,459.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| integer true divide | 3 elements, int64 | 526.5 | 133.4 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,167.0 | 1,562.5 | 3.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.9 | 245.8 | 3.95× faster |
| broadcast shapes | 1,024 elements | 741.5 | 187.7 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| ravel multi index | 3 elements | 597.9 | 151.0 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 528.1 | 133.3 | 3.96× faster |
| expand dims | 3 elements | 919.4 | 231.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| integer divide | 3 elements, int64 | 530.4 | 133.3 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 542.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 562.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 166.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 458.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| expand dims | 1,024 elements | 923.1 | 230.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| broadcast shapes | 3 elements | 755.4 | 187.9 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.8 | 135.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.1 | 132.0 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,677.1 | 416.7 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.6 | 112.6 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 526.8 | 130.3 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.7 | 129.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 875.0 | 4.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.0 | 458.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.0 | 130.2 | 4.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,656.2 | 408.4 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.5 | 135.0 | 4.06× faster |
| Output reuse: left shift | 8 × 3, int64 | 472.9 | 116.6 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,792.0 | 1,417.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.8 | 134.5 | 4.09× faster |
| Output reuse: less | 512 × 3, float64 | 970.9 | 237.5 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 516.0 | 125.6 | 4.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 834.0 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,041.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 312.5 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,500.0 | 4.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 270.9 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 779.2 | 187.5 | 4.16× faster |
| fromiter | 1,024 elements | 11,806.5 | 2,840.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 2,500.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.5 | 1,291.5 | 4.18× faster |
| argmax | 1,024 elements | 1,296.5 | 310.2 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 750.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Arguments: searchsorted right | 8 elements | 647.9 | 154.1 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,139.6 | 508.3 | 4.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 491.7 | 4.21× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,250.0 | 770.8 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.4 | 130.3 | 4.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.0 | 129.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,459.0 | 1,291.5 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 762.5 | 4.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| Output reuse: greater | 512 × 3, float64 | 970.9 | 229.2 | 4.24× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.6 | 4.24× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.6 | 129.7 | 4.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,859.2 | 4,685.6 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 334.0 | 4.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 750.0 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.9 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,209.0 | 1,459.0 | 4.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 875.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 166.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.0 | 126.3 | 4.27× faster |
| cumsum | 1,024 elements | 4,461.5 | 1,044.6 | 4.27× faster |
| Output reuse: equal | 512 × 3, float64 | 979.1 | 229.2 | 4.27× faster |
| Array method: sum | 3 elements | 379.1 | 88.6 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| ptp | 1,024 elements | 1,508.5 | 352.3 | 4.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,154.2 | 268.7 | 4.30× faster |
| identity | 2 × 2 | 887.1 | 206.5 | 4.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 479.1 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,166.7 | 270.8 | 4.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 541.0 | 4.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,420.8 | 329.2 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,083.0 | 250.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,396.0 | 321.5 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.2 | 4,614.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.5 | 291.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 854.5 | 4.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 854.5 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,270.5 | 291.0 | 4.37× faster |
| bincount | 1,024 elements | 1,551.7 | 355.4 | 4.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,160.5 | 952.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 546.3 | 124.7 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| interp.unordered | 3 elements | 508.5 | 115.8 | 4.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,291.5 | 520.5 | 4.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 183.4 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 500.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 584.0 | 4.42× faster |
| meshgrid | two 3-element vectors | 5,867.5 | 1,326.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 583.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 334.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| array split | 1,024 elements | 3,541.5 | 796.5 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.5 | 584.0 | 4.46× faster |
| interp | 3 elements | 505.6 | 113.3 | 4.46× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,950.0 | 1,108.3 | 4.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 708.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 625.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 541.0 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 291.0 | 4.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.0 | 708.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| Arguments: full like shape | 8 × 3, float64 | 833.3 | 183.3 | 4.55× faster |
| split | 1,024 elements | 3,870.4 | 850.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,562.5 | 562.5 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 583.0 | 4.57× faster |
| prod | 1,024 elements | 2,147.1 | 469.2 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.5 | 145.5 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 500.0 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,104.5 | 458.0 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| broadcast to | 3 elements | 1,393.5 | 301.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.0 | 97.3 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| broadcast to | 1,024 elements | 1,395.8 | 301.5 | 4.63× faster |
| indices | 32 × 32 | 2,049.6 | 442.3 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 458.4 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,333.3 | 287.5 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.7 | 97.5 | 4.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,520.5 | 542.0 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,802.1 | 1,462.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,354.5 | 291.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 625.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as right operand | 453.1 | 97.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 454.8 | 97.3 | 4.67× faster |
| array split | 3 elements | 3,062.7 | 654.4 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 583.0 | 4.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,129.2 | 454.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,167.0 | 2,167.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 416.0 | 4.71× faster |
| matmul | 3 elements | 514.7 | 109.2 | 4.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,258.3 | 479.1 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| ones like | 1,024 elements | 854.2 | 181.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 312.5 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,587.5 | 545.8 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.9 | 95.1 | 4.74× faster |
| zeros like | 1,024 elements | 805.2 | 169.7 | 4.74× faster |
| full | 3 elements | 473.3 | 99.6 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.4 | 92.4 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.4 | 94.2 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| in-place left shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,683.3 | 6,820.9 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 625.0 | 4.80× faster |
| where | 3 elements | 517.9 | 107.8 | 4.80× faster |
| split | 3 elements | 3,415.4 | 707.9 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 917.0 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.0 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 833.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,873.0 | 1,004.2 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.2 | 97.7 | 4.86× faster |
| full like | 3 elements | 575.6 | 118.3 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.1 | 90.9 | 4.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 708.0 | 4.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 587.5 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 166.7 | 4.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 917.0 | 4.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,595.8 | 325.0 | 4.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.0 | 97.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| nonzero | 1,024 elements | 2,396.9 | 485.8 | 4.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,520.5 | 916.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 916.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,292.0 | 667.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 475.8 | 96.4 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.3 | 583.4 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.3 | 158.3 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.3 | 96.0 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.0 | 93.6 | 4.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 542.0 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| sum | 1,024 elements | 1,045.7 | 210.8 | 4.96× faster |
| flatnonzero | 1,024 elements | 2,648.3 | 533.7 | 4.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 916.0 | 4.98× faster |
| 3D vector addition | existing row, tuple as left operand | 478.3 | 95.9 | 4.99× faster |
| std | 1,024 elements | 5,430.2 | 1,088.3 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.0 | 5.00× faster |
| vecdot | 3 elements | 468.5 | 93.7 | 5.00× faster |
| repeat | 3 elements | 560.8 | 112.1 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 583.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.0 | 94.1 | 5.02× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,812.5 | 558.4 | 5.04× faster |
| remainder | 1,024 elements | 5,231.6 | 1,037.9 | 5.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.4 | 92.3 | 5.05× faster |
| mod | 1,024 elements | 5,231.1 | 1,034.8 | 5.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 750.0 | 5.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,791.7 | 354.1 | 5.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,691.6 | 5,862.5 | 5.06× faster |
| Output reuse: round | 8 × 3, float64 | 633.3 | 125.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 1,206.3 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.3 | 443.7 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 1,937.5 | 5.10× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,000.0 | 1,958.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 583.0 | 5.11× faster |
| integer operator.matmul | 3 elements, int64 | 494.4 | 96.4 | 5.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,647.9 | 320.8 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,291.0 | 250.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| amax | 1,024 elements | 910.8 | 175.9 | 5.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 562.5 | 5.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,454.2 | 858.3 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,245.9 | 5,825.0 | 5.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 520.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 583.5 | 5.21× faster |
| amin | 1,024 elements | 915.8 | 175.5 | 5.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.0 | 833.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.0 | 458.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,887.9 | 356.3 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.6 | 57.2 | 5.31× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 133.3 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.0 | 584.0 | 5.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 854.5 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 283.3 | 5.34× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.3 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,792.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 541.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 542.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,812.5 | 5.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 541.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 758.4 | 139.6 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| Array method: all | 3 elements | 653.2 | 119.4 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 292.0 | 5.49× faster |
| linspace: dtype=float64 | 512 samples | 3,045.8 | 554.2 | 5.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 417.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.5 | 584.0 | 5.53× faster |
| random.randint | 1,024 elements | 8,487.1 | 1,533.8 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,522.9 | 275.0 | 5.54× faster |
| Array method: any | 1,024 elements | 1,125.4 | 203.1 | 5.54× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,795.8 | 504.2 | 5.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 562.5 | 5.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,104.0 | 917.0 | 5.57× faster |
| degrees | 1,024 elements | 1,271.0 | 228.1 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,614.4 | 648.3 | 5.58× faster |
| interp.unordered | 1,024 elements | 51,984.8 | 9,295.8 | 5.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,541.7 | 275.0 | 5.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,429.2 | 433.3 | 5.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 437.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| deg2rad | 1,024 elements | 1,269.9 | 224.9 | 5.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| rad2deg | 1,024 elements | 1,272.6 | 224.7 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,416.0 | 250.0 | 5.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,187.5 | 562.5 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| radians | 1,024 elements | 1,271.8 | 223.8 | 5.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 687.5 | 5.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 541.0 | 5.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 604.5 | 5.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,393.7 | 766.7 | 5.73× faster |
| Output reuse: amin | 512 × 3, float64 | 6,625.0 | 1,152.1 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,833.0 | 5.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,047.9 | 1,216.7 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,396.0 | 583.5 | 5.82× faster |
| argmin | 3 elements | 614.6 | 105.6 | 5.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 500.0 | 5.83× faster |
| fabs | 1,024 elements | 1,285.6 | 219.6 | 5.85× faster |
| tile | 1,024 elements | 1,891.7 | 323.1 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,381.2 | 406.3 | 5.86× faster |
| Array method: mean | 3 elements | 1,181.2 | 201.5 | 5.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,172.9 | 200.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,745.7 | 638.7 | 5.86× faster |
| argmax | 3 elements | 614.4 | 104.2 | 5.90× faster |
| searchsorted | 3 elements | 570.0 | 96.0 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 370.8 | 5.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 295.9 | 5.97× faster |
| unique: return index | 512 elements | 13,616.6 | 2,275.0 | 5.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,175.0 | 362.5 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| in-place mod | 3 elements | 500.0 | 83.0 | 6.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 158.3 | 6.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.0 | 792.0 | 6.05× faster |
| around | 3 elements | 619.4 | 102.3 | 6.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 291.7 | 6.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| inner | 3 elements | 467.9 | 76.9 | 6.08× faster |
| operator.matmul | 3 elements | 516.0 | 84.6 | 6.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.4 | 416.7 | 6.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 416.5 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 459.0 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,093.8 | 177.1 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 209.0 | 6.18× faster |
| hstack | 3 elements | 828.1 | 133.1 | 6.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,345.9 | 533.4 | 6.27× faster |
| argsort | 3 elements, non-monotonic | 712.1 | 113.5 | 6.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,166.0 | 500.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 179.2 | 6.35× faster |
| linspace: dtype=int64 | 512 samples | 3,756.3 | 591.6 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 458.0 | 6.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 191.7 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,350.0 | 6.43× faster |
| mean | 1,024 elements | 1,575.4 | 244.8 | 6.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 791.0 | 6.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,354.5 | 208.5 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 417.0 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,652.0 | 254.2 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 458.0 | 6.51× faster |
| round | 3 elements | 589.6 | 90.4 | 6.52× faster |
| unique: return index | 8 elements | 2,593.8 | 395.8 | 6.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 845.9 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 364.4 | 54.9 | 6.64× faster |
| dot | 3 elements | 364.4 | 54.9 | 6.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.5 | 500.0 | 6.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,031.3 | 154.2 | 6.69× faster |
| diagflat | 32 elements | 2,484.0 | 370.8 | 6.70× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 779.2 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 364.1 | 54.2 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 1,959.0 | 291.5 | 6.72× faster |
| ones | 3 elements | 541.5 | 80.2 | 6.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 137.5 | 6.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 929.2 | 137.5 | 6.76× faster |
| Output reuse: amin | 8 × 3, float64 | 1,231.3 | 181.2 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,487.5 | 658.3 | 6.82× faster |
| Output reuse: any | 8 × 3, float64 | 1,166.7 | 170.9 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 416.0 | 6.86× faster |
| Output reuse: all | 8 × 3, float64 | 1,175.0 | 170.9 | 6.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,839.6 | 1,137.5 | 6.89× faster |
| Arguments: unique options | 512 elements | 20,152.0 | 2,914.6 | 6.91× faster |
| ones like | 3 elements | 687.7 | 99.4 | 6.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,602.1 | 1,820.8 | 6.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 458.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,370.8 | 1,754.1 | 7.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 459.0 | 7.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 250.0 | 7.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 304.2 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| squared length | 3 elements | 381.7 | 53.6 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.5 | 53.7 | 7.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,431.2 | 1,743.7 | 7.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,510.5 | 352.1 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,416.7 | 479.1 | 7.13× faster |
| argmin | 1,024 elements | 1,298.3 | 181.7 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 380.8 | 53.1 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 708.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 458.0 | 7.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 709.0 | 7.20× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.9 | 131.2 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| isclose | 1,024 elements | 9,811.2 | 1,360.0 | 7.21× faster |
| linspace: dtype=float64 | 8 samples | 2,595.8 | 352.1 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,095.8 | 6,775.0 | 7.39× faster |
| outer | 3 elements | 1,087.1 | 146.7 | 7.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,812.6 | 379.2 | 7.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,489.6 | 333.4 | 7.47× faster |
| linspace: dtype=int64 | 8 samples | 2,987.5 | 400.0 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,875.0 | 1,584.0 | 7.50× faster |
| allclose | 1,024 elements | 10,782.3 | 1,424.8 | 7.57× faster |
| ptp | 3 elements | 1,320.4 | 174.4 | 7.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,516.7 | 200.0 | 7.58× faster |
| isposinf | 1,024 elements | 1,482.5 | 195.2 | 7.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 625.0 | 7.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 459.0 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| cumsum | 3 elements | 841.7 | 110.0 | 7.65× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 5,404.2 | 704.2 | 7.67× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,887.5 | 2,716.6 | 7.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,512.5 | 195.9 | 7.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,161.9 | 149.1 | 7.79× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 104.1 | 7.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 458.0 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,173.8 | 531.7 | 7.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,959.0 | 375.0 | 7.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 417.0 | 7.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,291.0 | 667.0 | 7.93× faster |
| isneginf | 3 elements | 771.3 | 97.1 | 7.94× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,631.3 | 204.1 | 7.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,631.3 | 204.1 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| random.uniform | 3 elements | 1,057.9 | 131.9 | 8.02× faster |
| prod | 3 elements | 841.3 | 104.8 | 8.03× faster |
| outer | 1,024 elements | 8,666.2 | 1,075.8 | 8.06× faster |
| squared distance | 3 elements | 625.6 | 76.9 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 627.3 | 76.8 | 8.17× faster |
| linspace: dtype=bool | 8 samples | 2,773.0 | 337.5 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 375.0 | 8.22× faster |
| zeros like | 3 elements | 638.9 | 77.6 | 8.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,237.5 | 150.0 | 8.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,164.6 | 504.1 | 8.26× faster |
| linspace: retstep=True | 512 samples | 2,862.5 | 345.8 | 8.28× faster |
| linspace: endpoint=False | 512 samples | 2,658.3 | 320.8 | 8.29× faster |
| cross | 1,024 × 3 | 14,940.6 | 1,795.8 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,416.7 | 645.8 | 8.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.2 | 116.7 | 8.39× faster |
| diagflat | 3 elements | 2,196.7 | 261.5 | 8.40× faster |
| indices | 2 × 2 | 1,481.9 | 176.0 | 8.42× faster |
| 2D vector squared distance | pre-existing rows | 624.7 | 74.0 | 8.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,688.0 | 1,375.0 | 8.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,135.4 | 133.4 | 8.51× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 208.0 | 8.61× faster |
| any | 3 elements | 1,085.4 | 125.6 | 8.64× faster |
| cumprod | 3 elements | 820.0 | 94.7 | 8.66× faster |
| linspace: retstep=True | 8 samples | 2,418.7 | 279.1 | 8.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 443.7 | 8.82× faster |
| linspace: endpoint=False | 8 samples | 2,227.1 | 252.1 | 8.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,112.5 | 125.0 | 8.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,084.0 | 458.0 | 8.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 458.5 | 9.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,152.0 | 2,220.8 | 9.07× faster |
| interp.periodic | 3 elements | 5,265.6 | 575.2 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| amax | 3 elements | 816.9 | 87.7 | 9.31× faster |
| 3D vector distance | pre-existing rows | 959.1 | 102.6 | 9.35× faster |
| sum | 3 elements | 843.9 | 90.2 | 9.36× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.5 | 358.4 | 9.38× faster |
| distance | 3 elements | 961.8 | 102.5 | 9.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,197.9 | 127.0 | 9.43× faster |
| linspace | 1,024 elements | 2,974.5 | 314.7 | 9.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 646.0 | 9.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| amin | 3 elements | 825.7 | 86.7 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.4 | 225.0 | 9.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 229.2 | 9.60× faster |
| 2D vector distance | pre-existing rows | 965.6 | 99.7 | 9.69× faster |
| clip | 3 elements | 1,154.6 | 118.4 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.0 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,166.5 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.5 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,472.9 | 351.7 | 9.87× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 102.0 | 10.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 167.0 | 10.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.5 | 625.0 | 10.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,068.8 | 200.0 | 10.34× faster |
| isposinf | 3 elements | 1,014.6 | 97.9 | 10.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 625.0 | 10.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 175.0 | 10.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,643.7 | 158.3 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,521.0 | 625.0 | 10.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,258.4 | 675.0 | 10.75× faster |
| 3D vector length (norm) | pre-existing rows | 678.1 | 61.7 | 10.99× faster |
| linalg.norm | 3 elements | 678.7 | 61.7 | 11.00× faster |
| mean | 3 elements | 1,384.2 | 122.9 | 11.26× faster |
| 2D vector length (norm) | pre-existing rows | 684.0 | 60.7 | 11.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,687.5 | 500.0 | 11.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 208.0 | 11.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.5 | 500.0 | 11.62× faster |
| nansum | 3 elements, finite/NaN | 2,121.7 | 182.5 | 11.63× faster |
| random.randint | 3 elements | 2,167.1 | 186.2 | 11.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,437.0 | 208.5 | 11.69× faster |
| any | 1,024 elements | 1,487.3 | 125.4 | 11.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,193.7 | 1,268.7 | 11.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,812.0 | 479.5 | 12.12× faster |
| interp | 1,024 elements | 4,867.1 | 397.7 | 12.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,146.0 | 500.0 | 12.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.7 | 120.9 | 12.34× faster |
| all | 3 elements | 1,055.8 | 85.5 | 12.35× faster |
| Output reuse: var | 8 × 3, float64 | 5,118.8 | 412.5 | 12.41× faster |
| unique: return counts | 8 elements | 4,393.8 | 350.0 | 12.55× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,575.0 | 204.1 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.0 | 459.0 | 12.62× faster |
| linalg.det | 3 × 3 | 1,435.2 | 110.7 | 12.96× faster |
| determinant | 3 × 3 | 1,438.1 | 110.8 | 12.98× faster |
| roll | 3 elements | 3,281.9 | 251.0 | 13.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,712.5 | 2,325.0 | 13.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,166.5 | 459.0 | 13.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,568.7 | 562.5 | 13.46× faster |
| Output reuse: std | 8 × 3, float64 | 5,402.1 | 400.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 458.0 | 13.51× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,285.4 | 2,302.1 | 13.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 459.0 | 13.62× faster |
| argwhere | 3 elements | 1,260.5 | 91.3 | 13.81× faster |
| linspace | 3 elements | 2,274.5 | 162.8 | 13.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| tile | 3 elements | 1,613.3 | 114.2 | 14.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,887.5 | 133.4 | 14.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,312.0 | 375.0 | 14.17× faster |
| Arguments: unique equal nan | 8 elements | 4,375.0 | 308.3 | 14.19× faster |
| normalize | 3 elements | 1,094.1 | 77.0 | 14.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,708.3 | 2,329.2 | 14.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,731.2 | 454.2 | 14.82× faster |
| 3D vector normalization | pre-existing rows | 1,130.5 | 76.1 | 14.86× faster |
| Arguments: unique options | 8 elements | 7,552.1 | 508.3 | 14.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 333.0 | 14.89× faster |
| 2D vector normalization | pre-existing rows | 1,130.0 | 74.8 | 15.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 333.0 | 15.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,437.5 | 354.5 | 15.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,243.7 | 339.6 | 15.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,752.0 | 816.7 | 15.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,316.7 | 145.9 | 15.88× faster |
| Arguments: var correction | 8 × 3, float64 | 5,170.8 | 325.0 | 15.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,937.4 | 433.4 | 16.01× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,602.1 | 1,716.7 | 16.08× faster |
| nanmin | 3 elements, finite/NaN | 1,515.0 | 94.2 | 16.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,729.5 | 354.5 | 16.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,714.6 | 1,712.5 | 16.18× faster |
| nanmax | 3 elements, finite/NaN | 1,510.6 | 92.9 | 16.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,303.8 | 1,659.0 | 16.46× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,583.0 | 333.0 | 16.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.0 | 334.0 | 16.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,545.9 | 329.2 | 16.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,454.2 | 1,687.5 | 16.86× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,498.0 | 1,689.6 | 16.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,162.5 | 304.2 | 16.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 334.0 | 17.09× faster |
| random.seed | seed value | 1,512.9 | 87.7 | 17.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 208.0 | 17.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,791.7 | 1,445.8 | 17.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,997.9 | 1,441.7 | 18.03× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,420.9 | 300.0 | 18.07× faster |
| Arguments: std correction | 8 × 3, float64 | 5,443.7 | 300.0 | 18.15× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,495.8 | 1,420.9 | 18.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,687.5 | 1,418.8 | 18.81× faster |
| Array protocol: contains | 3 int64 elements | 964.3 | 50.5 | 19.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,883.4 | 714.5 | 19.43× faster |
| unique | 3 elements | 3,875.0 | 186.7 | 20.76× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,433.3 | 2,300.0 | 22.36× faster |
| unique | 1,024 elements | 13,561.3 | 524.9 | 25.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,806.3 | 602.0 | 26.26× faster |
| std | 3 elements | 4,736.0 | 176.5 | 26.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,198.7 | 1,302.7 | 28.56× faster |
| unique: axis=0, return index | 8 × 2 | 13,029.2 | 437.5 | 29.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,950.0 | 602.1 | 29.81× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,570.8 | 5,412.5 | 32.25× faster |
| unique: axis=0, return counts | 512 × 2 | 128,616.7 | 3,908.3 | 32.91× faster |
| unique: axis=0, return counts | 8 × 2 | 14,637.5 | 441.7 | 33.14× faster |
| isclose | 3 elements | 7,483.1 | 213.1 | 35.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,039.6 | 3,993.7 | 36.07× faster |
| unique: axis=0, return index | 512 × 2 | 136,566.6 | 3,397.9 | 40.19× faster |
| allclose | 3 elements | 8,421.0 | 122.5 | 68.74× faster |
| 3D vector cross product | pre-existing rows | 9,478.0 | 80.7 | 117.45× faster |
| cross | 3 elements | 9,515.3 | 80.6 | 118.06× faster |
| Array protocol: repr | 3 int64 elements | 10,011.0 | 81.5 | 122.83× faster |
| coplanar | 4 points | 11,805.6 | 49.4 | 238.98× faster |
| coplanar | 1,024 points | 696,900.8 | 1,081.9 | 644.15× faster |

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

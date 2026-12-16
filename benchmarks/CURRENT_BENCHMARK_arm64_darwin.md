# nvarray full benchmark (arm64, darwin)

**2026-12-16 11:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.34× faster** · Average nvarray vs NumPy: **5.04× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 58.5 | 62.9 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 62.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 61.9 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 60.0 | 1.03× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.2 | 2,801.3 | 1.02× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 300.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 9,829.2 | 9,737.5 | 1.01× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 3,908.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 11,870.8 | 11,616.7 | 1.02× faster |
| Array method: reshape | 1,024 elements | 137.7 | 133.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 201.8 | 192.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 218.4 | 207.7 | 1.05× faster |
| Array method: tobytes | 3 elements | 80.8 | 74.3 | 1.09× faster |
| Array method: tolist | 3 elements | 108.2 | 99.2 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,764.4 | 10,607.1 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,513.1 | 46,656.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,270.4 | 58,270.4 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 104.2 | 91.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,648.1 | 51,360.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,771.9 | 38,438.3 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.2 | 1,073.1 | 1.17× faster |
| Array method: transpose | 1,024 elements | 149.0 | 127.5 | 1.17× faster |
| Array method: transpose | 3 elements | 150.6 | 127.5 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.1 | 135.8 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 408.3 | 329.2 | 1.24× faster |
| Array method: reshape | 3 elements | 140.6 | 112.9 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,279.1 | 5,016.7 | 1.25× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 105.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,750.0 | 5,247.9 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| arcsinh | 1,024 elements | 7,266.9 | 5,583.1 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 16,958.0 | 1.30× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,162.5 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 745.8 | 566.6 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 16,791.0 | 1.33× faster |
| zeros | 1,024 elements | 235.2 | 175.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 95.9 | 71.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 83.4 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,339.6 | 11,300.0 | 1.36× faster |
| Array method: ravel | 3 elements | 95.9 | 70.5 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,416.7 | 11,291.7 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,600.0 | 11,366.7 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.9 | 1,076.6 | 1.37× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,333.0 | 1.39× faster |
| float64 | scalar 3 | 85.0 | 60.4 | 1.41× faster |
| float64 | scalar 1,024 | 84.8 | 60.2 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 354.5 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 791.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 308.3 | 212.5 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,052.6 | 1,407.4 | 1.46× faster |
| Output reuse: log10 | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,208.0 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 312.5 | 1.47× faster |
| nvarray | 1,024 elements | 233.6 | 158.4 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 210.4 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| sqrt | 1,024 elements | 594.1 | 395.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,000.0 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,345.8 | 870.8 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 310.4 | 200.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 218.8 | 1.56× faster |
| iterable | 1,024 elements | 92.7 | 59.2 | 1.57× faster |
| iterable | 3 elements | 92.5 | 59.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 308.3 | 195.9 | 1.57× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 195.9 | 1.57× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 206.3 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 6,083.5 | 1.58× faster |
| maximum | 1,024 elements | 488.7 | 309.9 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,875.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 3,700.0 | 2,312.5 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.4 | 733.3 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.5 | 1.62× faster |
| log | 1,024 elements | 3,185.4 | 1,964.4 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| minimum | 1,024 elements | 495.2 | 304.8 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.5 | 1.63× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 666.0 | 1.63× faster |
| Output reuse: tan | 8 × 3, float64 | 318.7 | 195.9 | 1.63× faster |
| sqrt out | 512 elements | 420.8 | 258.3 | 1.63× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 2,883.3 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 429.2 | 262.5 | 1.64× faster |
| empty | 1,024 elements | 142.8 | 87.2 | 1.64× faster |
| array | 3 elements | 216.3 | 130.9 | 1.65× faster |
| empty | 3 elements | 114.0 | 68.7 | 1.66× faster |
| nvarray | 3 elements | 120.3 | 72.2 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.6 | 204.2 | 1.67× faster |
| zeros | 3 elements | 123.5 | 73.5 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,712.5 | 2,191.7 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 2,791.7 | 1.70× faster |
| log2 | 1,024 elements | 3,300.8 | 1,938.3 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 1,903.5 | 1,112.1 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 336.5 | 195.2 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,292.0 | 1.72× faster |
| Array method: flatten | 1,024 elements | 339.9 | 196.8 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 266.7 | 154.1 | 1.73× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 312.5 | 1.73× faster |
| ndim | 1,024 elements | 122.7 | 70.6 | 1.74× faster |
| ndim | 3 elements | 122.7 | 70.4 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 139.6 | 80.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 139.4 | 79.8 | 1.75× faster |
| log10 | 1,024 elements | 3,505.6 | 2,001.5 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 333.0 | 1.75× faster |
| trunc | 3 elements | 236.7 | 134.8 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,028.8 | 1,709.9 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 150.0 | 1.78× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,292.0 | 1.78× faster |
| isnan | 1,024 elements | 379.2 | 211.9 | 1.79× faster |
| cos | 1,024 elements | 2,849.1 | 1,592.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,584.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,584.0 | 1.79× faster |
| isinf | 1,024 elements | 379.8 | 211.5 | 1.80× faster |
| add | 1,024 elements | 454.6 | 252.9 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,208.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 148.0 | 1.80× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,883.3 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 5,604.5 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.6 | 243.7 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,750.0 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 447.7 | 247.5 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 573.0 | 316.7 | 1.81× faster |
| subtract | 1,024 elements | 452.9 | 250.3 | 1.81× faster |
| concatenate | 1,024 elements | 681.3 | 374.6 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.0 | 1.82× faster |
| logical not | 1,024 elements | 632.4 | 347.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 433.3 | 237.5 | 1.82× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 237.5 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 670.8 | 366.7 | 1.83× faster |
| multiply | 1,024 elements | 456.5 | 249.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 437.5 | 237.5 | 1.84× faster |
| Array method: copy | 3 elements | 163.3 | 88.6 | 1.84× faster |
| sin | 1,024 elements | 2,785.5 | 1,510.0 | 1.84× faster |
| Output reuse: floor | 512 × 3, float64 | 454.2 | 245.8 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,167.0 | 1.86× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,250.0 | 6,541.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| remainder | 3 elements | 263.7 | 140.3 | 1.88× faster |
| mod | 3 elements | 264.8 | 140.3 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,125.0 | 1.89× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 227.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 804.1 | 425.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 804.1 | 425.0 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 5,459.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 545.8 | 287.5 | 1.90× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,584.0 | 5,041.0 | 1.90× faster |
| right shift | 1,024 elements | 490.3 | 257.4 | 1.90× faster |
| true divide | 1,024 elements | 482.4 | 253.2 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 293.8 | 154.1 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.8 | 312.5 | 1.91× faster |
| sin out | 8 elements | 262.5 | 137.5 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 804.2 | 420.9 | 1.91× faster |
| integer multiply | 1,024 elements, int64 | 709.4 | 371.2 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.5 | 240.7 | 1.91× faster |
| divide | 1,024 elements | 484.6 | 253.2 | 1.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 808.4 | 420.9 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 312.5 | 162.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,125.0 | 1.93× faster |
| Output reuse: tan | 512 × 3, float64 | 4,445.8 | 2,308.3 | 1.93× faster |
| fromiter | 3 elements | 350.4 | 181.9 | 1.93× faster |
| left shift | 1,024 elements | 459.3 | 238.1 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.0 | 2,375.0 | 1.93× faster |
| Array method: flatten | 3 elements | 171.6 | 88.9 | 1.93× faster |
| sinh | 1,024 elements | 3,494.0 | 1,802.7 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 827.5 | 426.9 | 1.94× faster |
| bitwise or | 1,024 elements | 449.7 | 231.7 | 1.94× faster |
| bitwise and | 1,024 elements | 448.1 | 230.6 | 1.94× faster |
| bitwise xor | 1,024 elements | 448.3 | 230.7 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 433.4 | 222.9 | 1.94× faster |
| trunc | 1,024 elements | 409.0 | 210.2 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 416.5 | 1.95× faster |
| size | 3 elements | 144.6 | 73.7 | 1.96× faster |
| size | 1,024 elements | 144.6 | 73.7 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.9 | 1,644.8 | 1.97× faster |
| empty like | 3 elements | 177.7 | 90.4 | 1.97× faster |
| operator.right shift | 1,024 elements | 502.8 | 255.5 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 558.4 | 283.3 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 6,000.0 | 1.97× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,458.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 525.0 | 1.98× faster |
| arcsinh | 3 elements | 251.5 | 127.1 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 405.4 | 204.5 | 1.98× faster |
| arccos | 1,024 elements | 4,173.3 | 2,099.0 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,362.5 | 1.99× faster |
| integer operator.multiply | 1,024 elements, int64 | 724.8 | 363.8 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,110.5 | 3,058.3 | 2.00× faster |
| fabs | 3 elements | 231.0 | 115.6 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 416.0 | 2.00× faster |
| operator.left shift | 1,024 elements | 472.5 | 235.3 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,448.0 | 2,204.1 | 2.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 6,000.0 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 150.0 | 2.03× faster |
| square | 1,024 elements | 400.6 | 197.5 | 2.03× faster |
| arctan | 1,024 elements | 3,907.9 | 1,925.0 | 2.03× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.4 | 227.8 | 2.03× faster |
| operator.xor | 1,024 elements | 463.0 | 227.5 | 2.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,541.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.5 | 227.3 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.3 | 200.0 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 885.4 | 433.4 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 391.7 | 191.7 | 2.04× faster |
| Output reuse: signbit | 512 × 3, float64 | 366.7 | 179.2 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.6 | 791.2 | 2.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 410.4 | 200.0 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 395.5 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 533.3 | 258.4 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 400.4 | 193.9 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,601.3 | 775.0 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 395.1 | 191.2 | 2.07× faster |
| copy | 1,024 elements | 442.9 | 213.8 | 2.07× faster |
| integer add | 1,024 elements, int64 | 442.3 | 213.1 | 2.08× faster |
| power | 1,024 elements | 7,676.2 | 3,696.4 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 395.2 | 190.3 | 2.08× faster |
| frombuffer | 1,024 elements | 156.3 | 75.2 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 520.5 | 250.0 | 2.08× faster |
| divmod | 1,024 elements | 5,246.2 | 2,519.1 | 2.08× faster |
| deg2rad | 3 elements | 229.6 | 110.1 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 432.8 | 207.5 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 145.8 | 2.09× faster |
| arcsin | 3 elements | 241.2 | 115.6 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 433.3 | 207.6 | 2.09× faster |
| logical xor | 3 elements | 253.6 | 121.5 | 2.09× faster |
| integer less | 1,024 elements, int64 | 433.2 | 207.5 | 2.09× faster |
| sin out | 512 elements | 1,783.4 | 854.1 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,770.5 | 4,666.5 | 2.09× faster |
| floor divide | 3 elements | 268.5 | 128.2 | 2.09× faster |
| bitwise invert | 1,024 elements | 398.9 | 190.4 | 2.10× faster |
| invert | 1,024 elements | 397.3 | 189.6 | 2.10× faster |
| reshape | 1,024 elements | 408.7 | 195.0 | 2.10× faster |
| radians | 3 elements | 229.0 | 109.2 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 417.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.4 | 254.1 | 2.10× faster |
| frombuffer | 3 elements | 156.2 | 74.4 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 436.0 | 207.6 | 2.10× faster |
| pow | 1,024 elements | 7,676.2 | 3,654.4 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 436.4 | 207.5 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 587.5 | 279.2 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 333.4 | 158.4 | 2.10× faster |
| arctan2 | 1,024 elements | 6,850.7 | 3,253.8 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 1,375.0 | 2.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.8 | 2,772.9 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 408.1 | 193.5 | 2.11× faster |
| sqrt out | 8 elements | 241.7 | 114.6 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| negative | 1,024 elements | 408.4 | 193.6 | 2.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 412.4 | 195.4 | 2.11× faster |
| ceil | 1,024 elements | 404.9 | 191.8 | 2.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.3 | 2,595.8 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,770.5 | 4,625.0 | 2.11× faster |
| absolute | 1,024 elements | 408.2 | 193.0 | 2.12× faster |
| integer maximum | 1,024 elements, int64 | 505.2 | 238.8 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.5 | 4,458.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.0 | 4,458.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,334.0 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,535.4 | 7,770.9 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,122.9 | 1,937.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 508.2 | 238.4 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 443.4 | 208.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 459.0 | 2.13× faster |
| arange | 1,024 elements | 419.6 | 196.6 | 2.13× faster |
| abs | 1,024 elements | 406.6 | 190.5 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 587.5 | 275.0 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 442.9 | 207.3 | 2.14× faster |
| logical or | 3 elements | 256.2 | 119.9 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 712.5 | 333.4 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 445.9 | 208.5 | 2.14× faster |
| rad2deg | 3 elements | 229.3 | 107.1 | 2.14× faster |
| true divide | 3 elements | 245.0 | 114.4 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 2,839.1 | 1,324.6 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 589.5 | 275.0 | 2.14× faster |
| fmax | 1,024 elements | 496.2 | 230.8 | 2.15× faster |
| rint | 1,024 elements | 392.9 | 182.7 | 2.15× faster |
| Array method: astype | 3 elements | 208.9 | 97.1 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 446.5 | 207.4 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.5 | 207.3 | 2.15× faster |
| integer add | 3 elements, int64 | 250.8 | 116.4 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.5 | 2.16× faster |
| concatenate | 3 elements | 381.9 | 176.9 | 2.16× faster |
| bitwise not | 1,024 elements | 407.0 | 188.5 | 2.16× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,270.5 | 2.16× faster |
| log1p | 3 elements | 240.8 | 111.5 | 2.16× faster |
| fmin | 1,024 elements | 504.8 | 233.5 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.0 | 107.3 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 250.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 125.0 | 2.16× faster |
| divide | 3 elements | 252.0 | 116.4 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.1 | 175.0 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 406.2 | 187.4 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 320.9 | 148.0 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,825.0 | 841.6 | 2.17× faster |
| Output reuse: vecdot | 8 × 3, float64 | 579.1 | 266.7 | 2.17× faster |
| Array method: max | 1,024 elements | 461.0 | 211.7 | 2.18× faster |
| Output reuse: divmod | 8 × 3, float64 | 808.4 | 370.9 | 2.18× faster |
| log10 | 3 elements | 234.4 | 107.5 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.8 | 207.4 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 322.9 | 147.9 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| log2 | 3 elements | 238.1 | 109.0 | 2.18× faster |
| Output reuse: remainder | 8 × 3, float64 | 518.8 | 237.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,333.0 | 2.19× faster |
| Array method: min | 1,024 elements | 461.5 | 210.7 | 2.19× faster |
| log | 3 elements | 233.5 | 106.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,292.0 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,064.6 | 937.5 | 2.20× faster |
| Arguments: bincount weights | 8 elements | 339.6 | 154.2 | 2.20× faster |
| where(condition): 2d | 8 × 2 | 431.3 | 195.8 | 2.20× faster |
| expm1 | 3 elements | 239.0 | 108.5 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.4 | 207.8 | 2.21× faster |
| sinh | 3 elements | 239.4 | 108.5 | 2.21× faster |
| log1p | 1,024 elements | 4,581.9 | 2,076.0 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 998.0 | 452.1 | 2.21× faster |
| integer operator.add | 1,024 elements, int64 | 464.8 | 210.0 | 2.21× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 3,000.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 112.5 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 375.0 | 2.22× faster |
| exp | 3 elements | 236.0 | 106.0 | 2.23× faster |
| arctan | 3 elements | 240.8 | 107.9 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.3 | 90.2 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.2 | 127.7 | 2.23× faster |
| tan | 1,024 elements | 3,559.9 | 1,592.3 | 2.24× faster |
| integer subtract | 3 elements, int64 | 249.8 | 111.7 | 2.24× faster |
| integer floor divide | 1,024 elements, int64 | 1,576.5 | 704.8 | 2.24× faster |
| random.rand | 1,024 elements | 3,777.9 | 1,683.8 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| copysign | 3 elements | 258.1 | 114.6 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| empty like | 1,024 elements | 204.2 | 90.4 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 254.2 | 112.5 | 2.26× faster |
| degrees | 3 elements | 228.9 | 101.3 | 2.26× faster |
| logical and | 1,024 elements | 1,035.4 | 456.7 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 459.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,041.9 | 458.6 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 916.5 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 900.0 | 395.9 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,762.5 | 5,612.5 | 2.27× faster |
| integer multiply | 3 elements, int64 | 256.1 | 112.6 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 375.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 416.2 | 182.6 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 292.0 | 2.28× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| shape | 1,024 elements | 135.0 | 59.0 | 2.29× faster |
| floor | 1,024 elements | 424.2 | 185.0 | 2.29× faster |
| fmin.different | 1,024 elements | 481.7 | 210.0 | 2.29× faster |
| operator.floordiv | 1,024 elements | 1,582.6 | 689.5 | 2.30× faster |
| vstack | 1,024 elements | 1,441.3 | 627.9 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 258.3 | 112.5 | 2.30× faster |
| operator.divmod | 3 elements | 604.4 | 262.5 | 2.30× faster |
| atleast 1d | 1,024 elements | 159.0 | 69.0 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,196.1 | 952.2 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| shape | 3 elements | 135.4 | 58.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,875.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| integer divmod | 1,024 elements, int64 | 2,191.4 | 941.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,041.0 | 3,875.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 12,841.6 | 5,489.5 | 2.34× faster |
| atleast 1d | 3 elements | 161.0 | 68.8 | 2.34× faster |
| integer divmod | 3 elements, int64 | 589.9 | 251.9 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,708.0 | 2.35× faster |
| integer pow | 3 elements, int64 | 252.6 | 107.5 | 2.35× faster |
| integer power | 3 elements, int64 | 252.5 | 107.4 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,771.0 | 3,729.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,989.6 | 5,502.1 | 2.36× faster |
| arctan2 | 3 elements | 264.8 | 111.9 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 334.0 | 2.37× faster |
| isfinite | 1,024 elements | 366.5 | 154.4 | 2.37× faster |
| minimum | 3 elements | 256.9 | 108.2 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,812.6 | 5,395.9 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| Output reuse: sqrt | 8 × 3, float64 | 248.0 | 104.2 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,750.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,729.5 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,610.8 | 9,057.1 | 2.39× faster |
| signbit | 1,024 elements | 349.8 | 146.3 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,687.5 | 1,958.0 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.3 | 525.0 | 2.40× faster |
| right shift | 3 elements | 247.6 | 103.3 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: std | 512 × 3, float64 | 13,485.4 | 5,620.8 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 312.5 | 2.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,360.5 | 5,562.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 268.4 | 111.3 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 708.0 | 2.41× faster |
| maximum | 3 elements | 256.5 | 106.2 | 2.42× faster |
| Output reuse: isinf | 8 × 3, float64 | 252.1 | 104.1 | 2.42× faster |
| copysign | 1,024 elements | 700.2 | 289.0 | 2.42× faster |
| normalize | 1,024 elements | 1,466.4 | 604.4 | 2.43× faster |
| arccos | 3 elements | 233.5 | 96.2 | 2.43× faster |
| sign | 3 elements | 235.2 | 96.9 | 2.43× faster |
| reshape | 3 elements | 420.2 | 173.1 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,043.7 | 429.1 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 334.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,917.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.4 | 916.6 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Output reuse: positive | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 708.0 | 2.44× faster |
| integer minimum | 3 elements, int64 | 253.4 | 103.7 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,354.2 | 554.1 | 2.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 308.4 | 2.45× faster |
| integer maximum | 3 elements, int64 | 254.1 | 103.8 | 2.45× faster |
| copy | 3 elements | 280.6 | 114.6 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 229.5 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 562.5 | 229.2 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,456.2 | 5,479.2 | 2.46× faster |
| transpose | 16 × 64 | 237.5 | 96.7 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,385.5 | 5,450.0 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 225.0 | 91.6 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 245.8 | 100.0 | 2.46× faster |
| transpose | 1 × 3 | 237.3 | 96.5 | 2.46× faster |
| left shift | 3 elements | 252.6 | 102.3 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,179.2 | 3,714.6 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 265.2 | 107.1 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: signbit | 8 × 3, float64 | 247.9 | 100.0 | 2.48× faster |
| Output reuse: invert | 8 × 3, int64 | 248.0 | 100.0 | 2.48× faster |
| cos | 3 elements | 235.0 | 94.7 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,895.5 | 2,375.0 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.2 | 102.1 | 2.49× faster |
| Output reuse: negative | 8 × 3, float64 | 254.1 | 102.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 271.8 | 109.0 | 2.49× faster |
| bincount | 3 elements | 230.2 | 92.3 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 334.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 264.1 | 105.7 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 833.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 833.0 | 2.50× faster |
| column stack | 1,024 elements | 1,839.2 | 735.4 | 2.50× faster |
| unravel index | 3 elements | 458.1 | 183.1 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,397.9 | 558.4 | 2.50× faster |
| tan | 3 elements | 235.2 | 93.9 | 2.50× faster |
| square | 3 elements | 230.8 | 92.1 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 5,270.5 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 166.0 | 2.51× faster |
| unique: return counts | 512 elements | 7,479.2 | 2,977.0 | 2.51× faster |
| hypot | 3 elements | 254.3 | 101.2 | 2.51× faster |
| signbit | 3 elements | 226.7 | 90.2 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 4,166.5 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,202.1 | 872.9 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 875.0 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 637.5 | 252.1 | 2.53× faster |
| logical and | 3 elements | 256.0 | 101.2 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 260.8 | 103.0 | 2.53× faster |
| rint | 3 elements | 226.5 | 89.4 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 269.3 | 106.2 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 257.7 | 101.5 | 2.54× faster |
| sin | 3 elements | 234.7 | 92.4 | 2.54× faster |
| isnan | 3 elements | 234.2 | 92.1 | 2.54× faster |
| integer abs | 3 elements, int64 | 226.9 | 89.2 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 4,125.0 | 2.55× faster |
| squared distance | 1,024 elements | 977.8 | 383.8 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| round.decimals | 1,024 elements | 1,962.5 | 770.0 | 2.55× faster |
| count nonzero | 3 elements | 164.2 | 64.4 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,041.0 | 3,542.0 | 2.55× faster |
| around.decimals | 1,024 elements | 1,960.8 | 767.5 | 2.55× faster |
| nonzero | 3 elements | 327.9 | 128.3 | 2.56× faster |
| isinf | 3 elements | 233.5 | 91.3 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 3,958.5 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,729.5 | 4,583.0 | 2.56× faster |
| isfinite | 3 elements | 234.2 | 91.5 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 812.5 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 641.7 | 250.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| result type | 3 elements | 132.2 | 51.4 | 2.57× faster |
| integer negative | 3 elements, int64 | 228.9 | 88.9 | 2.57× faster |
| integer absolute | 3 elements, int64 | 229.7 | 89.2 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 268.7 | 104.2 | 2.58× faster |
| integer remainder | 3 elements, int64 | 253.1 | 98.0 | 2.58× faster |
| integer mod | 3 elements, int64 | 252.9 | 97.9 | 2.58× faster |
| bitwise or | 3 elements | 256.6 | 99.3 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 3,917.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,479.0 | 4,438.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 679.1 | 262.5 | 2.59× faster |
| sign | 1,024 elements | 977.9 | 377.8 | 2.59× faster |
| atleast 2d | 1,024 elements | 304.2 | 117.3 | 2.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 637.5 | 245.8 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 420.9 | 2.59× faster |
| bitwise invert | 3 elements | 231.1 | 88.9 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 5,166.5 | 2.60× faster |
| bitwise not | 3 elements | 231.1 | 88.8 | 2.60× faster |
| bitwise xor | 3 elements | 254.8 | 97.9 | 2.60× faster |
| operator.right shift | 3 elements | 263.2 | 101.1 | 2.60× faster |
| isscalar | 3 elements | 470.8 | 180.8 | 2.60× faster |
| isscalar | 1,024 elements | 471.0 | 180.6 | 2.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 245.9 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,479.0 | 4,395.5 | 2.61× faster |
| atleast 2d | 3 elements | 305.6 | 116.9 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 4,375.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| invert | 3 elements | 230.5 | 87.9 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,083.0 | 792.0 | 2.63× faster |
| bitwise and | 3 elements | 257.5 | 97.9 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 4,479.0 | 2.63× faster |
| linalg.norm | 1,024 elements | 816.9 | 310.2 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 917.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 3,458.5 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,459.0 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,127.1 | 1,937.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.5 | 3,292.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,729.5 | 3,291.5 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,437.5 | 4,312.5 | 2.65× faster |
| unravel index | 1,024 elements | 1,843.7 | 693.5 | 2.66× faster |
| result type | 1,024 elements | 134.5 | 50.5 | 2.66× faster |
| arcsin | 1,024 elements | 4,508.3 | 1,692.3 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,333.0 | 875.0 | 2.67× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| searchsorted | 1,024 elements | 7,972.1 | 2,985.0 | 2.67× faster |
| fmin | 3 elements | 267.1 | 99.8 | 2.68× faster |
| integer not equal | 3 elements, int64 | 253.0 | 94.2 | 2.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 241.7 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 5,062.5 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 150.0 | 2.69× faster |
| fmax | 3 elements | 261.7 | 97.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 834.0 | 2.70× faster |
| operator.left shift | 3 elements | 263.6 | 97.7 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 833.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,687.5 | 5,062.5 | 2.70× faster |
| integer greater | 3 elements, int64 | 254.4 | 94.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,783.3 | 658.9 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,781.8 | 658.1 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer less equal | 3 elements, int64 | 255.8 | 94.3 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,812.5 | 4,354.5 | 2.71× faster |
| abs | 3 elements | 235.2 | 86.7 | 2.71× faster |
| integer positive | 3 elements, int64 | 227.9 | 84.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| diag | 32 elements | 897.9 | 329.8 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 750.0 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 229.5 | 2.72× faster |
| integer equal | 3 elements, int64 | 253.1 | 92.9 | 2.72× faster |
| Array method: sum | 1,024 elements | 569.4 | 208.9 | 2.73× faster |
| absolute | 3 elements | 234.2 | 85.7 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 792.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,333.0 | 4,875.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,875.0 | 2.73× faster |
| flip | 3 elements | 266.7 | 97.3 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,805.0 | 658.5 | 2.74× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 145.8 | 2.74× faster |
| integer greater equal | 3 elements, int64 | 254.6 | 92.8 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 950.0 | 345.9 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,804.8 | 656.3 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| sqrt | 3 elements | 228.0 | 82.9 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,811.2 | 658.4 | 2.75× faster |
| not equal | 3 elements | 259.2 | 94.2 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 952.1 | 345.9 | 2.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 402.0 | 145.9 | 2.76× faster |
| operator.floordiv | 3 elements | 263.2 | 95.5 | 2.76× faster |
| column stack | 3 elements | 1,049.6 | 380.6 | 2.76× faster |
| integer operator.power | 1,024 elements, int64 | 1,792.7 | 650.0 | 2.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,454.2 | 527.1 | 2.76× faster |
| power | 3 elements | 267.5 | 96.9 | 2.76× faster |
| pow | 3 elements | 267.3 | 96.8 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 623.0 | 2.76× faster |
| positive | 3 elements | 233.4 | 84.5 | 2.76× faster |
| equal | 3 elements | 260.8 | 94.3 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,459.0 | 1,250.0 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 238.7 | 86.2 | 2.77× faster |
| flip | 1,024 elements | 269.0 | 97.1 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 854.2 | 308.3 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.3 | 625.0 | 2.77× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 2,433.3 | 2.77× faster |
| Array method: astype | 1,024 elements | 637.4 | 229.7 | 2.77× faster |
| integer less | 3 elements, int64 | 257.9 | 92.9 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 750.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| less | 3 elements | 258.3 | 92.8 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 236.9 | 85.1 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.5 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 1,958.0 | 2.79× faster |
| greater equal | 3 elements | 259.1 | 92.8 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| less equal | 3 elements | 258.7 | 92.6 | 2.79× faster |
| negative | 3 elements | 233.8 | 83.6 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 833.0 | 2.80× faster |
| diagonal | 1 × 3 | 391.7 | 139.6 | 2.81× faster |
| diagonal | 32 × 32 | 392.9 | 140.0 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 264.8 | 94.3 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.0 | 95.3 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,229.5 | 2.81× faster |
| vstack | 3 elements | 1,137.3 | 403.8 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| integer operator.remainder | 3 elements, int64 | 263.7 | 93.6 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 916.5 | 2.82× faster |
| arange | 3 elements | 253.3 | 89.7 | 2.82× faster |
| around.decimals | 3 elements | 1,424.4 | 504.2 | 2.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,072.9 | 733.4 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 266.6 | 94.3 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,516.7 | 533.3 | 2.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,377.0 | 483.3 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 833.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 833.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| stack | 1,024 elements | 1,544.0 | 540.7 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.5 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.4 | 93.8 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,208.0 | 2.86× faster |
| Output reuse: divide | 8 × 3, float64 | 393.7 | 137.5 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,208.0 | 2.86× faster |
| operator.xor | 3 elements | 266.2 | 92.9 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 145.5 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,374.5 | 4,666.0 | 2.87× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,917.0 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 266.6 | 92.8 | 2.87× faster |
| ix  | 1,024 elements | 1,289.1 | 448.2 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 271.4 | 94.3 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 271.8 | 94.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| bool | scalar 1,024 | 160.4 | 55.4 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,895.5 | 1,000.0 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 269.4 | 93.0 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,208.0 | 2.90× faster |
| floor divide | 1,024 elements | 5,194.0 | 1,792.3 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 236.5 | 81.6 | 2.90× faster |
| integer operator.absolute | 3 elements, int64 | 238.3 | 82.2 | 2.90× faster |
| bool | scalar 3 | 160.2 | 55.2 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,225.0 | 420.8 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,416.5 | 4,604.5 | 2.91× faster |
| matmul | 1,024 elements | 655.7 | 224.9 | 2.92× faster |
| round.decimals | 3 elements | 1,431.2 | 490.6 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,954.2 | 2,723.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 812.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 812.5 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,708.0 | 4,687.5 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 658.3 | 225.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,667.0 | 4,666.5 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 354.2 | 2.93× faster |
| logical not | 3 elements | 233.3 | 79.6 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,773.0 | 604.2 | 2.93× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| ceil | 3 elements | 234.0 | 79.6 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 708.0 | 2.94× faster |
| floor | 3 elements | 230.1 | 78.2 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.9 | 82.1 | 2.95× faster |
| squeeze | 1 × 3 | 194.0 | 65.8 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,250.0 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 242.2 | 82.1 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,041.0 | 4,417.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,100.0 | 1,723.8 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 4,416.0 | 2.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.9 | 133.4 | 2.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,604.5 | 875.0 | 2.98× faster |
| integer operator.positive | 3 elements, int64 | 239.2 | 80.3 | 2.98× faster |
| dot | 1,024 elements | 505.4 | 169.4 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,312.5 | 4,459.0 | 2.99× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 933.3 | 312.5 | 2.99× faster |
| fliplr | 3 elements | 228.5 | 76.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| ix  | 3 elements | 1,277.3 | 426.6 | 2.99× faster |
| fliplr | 1,024 elements | 229.2 | 76.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 584.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 908.3 | 302.1 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,437.5 | 4,458.0 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 729.2 | 241.7 | 3.02× faster |
| array | 1,024 elements | 19,704.6 | 6,529.4 | 3.02× faster |
| Array method: max | 3 elements | 367.7 | 121.8 | 3.02× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 970.8 | 320.8 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,608.3 | 531.3 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,166.0 | 3.03× faster |
| Array method: min | 3 elements | 361.8 | 119.5 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,500.0 | 3.03× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 133.4 | 3.03× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 537.5 | 3.03× faster |
| linalg.det | 32 × 32 | 4,735.8 | 1,562.2 | 3.03× faster |
| diff | 1,024 elements | 1,335.8 | 440.6 | 3.03× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 133.3 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,292.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,620.9 | 533.3 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 958.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 958.0 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 792.0 | 3.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 941.7 | 308.3 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 246.2 | 80.6 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 3D vector unary plus | pre-existing rows | 247.3 | 80.9 | 3.06× faster |
| determinant | 32 × 32 | 4,776.3 | 1,562.2 | 3.06× faster |
| array equiv | 3 elements | 896.5 | 292.9 | 3.06× faster |
| add | 3 elements | 256.9 | 83.8 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 933.4 | 304.1 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 783.3 | 254.2 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 270.5 | 3.08× faster |
| diag | 3 elements | 653.1 | 211.5 | 3.09× faster |
| eye | 32 × 32 | 956.9 | 309.4 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,731.3 | 1,525.0 | 3.10× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 354.2 | 3.11× faster |
| broadcast arrays | 1,024 elements | 737.3 | 237.3 | 3.11× faster |
| broadcast arrays | 3 elements | 751.7 | 241.9 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 691.7 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.7 | 712.5 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.5 | 3.11× faster |
| distance | 1,024 elements | 1,287.7 | 413.1 | 3.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,208.0 | 3.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,045.9 | 1,937.5 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 312.3 | 100.0 | 3.12× faster |
| Array method: prod | 3 elements | 424.2 | 135.8 | 3.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.0 | 3,666.5 | 3.13× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,387.5 | 1,083.4 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 3,667.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 3,667.0 | 3.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 981.3 | 312.5 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,272.9 | 2,314.6 | 3.14× faster |
| Output reuse: round | 512 × 3, float64 | 800.0 | 254.1 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| logical xor | 1,024 elements | 950.5 | 301.6 | 3.15× faster |
| fmin.different | 3 elements | 242.5 | 76.9 | 3.15× faster |
| less | 1,024 elements | 655.9 | 207.6 | 3.16× faster |
| not equal | 1,024 elements | 656.9 | 207.9 | 3.16× faster |
| greater equal | 1,024 elements | 656.2 | 207.6 | 3.16× faster |
| hypot | 1,024 elements | 2,276.0 | 719.8 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| equal | 1,024 elements | 665.8 | 210.3 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| random.rand | 3 elements | 347.7 | 109.8 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Output reuse: positive | 512 × 3, float64 | 779.2 | 245.9 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 3,708.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,185.5 | 373.0 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,854.5 | 3,729.5 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.5 | 3.18× faster |
| frombuffer.offset | 3 elements | 318.1 | 100.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 507.7 | 159.6 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 209.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,187.5 | 1,000.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,417.0 | 4,208.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,833.0 | 3,708.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,233.4 | 1,012.5 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.5 | 4,208.5 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.5 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| inner | 1,024 elements | 606.7 | 189.2 | 3.21× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| subtract | 3 elements | 250.5 | 78.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,104.5 | 2,834.0 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,791.5 | 3,666.5 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 3,521.0 | 3.22× faster |
| greater | 1,024 elements | 656.4 | 203.8 | 3.22× faster |
| less equal | 1,024 elements | 668.8 | 207.6 | 3.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 750.0 | 3.22× faster |
| moveaxis | 16 × 64 | 1,557.5 | 482.9 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| positive | 1,024 elements | 631.8 | 195.7 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 675.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.0 | 2,834.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| moveaxis | 1 × 3 | 1,564.2 | 482.7 | 3.24× faster |
| hstack | 1,024 elements | 1,138.4 | 351.2 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,104.0 | 4,041.0 | 3.24× faster |
| flatnonzero | 3 elements | 568.8 | 175.4 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,606.2 | 802.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,060.4 | 1,554.1 | 3.26× faster |
| multiply | 3 elements | 253.7 | 77.8 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 625.0 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 854.5 | 3.27× faster |
| 3D vector negation | pre-existing rows | 248.0 | 75.9 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 229.5 | 3.27× faster |
| squared length | 1,024 elements | 525.6 | 160.3 | 3.28× faster |
| 2D vector negation | pre-existing rows | 247.9 | 75.6 | 3.28× faster |
| cumprod | 1,024 elements | 4,395.4 | 1,339.7 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 584.0 | 3.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 209.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,187.5 | 4,000.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.5 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,063.0 | 1,833.5 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,708.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,792.0 | 541.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,132.9 | 4,264.9 | 3.31× faster |
| all | 1,024 elements | 1,420.4 | 427.9 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,162.5 | 350.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| array equiv | 1,024 elements | 1,340.2 | 402.1 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 750.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 250.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,833.5 | 3.34× faster |
| count nonzero | 1,024 elements | 505.4 | 151.2 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 959.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.0 | 959.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 833.0 | 3.35× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.8 | 379.1 | 3.35× faster |
| eye | 2 × 2 | 656.0 | 195.4 | 3.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 229.5 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 333.4 | 3.37× faster |
| int64 | scalar 1,024 | 184.6 | 54.6 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.5 | 542.0 | 3.38× faster |
| vecdot | 1,024 elements | 612.7 | 180.8 | 3.39× faster |
| Output reuse: stack | 8 × 3, float64 | 1,479.2 | 435.5 | 3.40× faster |
| rollaxis | 16 × 64 | 387.3 | 113.7 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| trace | 32 × 32 | 677.5 | 198.7 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.0 | 1,667.0 | 3.41× faster |
| Array method: any | 3 elements | 709.6 | 207.9 | 3.41× faster |
| int64 | scalar 3 | 184.6 | 54.0 | 3.42× faster |
| 3D vector addition | pre-existing rows | 274.3 | 80.1 | 3.42× faster |
| rollaxis | 1 × 3 | 388.7 | 113.5 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 583.0 | 3.43× faster |
| array equal | 3 elements | 763.7 | 222.5 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 625.0 | 3.43× faster |
| intp | scalar 3 | 185.4 | 54.0 | 3.43× faster |
| diff | 3 elements | 1,125.2 | 327.7 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,770.5 | 3.44× faster |
| intp | scalar 1,024 | 185.6 | 54.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 650.0 | 3.44× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 358.4 | 104.1 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 750.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,716.6 | 1,366.7 | 3.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,587.5 | 2,487.5 | 3.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,021.0 | 875.0 | 3.45× faster |
| full | 1,024 elements | 632.3 | 183.1 | 3.45× faster |
| logical or | 1,024 elements | 1,035.0 | 299.4 | 3.46× faster |
| operator.matmul | 1,024 elements | 666.2 | 192.7 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| greater | 3 elements | 319.7 | 92.2 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 2,854.5 | 3.47× faster |
| 2D vector addition | pre-existing rows | 273.7 | 78.7 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,000.0 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,730.4 | 496.9 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.0 | 1,770.5 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,395.5 | 1,833.5 | 3.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 975.0 | 279.2 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.0 | 1,625.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,375.0 | 1,250.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: take clip | 8 × 3, float64 | 716.6 | 204.1 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 421.2 | 119.9 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.5 | 1,833.0 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 866.6 | 245.9 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,645.5 | 750.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 834.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 834.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 606.3 | 170.8 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,771.0 | 1,625.0 | 3.55× faster |
| where | 1,024 elements | 1,022.2 | 287.8 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 608.3 | 170.8 | 3.56× faster |
| 3D vector subtraction | pre-existing rows | 271.1 | 76.1 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.0 | 1,500.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,084.0 | 583.5 | 3.57× faster |
| full like | 1,024 elements | 731.7 | 204.8 | 3.57× faster |
| divmod | 3 elements | 610.7 | 170.5 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,479.5 | 1,250.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,792.0 | 500.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.5 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,395.5 | 1,500.0 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 929.2 | 258.3 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 625.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 625.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D vector subtraction | pre-existing rows | 269.5 | 74.8 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.0 | 1,584.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,104.5 | 584.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,333.0 | 1,479.5 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.5 | 76.3 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,500.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,637.5 | 1,283.4 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,584.0 | 3.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 437.5 | 120.9 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,872.9 | 6,595.9 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,016.6 | 1,937.5 | 3.62× faster |
| meshgrid | two 32-element vectors | 6,301.7 | 1,737.9 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,016.7 | 1,933.3 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 792.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,437.5 | 1,770.5 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,042.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,920.9 | 6,566.7 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,771.0 | 1,584.0 | 3.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 834.0 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 708.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,667.0 | 2,375.0 | 3.65× faster |
| array equal | 1,024 elements | 1,215.6 | 332.9 | 3.65× faster |
| isneginf | 1,024 elements | 1,112.1 | 304.0 | 3.66× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.5 | 74.7 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,750.0 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,000.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.8 | 495.9 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,504.2 | 1,770.8 | 3.67× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 833.5 | 3.67× faster |
| trace | 1 × 3 | 671.5 | 182.5 | 3.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,146.0 | 583.0 | 3.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,689.6 | 458.4 | 3.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 783.3 | 212.5 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.8 | 418.8 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.0 | 833.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,791.0 | 2,375.0 | 3.70× faster |
| repeat | 1,024 elements | 1,245.6 | 336.5 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,583.5 | 2,854.5 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 584.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 806.2 | 216.7 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,364.6 | 6,543.8 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,417.0 | 916.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,542.0 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 404.1 | 108.3 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 404.2 | 108.3 | 3.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 404.2 | 108.3 | 3.73× faster |
| Output reuse: greater | 8 × 3, float64 | 404.2 | 108.3 | 3.73× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.2 | 108.3 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,454.2 | 6,552.1 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 254.2 | 3.74× faster |
| identity | 32 × 32 | 1,201.9 | 321.5 | 3.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 733.4 | 195.8 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,345.9 | 1,422.9 | 3.76× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.0 | 1,420.9 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,625.0 | 3.77× faster |
| Output reuse: equal | 8 × 3, float64 | 408.3 | 108.3 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.5 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,458.5 | 916.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 584.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,146.0 | 1,625.0 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 792.0 | 3.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 209.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 709.0 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,045.8 | 6,600.0 | 3.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,243.8 | 6,589.6 | 3.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 875.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,083.5 | 1,584.0 | 3.84× faster |
| stack | 3 elements | 1,214.4 | 315.9 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,771.0 | 1,500.0 | 3.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.3 | 130.9 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.2 | 133.8 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,770.8 | 975.0 | 3.87× faster |
| ones | 1,024 elements | 692.9 | 178.9 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,402.1 | 6,556.3 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,145.5 | 1,583.0 | 3.88× faster |
| take | 3 elements | 582.5 | 150.0 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 708.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.1 | 134.4 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 792.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,417.0 | 875.0 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 945.9 | 241.6 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,500.0 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,581.3 | 6,531.2 | 3.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 875.0 | 3.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 875.0 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.9 | 133.6 | 3.93× faster |
| expand dims | 3 elements | 913.8 | 232.3 | 3.93× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 754.1 | 191.7 | 3.93× faster |
| expand dims | 1,024 elements | 918.3 | 233.1 | 3.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 404.1 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,016.7 | 1,516.7 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.0 | 135.8 | 3.98× faster |
| broadcast shapes | 1,024 elements | 729.4 | 183.1 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 167.0 | 3.99× faster |
| integer divide | 3 elements, int64 | 522.2 | 130.8 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 542.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 625.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| integer true divide | 3 elements, int64 | 524.0 | 130.9 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| ravel multi index | 3 elements | 586.7 | 146.3 | 4.01× faster |
| broadcast shapes | 3 elements | 736.7 | 183.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.9 | 131.5 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.5 | 1,334.0 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,396.0 | 1,333.0 | 4.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.0 | 112.4 | 4.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,959.0 | 729.5 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.5 | 134.4 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 854.5 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.4 | 134.0 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.3 | 127.1 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.3 | 128.1 | 4.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,668.8 | 408.3 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.9 | 128.2 | 4.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,562.5 | 625.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.7 | 124.7 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 779.1 | 189.6 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 750.0 | 4.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 462.5 | 112.5 | 4.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 462.5 | 112.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.0 | 542.0 | 4.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,520.5 | 4.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.6 | 404.2 | 4.12× faster |
| Array method: sum | 3 elements | 363.9 | 88.3 | 4.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 500.0 | 4.12× faster |
| fromiter | 1,024 elements | 11,812.3 | 2,861.3 | 4.13× faster |
| round | 1,024 elements | 766.2 | 185.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 2,520.5 | 4.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| around | 1,024 elements | 787.3 | 189.8 | 4.15× faster |
| argmax | 1,024 elements | 1,271.9 | 306.5 | 4.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,083.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 2,020.5 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,626.7 | 4,696.7 | 4.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,354.5 | 562.5 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,382.7 | 1,045.2 | 4.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 750.0 | 4.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.8 | 487.5 | 4.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,125.0 | 1,459.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.7 | 129.0 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 945.8 | 225.0 | 4.20× faster |
| Output reuse: less | 512 × 3, float64 | 945.9 | 225.0 | 4.20× faster |
| Output reuse: greater | 512 × 3, float64 | 945.9 | 225.0 | 4.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 875.0 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.4 | 500.0 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.8 | 129.9 | 4.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 834.0 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 225.0 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 225.0 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 791.7 | 187.5 | 4.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,584.0 | 1,084.0 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.9 | 129.3 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.6 | 126.6 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,346.7 | 318.3 | 4.23× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,316.7 | 783.3 | 4.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 334.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 333.0 | 4.26× faster |
| identity | 2 × 2 | 890.4 | 209.0 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,118.8 | 262.5 | 4.26× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 462.5 | 108.4 | 4.27× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 462.5 | 108.4 | 4.27× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 462.5 | 108.4 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 166.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 584.0 | 4.28× faster |
| interp.unordered | 3 elements | 496.7 | 116.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 583.0 | 4.29× faster |
| ptp | 1,024 elements | 1,485.4 | 345.8 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,849.2 | 4,618.5 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,687.5 | 625.0 | 4.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 542.0 | 4.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 325.0 | 4.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 541.5 | 4.31× faster |
| Arguments: searchsorted right | 8 elements | 629.1 | 145.9 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 791.5 | 4.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,204.2 | 741.7 | 4.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,687.5 | 1,083.5 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 125.0 | 4.33× faster |
| integer operator.true divide | 3 elements, int64 | 536.7 | 123.9 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 625.0 | 4.33× faster |
| array split | 1,024 elements | 3,503.3 | 808.3 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,041.6 | 470.8 | 4.34× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.8 | 258.4 | 4.34× faster |
| interp | 3 elements | 496.0 | 114.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.5 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,187.5 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 917.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 167.0 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 729.5 | 167.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,100.0 | 935.5 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,252.1 | 741.7 | 4.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 792.0 | 4.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,687.5 | 1,062.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 500.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 292.0 | 4.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 791.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 791.0 | 4.45× faster |
| split | 1,024 elements | 3,781.7 | 848.3 | 4.46× faster |
| meshgrid | two 3-element vectors | 5,756.9 | 1,281.5 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 667.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 792.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,885.5 | 1,079.1 | 4.53× faster |
| array split | 3 elements | 3,026.5 | 667.9 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 604.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 500.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| 2D vector addition | existing row, tuple as right operand | 451.8 | 98.4 | 4.59× faster |
| prod | 1,024 elements | 2,113.3 | 460.2 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 208.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,112.5 | 458.4 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.5 | 97.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 875.0 | 4.62× faster |
| indices | 32 × 32 | 2,014.8 | 435.4 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| broadcast to | 3 elements | 1,384.2 | 298.8 | 4.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 750.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 583.0 | 4.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| broadcast to | 1,024 elements | 1,389.4 | 298.8 | 4.65× faster |
| matmul | 3 elements | 504.3 | 108.3 | 4.66× faster |
| split | 3 elements | 3,371.2 | 723.1 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 875.0 | 187.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,695.9 | 1,433.3 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 584.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 453.9 | 97.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 417.0 | 4.70× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.0 | 101.1 | 4.70× faster |
| full | 3 elements | 472.7 | 100.6 | 4.70× faster |
| full like | 3 elements | 574.8 | 122.3 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,193.7 | 466.7 | 4.70× faster |
| bincount | 1,024 elements | 1,520.8 | 323.5 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,187.5 | 2,167.0 | 4.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 770.5 | 4.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.0 | 916.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 584.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.6 | 94.6 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| vecdot | 3 elements | 458.1 | 97.1 | 4.72× faster |
| ones like | 1,024 elements | 858.1 | 181.7 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.0 | 917.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 312.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.5 | 92.6 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,527.0 | 533.4 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 445.9 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.5 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 3D vector addition | existing row, tuple as right operand | 474.0 | 99.9 | 4.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,167.0 | 667.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.6 | 94.6 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,527.1 | 320.8 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,331.2 | 279.1 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 541.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,584.0 | 958.0 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.0 | 97.8 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,395.5 | 291.5 | 4.79× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.0 | 1,000.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 520.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,802.1 | 6,822.9 | 4.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 584.0 | 4.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 916.5 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.1 | 91.3 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.5 | 458.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,209.0 | 458.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.5 | 93.6 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,779.2 | 987.5 | 4.84× faster |
| where | 3 elements | 510.3 | 105.3 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 808.3 | 166.7 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.6 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 292.0 | 4.85× faster |
| zeros like | 1,024 elements | 785.2 | 161.7 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 709.0 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 708.0 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 541.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.6 | 94.8 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.3 | 96.9 | 4.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 917.0 | 4.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 750.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,833.4 | 575.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 604.5 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 541.0 | 4.93× faster |
| sum | 1,024 elements | 1,039.1 | 210.7 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 625.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,521.0 | 916.0 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,820.8 | 570.8 | 4.94× faster |
| integer operator.matmul | 3 elements, int64 | 486.7 | 98.4 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 917.0 | 4.95× faster |
| 3D vector addition | existing row, tuple as left operand | 478.5 | 96.6 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.6 | 93.4 | 4.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.6 | 95.7 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| remainder | 1,024 elements | 5,083.8 | 1,016.9 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.0 | 583.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| mod | 1,024 elements | 5,096.3 | 1,016.9 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| amin | 1,024 elements | 890.5 | 176.9 | 5.03× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 587.5 | 116.7 | 5.03× faster |
| Output reuse: round | 8 × 3, float64 | 608.4 | 120.8 | 5.04× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 758.3 | 150.0 | 5.06× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,916.5 | 1,958.0 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,829.2 | 558.3 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,718.8 | 5,858.4 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 583.0 | 5.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 325.0 | 5.08× faster |
| repeat | 3 elements | 556.7 | 109.6 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,248.0 | 441.7 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.5 | 458.0 | 5.09× faster |
| clip | 1,024 elements | 1,831.8 | 359.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,562.5 | 500.0 | 5.12× faster |
| amax | 1,024 elements | 908.3 | 177.2 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 584.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,291.5 | 250.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.0 | 208.5 | 5.19× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.5 | 1,916.5 | 5.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,820.8 | 350.0 | 5.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,771.0 | 917.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,521.0 | 292.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,285.4 | 5,808.3 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 167.0 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 167.0 | 5.24× faster |
| Array method: any | 1,024 elements | 1,099.4 | 209.0 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 300.9 | 57.2 | 5.26× faster |
| Arguments: take clip | 512 × 3, float64 | 4,368.7 | 829.2 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 833.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,084.0 | 584.0 | 5.28× faster |
| Array method: all | 3 elements | 635.1 | 119.6 | 5.31× faster |
| Output reuse: stack | 512 × 3, float64 | 6,018.7 | 1,133.3 | 5.31× faster |
| integer divide | 1,024 elements, int64 | 1,582.5 | 297.9 | 5.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,483.3 | 279.2 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.0 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,587.9 | 486.0 | 5.32× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,792.0 | 5.35× faster |
| integer true divide | 1,024 elements, int64 | 1,593.9 | 298.0 | 5.35× faster |
| nonzero | 1,024 elements | 2,349.0 | 438.5 | 5.36× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,452.1 | 270.8 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,414.6 | 450.0 | 5.37× faster |
| linspace: dtype=float64 | 512 samples | 2,979.1 | 554.2 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 745.8 | 137.5 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 437.5 | 5.43× faster |
| zeros like: dtype=int | 8 elements | 702.1 | 129.2 | 5.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 520.5 | 5.44× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,565.8 | 286.8 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,479.2 | 270.8 | 5.46× faster |
| zeros like: dtype=float | 8 elements | 706.2 | 129.2 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 706.3 | 129.1 | 5.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 167.0 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 167.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 541.0 | 5.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 166.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 542.0 | 5.54× faster |
| interp.unordered | 1,024 elements | 52,013.1 | 9,384.8 | 5.54× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,937.5 | 708.0 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,555.6 | 636.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| degrees | 1,024 elements | 1,271.2 | 226.6 | 5.61× faster |
| random.randint | 1,024 elements | 8,452.9 | 1,504.6 | 5.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 541.0 | 5.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 229.5 | 5.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,656.2 | 645.8 | 5.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,318.7 | 762.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,770.8 | 487.5 | 5.68× faster |
| radians | 1,024 elements | 1,270.2 | 221.7 | 5.73× faster |
| tile | 1,024 elements | 1,834.6 | 320.0 | 5.73× faster |
| deg2rad | 1,024 elements | 1,270.9 | 221.5 | 5.74× faster |
| rad2deg | 1,024 elements | 1,271.3 | 221.5 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,502.1 | 1,129.2 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,834.0 | 5.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,812.5 | 833.0 | 5.78× faster |
| argmin | 3 elements | 610.8 | 105.6 | 5.78× faster |
| Array method: mean | 3 elements | 1,161.2 | 200.6 | 5.79× faster |
| argmax | 3 elements | 600.6 | 103.7 | 5.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,908.3 | 1,191.7 | 5.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,875.0 | 667.0 | 5.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| argwhere | 1,024 elements | 3,680.6 | 625.8 | 5.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,152.0 | 195.8 | 5.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,834.0 | 479.5 | 5.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,339.6 | 395.8 | 5.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,156.3 | 362.5 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 437.5 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| unique: return index | 512 elements | 13,562.5 | 2,260.4 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,175.0 | 195.8 | 6.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 583.0 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 333.0 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,204.2 | 366.7 | 6.01× faster |
| fabs | 1,024 elements | 1,261.2 | 209.4 | 6.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,512.5 | 416.7 | 6.03× faster |
| searchsorted | 3 elements | 556.9 | 92.1 | 6.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 291.7 | 6.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 583.0 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 939.6 | 154.2 | 6.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,271.0 | 208.5 | 6.10× faster |
| around | 3 elements | 605.4 | 99.2 | 6.10× faster |
| inner | 3 elements | 460.6 | 75.4 | 6.11× faster |
| operator.matmul | 3 elements | 509.2 | 82.9 | 6.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 287.5 | 6.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 417.0 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,077.0 | 175.0 | 6.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 459.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 229.5 | 6.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.5 | 209.0 | 6.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 417.0 | 6.19× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,860.4 | 1,575.0 | 6.26× faster |
| argsort | 3 elements, non-monotonic | 710.2 | 113.1 | 6.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 209.0 | 6.28× faster |
| hstack | 3 elements | 818.9 | 130.2 | 6.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,329.2 | 529.2 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,133.3 | 179.2 | 6.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| mean | 1,024 elements | 1,542.7 | 243.3 | 6.34× faster |
| linspace: dtype=int64 | 512 samples | 3,800.0 | 595.8 | 6.38× faster |
| Output reuse: amax | 8 × 3, float64 | 1,195.9 | 187.5 | 6.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.5 | 541.0 | 6.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,084.0 | 791.0 | 6.43× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,520.9 | 1,312.5 | 6.49× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,145.5 | 792.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| diagflat | 32 elements | 2,411.3 | 369.6 | 6.52× faster |
| unique: return index | 8 elements | 2,583.3 | 395.8 | 6.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 541.0 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| dot | 3 elements | 355.8 | 54.3 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 437.5 | 6.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 904.2 | 137.5 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 363.4 | 55.2 | 6.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: take | 8 × 3, float64 | 995.8 | 150.0 | 6.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,704.1 | 1,160.4 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 362.3 | 54.5 | 6.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 708.0 | 6.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,667.0 | 250.0 | 6.67× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,487.5 | 820.8 | 6.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.5 | 6.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.0 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 291.5 | 6.72× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,214.6 | 775.0 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,084.0 | 458.0 | 6.73× faster |
| round | 3 elements | 583.9 | 86.6 | 6.74× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,095.8 | 162.5 | 6.74× faster |
| ones | 3 elements | 530.0 | 78.5 | 6.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 902.0 | 133.3 | 6.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,129.2 | 166.7 | 6.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 1,979.5 | 292.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.5 | 6.79× faster |
| Output reuse: any | 8 × 3, float64 | 1,133.3 | 166.7 | 6.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Arguments: unique options | 512 elements | 19,820.8 | 2,906.2 | 6.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 395.5 | 6.85× faster |
| Output reuse: amin | 8 × 3, float64 | 1,212.5 | 177.0 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,425.0 | 645.9 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 416.5 | 6.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| linspace: dtype=bool | 512 samples | 3,383.3 | 487.5 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 417.0 | 6.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,595.9 | 1,812.5 | 6.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 904.2 | 129.2 | 7.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 625.0 | 7.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| take | 1,024 elements | 2,848.8 | 406.9 | 7.00× faster |
| ones like | 3 elements | 689.8 | 98.5 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 3D vector squared length | pre-existing rows | 381.3 | 54.0 | 7.06× faster |
| isclose | 1,024 elements | 9,474.8 | 1,339.8 | 7.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 458.5 | 7.09× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,379.2 | 1,745.8 | 7.09× faster |
| squared length | 3 elements | 375.6 | 52.9 | 7.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,416.7 | 1,747.9 | 7.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,472.9 | 348.0 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 187.5 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,120.9 | 297.9 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 381.5 | 53.4 | 7.14× faster |
| argmin | 1,024 elements | 1,275.6 | 178.1 | 7.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,646.0 | 1,625.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 250.0 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 709.0 | 7.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,733.4 | 241.7 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 708.0 | 7.18× faster |
| linspace: dtype=float64 | 8 samples | 2,564.6 | 354.2 | 7.24× faster |
| linspace: dtype=int64 | 8 samples | 2,964.6 | 408.4 | 7.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,102.1 | 150.0 | 7.35× faster |
| outer | 3 elements | 1,053.3 | 142.7 | 7.38× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,460.4 | 333.3 | 7.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,102.1 | 6,764.6 | 7.41× faster |
| allclose | 1,024 elements | 10,609.6 | 1,426.0 | 7.44× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,835.4 | 1,575.0 | 7.51× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,900.0 | 2,645.9 | 7.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.0 | 195.9 | 7.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,475.0 | 195.8 | 7.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,459.0 | 459.0 | 7.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 458.0 | 7.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,854.2 | 377.1 | 7.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 250.0 | 7.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 250.0 | 7.58× faster |
| ptp | 3 elements | 1,294.2 | 170.6 | 7.59× faster |
| cumsum | 3 elements | 820.8 | 106.9 | 7.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,149.0 | 149.1 | 7.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,820.8 | 2,700.0 | 7.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,209.0 | 416.0 | 7.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 167.0 | 7.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 250.0 | 7.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| Arguments: interp period | 8 elements | 5,295.9 | 683.3 | 7.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,229.5 | 416.5 | 7.75× faster |
| random.uniform | 3 elements | 1,059.2 | 136.0 | 7.79× faster |
| isposinf | 1,024 elements | 1,442.5 | 184.8 | 7.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.9 | 120.9 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 787.5 | 100.0 | 7.88× faster |
| nansum | 1,024 elements, finite/NaN | 4,130.0 | 524.4 | 7.88× faster |
| outer | 1,024 elements | 8,410.8 | 1,052.3 | 7.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 667.0 | 8.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 250.0 | 8.00× faster |
| linspace: dtype=bool | 8 samples | 2,743.7 | 341.6 | 8.03× faster |
| linspace: retstep=True | 512 samples | 2,814.5 | 350.0 | 8.04× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 325.0 | 8.08× faster |
| 3D vector squared distance | pre-existing rows | 620.6 | 76.8 | 8.08× faster |
| squared distance | 3 elements | 611.5 | 75.2 | 8.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 954.2 | 116.7 | 8.18× faster |
| prod | 3 elements | 827.9 | 101.2 | 8.18× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,604.2 | 195.8 | 8.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,604.5 | 1,416.0 | 8.20× faster |
| cross | 1,024 × 3 | 14,691.2 | 1,791.3 | 8.20× faster |
| zeros like | 3 elements | 621.8 | 75.8 | 8.20× faster |
| var | 1,024 elements | 5,069.8 | 616.7 | 8.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| std | 1,024 elements | 5,358.3 | 645.6 | 8.30× faster |
| 2D vector squared distance | pre-existing rows | 619.1 | 74.3 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,104.2 | 491.7 | 8.35× faster |
| linspace: retstep=True | 8 samples | 2,387.5 | 285.4 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| any | 3 elements | 1,087.9 | 129.8 | 8.38× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,608.3 | 191.7 | 8.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 145.9 | 8.40× faster |
| cumprod | 3 elements | 784.3 | 93.4 | 8.40× faster |
| indices | 2 × 2 | 1,456.0 | 173.1 | 8.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,354.1 | 633.4 | 8.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| diagflat | 3 elements | 2,156.5 | 254.8 | 8.46× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.0 | 167.0 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,792.0 | 208.0 | 8.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 187.5 | 8.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,820.8 | 437.5 | 8.73× faster |
| linspace: endpoint=False | 8 samples | 2,220.8 | 254.2 | 8.74× faster |
| isneginf | 3 elements | 778.1 | 89.0 | 8.74× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.5 | 8.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 208.0 | 8.81× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,083.3 | 122.9 | 8.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 209.0 | 9.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.5 | 459.0 | 9.08× faster |
| distance | 3 elements | 939.0 | 103.2 | 9.10× faster |
| 3D vector distance | pre-existing rows | 956.4 | 105.1 | 9.10× faster |
| amax | 3 elements | 801.0 | 87.8 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,146.0 | 667.0 | 9.21× faster |
| interp.periodic | 3 elements | 5,225.2 | 564.6 | 9.25× faster |
| 2D vector distance | pre-existing rows | 951.1 | 102.6 | 9.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,162.5 | 125.0 | 9.30× faster |
| amin | 3 elements | 802.8 | 86.2 | 9.31× faster |
| sum | 3 elements | 825.5 | 88.3 | 9.35× faster |
| linspace | 1,024 elements | 2,897.2 | 307.9 | 9.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 645.5 | 9.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 354.2 | 9.46× faster |
| clip | 3 elements | 1,124.4 | 117.1 | 9.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,417.0 | 666.0 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,177.1 | 225.0 | 9.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 666.0 | 9.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.2 | 220.9 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.0 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,187.0 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,396.0 | 645.5 | 9.91× faster |
| roll | 1,024 elements | 3,415.2 | 343.5 | 9.94× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.5 | 167.0 | 9.98× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,643.7 | 164.6 | 9.99× faster |
| Output reuse: mean | 8 × 3, float64 | 2,022.9 | 200.0 | 10.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 625.0 | 10.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,025.0 | 100.0 | 10.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 208.0 | 10.41× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,791.7 | 170.8 | 10.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,304.2 | 695.8 | 10.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,641.6 | 154.2 | 10.65× faster |
| linalg.norm | 3 elements | 659.9 | 61.7 | 10.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 209.0 | 10.77× faster |
| mean | 3 elements | 1,358.7 | 124.6 | 10.90× faster |
| 3D vector length (norm) | pre-existing rows | 676.0 | 61.7 | 10.96× faster |
| isposinf | 3 elements | 986.3 | 90.0 | 10.96× faster |
| 2D vector length (norm) | pre-existing rows | 675.6 | 60.7 | 11.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 209.0 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 209.0 | 11.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.5 | 208.5 | 11.19× faster |
| nansum | 3 elements, finite/NaN | 2,094.6 | 183.1 | 11.44× faster |
| any | 1,024 elements | 1,472.9 | 128.7 | 11.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,000.0 | 1,291.6 | 11.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 208.0 | 11.62× faster |
| all | 3 elements | 1,015.0 | 86.7 | 11.71× faster |
| random.randint | 3 elements | 2,161.5 | 184.2 | 11.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 500.0 | 11.75× faster |
| interp | 1,024 elements | 4,850.8 | 402.7 | 12.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 250.0 | 12.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,475.0 | 120.8 | 12.21× faster |
| Output reuse: var | 8 × 3, float64 | 5,022.9 | 404.2 | 12.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,729.5 | 459.0 | 12.48× faster |
| unique: return counts | 8 elements | 4,393.7 | 350.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 459.0 | 12.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,483.3 | 195.8 | 12.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 250.0 | 12.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,209.0 | 250.0 | 12.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.5 | 250.0 | 12.92× faster |
| roll | 3 elements | 3,207.3 | 247.7 | 12.95× faster |
| determinant | 3 × 3 | 1,406.5 | 108.3 | 12.99× faster |
| linalg.det | 3 × 3 | 1,413.1 | 108.2 | 13.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,725.0 | 2,327.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,062.5 | 458.0 | 13.24× faster |
| Output reuse: std | 8 × 3, float64 | 5,306.3 | 397.9 | 13.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,589.5 | 566.7 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,146.5 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,166.0 | 459.0 | 13.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 250.0 | 13.67× faster |
| argwhere | 3 elements | 1,230.8 | 89.3 | 13.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 250.0 | 13.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,277.1 | 2,258.3 | 13.85× faster |
| normalize | 3 elements | 1,056.7 | 76.1 | 13.89× faster |
| linspace | 3 elements | 2,210.7 | 158.0 | 13.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| tile | 3 elements | 1,580.8 | 112.5 | 14.05× faster |
| Arguments: unique equal nan | 8 elements | 4,254.2 | 300.0 | 14.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 208.0 | 14.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,959.0 | 208.0 | 14.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.5 | 375.0 | 14.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,395.5 | 375.0 | 14.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,864.5 | 129.2 | 14.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,733.3 | 2,329.2 | 14.48× faster |
| 3D vector normalization | pre-existing rows | 1,111.2 | 76.4 | 14.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,510.4 | 1,875.0 | 14.67× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,598.0 | 1,875.0 | 14.72× faster |
| 2D vector normalization | pre-existing rows | 1,107.7 | 75.2 | 14.73× faster |
| Arguments: unique options | 8 elements | 7,370.8 | 493.8 | 14.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 209.0 | 14.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,714.6 | 1,850.0 | 14.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,020.5 | 333.5 | 15.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.5 | 375.0 | 15.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,825.0 | 450.0 | 15.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 375.0 | 15.22× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,164.6 | 337.5 | 15.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,481.3 | 1,845.9 | 15.43× faster |
| Arguments: var correction | 8 × 3, float64 | 5,037.5 | 325.0 | 15.50× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,552.0 | 800.0 | 15.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,752.1 | 429.2 | 15.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,289.6 | 141.7 | 16.16× faster |
| nanmin | 3 elements, finite/NaN | 1,529.4 | 93.7 | 16.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,254.1 | 1,608.4 | 16.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,345.9 | 1,608.3 | 16.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,479.5 | 333.0 | 16.45× faster |
| nanmax | 3 elements, finite/NaN | 1,511.7 | 91.3 | 16.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,283.8 | 1,640.4 | 16.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 208.0 | 16.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,583.0 | 333.0 | 16.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,677.1 | 1,585.5 | 16.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,645.8 | 1,583.4 | 16.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 292.0 | 16.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,968.7 | 291.7 | 17.03× faster |
| random.seed | seed value | 1,484.0 | 86.0 | 17.26× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,433.4 | 312.5 | 17.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,310.5 | 295.8 | 17.95× faster |
| Arguments: std correction | 8 × 3, float64 | 5,412.5 | 300.0 | 18.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,239.6 | 704.2 | 18.80× faster |
| Array protocol: contains | 3 int64 elements | 955.9 | 50.5 | 18.93× faster |
| unique | 3 elements | 3,604.5 | 181.9 | 19.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,454.1 | 2,300.0 | 22.37× faster |
| unique | 1,024 elements | 13,301.3 | 513.3 | 25.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,614.6 | 579.2 | 26.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,219.6 | 1,296.9 | 28.70× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,887.5 | 616.7 | 29.01× faster |
| unique: axis=0, return index | 8 × 2 | 12,950.0 | 441.7 | 29.32× faster |
| unique: axis=0, return counts | 512 × 2 | 125,929.2 | 3,927.1 | 32.07× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,697.9 | 5,316.7 | 32.29× faster |
| unique: axis=0, return counts | 8 × 2 | 14,612.5 | 445.9 | 32.77× faster |
| isclose | 3 elements | 7,236.9 | 214.6 | 33.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,391.7 | 3,991.7 | 35.42× faster |
| std | 3 elements | 4,633.1 | 123.1 | 37.64× faster |
| unique: axis=0, return index | 512 × 2 | 134,227.1 | 3,379.2 | 39.72× faster |
| var | 3 elements | 4,338.1 | 94.0 | 46.15× faster |
| allclose | 3 elements | 8,092.9 | 120.0 | 67.44× faster |
| 3D vector cross product | pre-existing rows | 9,494.2 | 81.0 | 117.21× faster |
| cross | 3 elements | 9,371.6 | 79.2 | 118.33× faster |
| Array protocol: repr | 3 int64 elements | 9,956.0 | 80.9 | 123.07× faster |
| coplanar | 4 points | 11,510.0 | 48.3 | 238.30× faster |
| coplanar | 1,024 points | 685,847.9 | 1,064.8 | 644.11× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 07:36 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.34× faster** · Average nvarray vs NumPy: **4.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,748.8 | 2,868.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,995.9 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,922.9 | 1.01× faster |
| asarray | 3 elements | 59.4 | 58.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,837.5 | 1.02× faster |
| asarray | 1,024 elements | 60.2 | 58.3 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 203.5 | 195.5 | 1.04× faster |
| Array method: reshape | 1,024 elements | 142.8 | 137.1 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 216.8 | 207.1 | 1.05× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,027.5 | 10,844.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,502.9 | 46,636.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,777.3 | 58,866.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,826.7 | 51,554.4 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,247.9 | 1,082.2 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,864.0 | 38,560.4 | 1.16× faster |
| Array method: transpose | 3 elements | 151.2 | 128.7 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 1,024 elements | 151.7 | 127.7 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,291.7 | 5,133.3 | 1.23× faster |
| Array method: reshape | 3 elements | 142.9 | 115.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.8 | 136.9 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,756.3 | 5,277.1 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.7 | 8,318.8 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.2 | 104.0 | 1.29× faster |
| arcsinh | 1,024 elements | 7,263.5 | 5,582.9 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 16,959.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 577.1 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,396.0 | 16,833.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,195.8 | 11,295.8 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,322.9 | 11,298.0 | 1.36× faster |
| Array method: ravel | 3 elements | 97.5 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.5 | 71.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,560.4 | 11,370.8 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,486.6 | 1,081.6 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| zeros | 1,024 elements | 244.5 | 176.8 | 1.38× faster |
| float64 | scalar 1,024 | 86.0 | 61.5 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,271.0 | 1.41× faster |
| float64 | scalar 3 | 86.3 | 61.2 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 791.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 220.8 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,995.8 | 1,377.2 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 214.6 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 5,167.0 | 1.48× faster |
| nvarray | 1,024 elements | 240.1 | 161.1 | 1.49× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,000.0 | 1.51× faster |
| sqrt | 1,024 elements | 595.1 | 393.1 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 204.2 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 222.9 | 1.55× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 6,166.5 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 334.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 327.0 | 208.3 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 216.7 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,379.2 | 870.8 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,104.5 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 4,917.0 | 1.58× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,941.7 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,354.2 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| iterable | 1,024 elements | 95.2 | 59.2 | 1.61× faster |
| maximum | 1,024 elements | 499.0 | 310.2 | 1.61× faster |
| iterable | 3 elements | 95.4 | 59.0 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.0 | 1.62× faster |
| log | 1,024 elements | 3,245.8 | 2,000.2 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.5 | 1.63× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.8 | 733.3 | 1.63× faster |
| minimum | 1,024 elements | 499.0 | 305.2 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 354.5 | 1.65× faster |
| array | 3 elements | 223.0 | 135.0 | 1.65× faster |
| empty | 1,024 elements | 147.2 | 88.9 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 266.6 | 1.66× faster |
| sqrt out | 512 elements | 429.2 | 258.4 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 1,899.8 | 1,143.4 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.0 | 208.3 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,841.7 | 1.67× faster |
| Array method: flatten | 1,024 elements | 334.3 | 198.4 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,768.8 | 2,233.3 | 1.69× faster |
| isinf | 1,024 elements | 390.2 | 231.0 | 1.69× faster |
| isnan | 1,024 elements | 389.8 | 230.6 | 1.69× faster |
| empty | 3 elements | 120.6 | 71.0 | 1.70× faster |
| log2 | 1,024 elements | 3,301.0 | 1,942.3 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 254.1 | 1.71× faster |
| Array method: copy | 1,024 elements | 340.9 | 199.5 | 1.71× faster |
| ndim | 3 elements | 120.0 | 70.2 | 1.71× faster |
| ndim | 1,024 elements | 120.0 | 70.2 | 1.71× faster |
| zeros | 3 elements | 129.1 | 75.1 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 254.2 | 1.72× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 254.2 | 1.72× faster |
| nvarray | 3 elements | 130.3 | 75.6 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| frombuffer.writable | 3 elements | 141.7 | 81.5 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 258.4 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 5,250.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 141.9 | 81.3 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,050.0 | 1,741.6 | 1.75× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 212.5 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,941.7 | 1.77× faster |
| trunc | 3 elements | 237.3 | 134.2 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 541.0 | 1.77× faster |
| Array method: flatten | 3 elements | 170.8 | 96.3 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,645.5 | 2,604.5 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 5,791.0 | 1.78× faster |
| log10 | 1,024 elements | 3,571.7 | 2,001.2 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,058.4 | 5,633.4 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,687.5 | 2,625.0 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,666.5 | 1.79× faster |
| cos | 1,024 elements | 2,848.2 | 1,590.2 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.4 | 410.4 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 585.4 | 325.0 | 1.80× faster |
| add | 1,024 elements | 457.3 | 253.6 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,395.5 | 5,208.5 | 1.80× faster |
| isfinite | 1,024 elements | 379.4 | 210.2 | 1.80× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 241.7 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,167.0 | 1.82× faster |
| logical not | 1,024 elements | 634.3 | 347.7 | 1.82× faster |
| subtract | 1,024 elements | 455.4 | 249.6 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 449.1 | 246.0 | 1.83× faster |
| multiply | 1,024 elements | 457.3 | 250.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 370.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| mod | 3 elements | 270.9 | 147.6 | 1.84× faster |
| sin | 1,024 elements | 2,772.9 | 1,509.7 | 1.84× faster |
| concatenate | 1,024 elements | 698.8 | 380.2 | 1.84× faster |
| remainder | 3 elements | 271.6 | 147.7 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 1,208.0 | 1.85× faster |
| Array method: copy | 3 elements | 171.9 | 93.1 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 602.1 | 325.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,208.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| fmax | 1,024 elements | 505.0 | 269.6 | 1.87× faster |
| fmin | 1,024 elements | 506.5 | 270.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,542.0 | 1.88× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 145.8 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,458.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| fromiter | 3 elements | 347.7 | 182.9 | 1.90× faster |
| divide | 1,024 elements | 483.4 | 253.3 | 1.91× faster |
| trunc | 1,024 elements | 405.6 | 212.5 | 1.91× faster |
| right shift | 1,024 elements | 491.6 | 257.4 | 1.91× faster |
| true divide | 1,024 elements | 484.4 | 253.3 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,584.0 | 2,395.5 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.1 | 241.4 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,645.5 | 2,416.0 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.1 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 535.4 | 1.93× faster |
| fmin.different | 1,024 elements | 481.0 | 249.0 | 1.93× faster |
| rint | 1,024 elements | 399.2 | 206.5 | 1.93× faster |
| sinh | 1,024 elements | 3,495.2 | 1,802.5 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| left shift | 1,024 elements | 461.5 | 237.5 | 1.94× faster |
| size | 1,024 elements | 144.2 | 74.2 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.7 | 433.5 | 1.95× faster |
| bitwise xor | 1,024 elements | 450.0 | 231.2 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,667.0 | 4,958.5 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,408.3 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 448.0 | 229.1 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 293.8 | 1.96× faster |
| bitwise and | 1,024 elements | 452.6 | 230.9 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 726.1 | 370.3 | 1.96× faster |
| empty like | 3 elements | 177.7 | 90.6 | 1.96× faster |
| bincount | 3 elements | 234.2 | 119.4 | 1.96× faster |
| bitwise or | 1,024 elements | 453.1 | 230.8 | 1.96× faster |
| expm1 | 1,024 elements | 3,231.2 | 1,645.8 | 1.96× faster |
| size | 3 elements | 144.4 | 73.5 | 1.96× faster |
| operator.right shift | 1,024 elements | 504.7 | 255.4 | 1.98× faster |
| arcsinh | 3 elements | 251.2 | 126.3 | 1.99× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 5,958.0 | 1.99× faster |
| copy | 1,024 elements | 441.5 | 221.7 | 1.99× faster |
| arccos | 1,024 elements | 4,177.9 | 2,097.0 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 6,375.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 209.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,223.0 | 3,112.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,792.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 187.5 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 291.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 834.0 | 416.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 291.0 | 2.01× faster |
| operator.left shift | 1,024 elements | 473.1 | 235.3 | 2.01× faster |
| integer positive | 1,024 elements, int64 | 400.6 | 198.7 | 2.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 6,000.0 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,270.5 | 1,125.0 | 2.02× faster |
| fabs | 3 elements | 235.0 | 116.3 | 2.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.5 | 113.5 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 166.7 | 2.02× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.9 | 158.3 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,452.1 | 2,195.8 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 150.0 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.9 | 364.1 | 2.03× faster |
| operator.xor | 1,024 elements | 464.4 | 228.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 543.7 | 266.7 | 2.04× faster |
| negative | 1,024 elements | 410.5 | 201.2 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 279.1 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,615.2 | 789.6 | 2.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 6,500.0 | 2.05× faster |
| fmin | 3 elements | 266.7 | 130.0 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.5 | 228.2 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 854.5 | 416.0 | 2.05× faster |
| abs | 1,024 elements | 410.3 | 199.6 | 2.06× faster |
| square | 1,024 elements | 409.4 | 199.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,623.3 | 788.3 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,833.3 | 2,825.0 | 2.06× faster |
| absolute | 1,024 elements | 412.4 | 199.6 | 2.07× faster |
| fmax | 3 elements | 266.9 | 129.0 | 2.07× faster |
| arcsin | 3 elements | 241.2 | 116.5 | 2.07× faster |
| power | 1,024 elements | 7,682.9 | 3,707.6 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,643.7 | 2.07× faster |
| pow | 1,024 elements | 7,681.0 | 3,703.5 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.4 | 226.7 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| arctan | 1,024 elements | 3,992.1 | 1,922.5 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.2 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 404.0 | 194.4 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.4 | 256.2 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 500.0 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 1,709.0 | 2.08× faster |
| floor divide | 3 elements | 268.7 | 128.8 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 145.8 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 433.4 | 207.7 | 2.09× faster |
| sqrt out | 8 elements | 243.7 | 116.7 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 914.6 | 437.5 | 2.09× faster |
| integer less | 1,024 elements, int64 | 434.1 | 207.6 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 434.5 | 207.6 | 2.09× faster |
| arctan2 | 1,024 elements | 6,830.4 | 3,262.0 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 434.7 | 207.6 | 2.09× faster |
| divmod | 1,024 elements | 5,289.5 | 2,522.7 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| frombuffer | 3 elements | 159.6 | 76.0 | 2.10× faster |
| frombuffer | 1,024 elements | 159.6 | 76.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.5 | 2.10× faster |
| signbit | 1,024 elements | 358.3 | 170.4 | 2.10× faster |
| radians | 3 elements | 233.3 | 110.9 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 439.0 | 207.8 | 2.11× faster |
| ceil | 1,024 elements | 400.0 | 189.1 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 1,083.0 | 2.12× faster |
| true divide | 3 elements | 252.3 | 119.2 | 2.12× faster |
| deg2rad | 3 elements | 230.9 | 109.0 | 2.12× faster |
| divide | 3 elements | 253.2 | 119.4 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 509.5 | 240.2 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,835.4 | 7,931.3 | 2.12× faster |
| floor | 1,024 elements | 401.8 | 189.1 | 2.12× faster |
| integer add | 1,024 elements, int64 | 453.0 | 213.1 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.5 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 509.9 | 239.6 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,375.0 | 2.13× faster |
| bitwise not | 1,024 elements | 399.4 | 187.4 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 2,911.0 | 1,365.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 604.1 | 283.3 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 154.1 | 2.14× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 245.8 | 2.14× faster |
| reshape | 1,024 elements | 409.2 | 191.5 | 2.14× faster |
| integer not equal | 1,024 elements, int64 | 444.5 | 208.0 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 258.4 | 120.8 | 2.14× faster |
| Array method: astype | 3 elements | 215.2 | 100.6 | 2.14× faster |
| arange | 1,024 elements | 425.7 | 199.0 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| log1p | 3 elements | 240.0 | 111.9 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,541.5 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 279.1 | 2.15× faster |
| integer negative | 1,024 elements, int64 | 409.8 | 190.0 | 2.16× faster |
| logical xor | 3 elements | 259.3 | 120.2 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,812.5 | 2,229.5 | 2.16× faster |
| invert | 1,024 elements | 405.0 | 187.6 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,262.5 | 1,973.0 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 448.5 | 207.4 | 2.16× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 277.1 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 450.5 | 207.6 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 4,520.5 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.8 | 207.6 | 2.17× faster |
| bitwise invert | 1,024 elements | 407.4 | 187.5 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.6 | 207.3 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 118.7 | 2.18× faster |
| integer add | 3 elements, int64 | 259.1 | 119.0 | 2.18× faster |
| integer absolute | 1,024 elements, int64 | 415.1 | 190.6 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,438.0 | 4,333.5 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,054.1 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,354.5 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| log2 | 3 elements | 238.7 | 109.2 | 2.19× faster |
| sinh | 3 elements | 239.2 | 109.4 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,095.9 | 958.3 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 456.0 | 208.4 | 2.19× faster |
| logical or | 3 elements | 262.3 | 119.7 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 835.5 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 393.8 | 179.2 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 418.3 | 190.0 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 412.7 | 187.3 | 2.20× faster |
| expm1 | 3 elements | 238.3 | 108.1 | 2.20× faster |
| log1p | 1,024 elements | 4,581.2 | 2,075.6 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.3 | 207.8 | 2.21× faster |
| log10 | 3 elements | 238.5 | 107.9 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.4 | 187.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,041.5 | 1,375.0 | 2.21× faster |
| concatenate | 3 elements | 394.4 | 178.3 | 2.21× faster |
| arctan | 3 elements | 241.7 | 109.2 | 2.21× faster |
| rint | 3 elements | 230.2 | 104.0 | 2.21× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 116.6 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 375.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 375.0 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.4 | 150.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 834.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.5 | 454.1 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 917.0 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 467.2 | 209.6 | 2.23× faster |
| random.rand | 1,024 elements | 3,755.6 | 1,684.0 | 2.23× faster |
| copysign | 3 elements | 258.8 | 116.0 | 2.23× faster |
| log | 3 elements | 238.7 | 106.9 | 2.23× faster |
| exp | 3 elements | 236.3 | 105.8 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.5 | 90.2 | 2.23× faster |
| Array method: min | 1,024 elements | 473.1 | 211.5 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.6 | 127.1 | 2.24× faster |
| tan | 1,024 elements | 3,562.1 | 1,590.8 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 770.5 | 2.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| fmin.different | 3 elements | 242.9 | 108.1 | 2.25× faster |
| atleast 1d | 1,024 elements | 161.7 | 71.9 | 2.25× faster |
| Array method: max | 1,024 elements | 472.3 | 210.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 910.5 | 404.2 | 2.25× faster |
| atleast 1d | 3 elements | 161.9 | 71.7 | 2.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 370.8 | 2.26× faster |
| operator.divmod | 3 elements | 612.6 | 271.2 | 2.26× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.3 | 711.6 | 2.26× faster |
| Array method: all | 1,024 elements | 1,068.4 | 472.7 | 2.26× faster |
| integer subtract | 3 elements, int64 | 255.7 | 113.1 | 2.26× faster |
| integer multiply | 3 elements, int64 | 258.2 | 114.2 | 2.26× faster |
| logical and | 1,024 elements | 1,056.3 | 466.3 | 2.27× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| empty like | 1,024 elements | 204.2 | 90.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,291.5 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 13,029.2 | 5,720.9 | 2.28× faster |
| shape | 3 elements | 134.4 | 59.0 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 116.7 | 2.28× faster |
| rad2deg | 3 elements | 229.4 | 100.4 | 2.28× faster |
| operator.divmod | 1,024 elements | 2,241.4 | 980.4 | 2.29× faster |
| shape | 1,024 elements | 135.0 | 59.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.5 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 439.6 | 191.7 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 415.8 | 180.8 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 479.5 | 208.0 | 2.31× faster |
| operator.floordiv | 1,024 elements | 1,612.1 | 699.2 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,292.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.0 | 395.5 | 2.32× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 395.5 | 2.32× faster |
| degrees | 3 elements | 233.0 | 100.4 | 2.32× faster |
| vstack | 1,024 elements | 1,480.2 | 637.7 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 258.3 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,590.8 | 683.9 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| integer divmod | 1,024 elements, int64 | 2,234.8 | 957.6 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,000.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,600.5 | 684.2 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,133.4 | 5,595.8 | 2.35× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 587.5 | 2.35× faster |
| integer pow | 3 elements, int64 | 256.5 | 109.1 | 2.35× faster |
| integer power | 3 elements, int64 | 256.5 | 109.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,229.2 | 5,616.6 | 2.36× faster |
| arctan2 | 3 elements | 267.7 | 113.5 | 2.36× faster |
| integer divmod | 3 elements, int64 | 604.4 | 255.8 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,564.5 | 5,733.4 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,056.3 | 5,500.0 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,604.0 | 675.4 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 875.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,125.0 | 3,833.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,084.0 | 875.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 22,082.5 | 9,223.3 | 2.39× faster |
| copy | 3 elements | 280.4 | 117.1 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,291.5 | 1,792.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,291.0 | 1,791.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.5 | 3,792.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| left shift | 3 elements | 257.4 | 106.8 | 2.41× faster |
| right shift | 3 elements | 255.4 | 105.9 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,625.0 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,281.2 | 529.2 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,039.5 | 429.1 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| integer maximum | 3 elements, int64 | 258.0 | 106.4 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| reshape | 3 elements | 415.6 | 170.6 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,729.5 | 3,583.0 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 104.1 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,229.2 | 912.5 | 2.44× faster |
| normalize | 1,024 elements | 1,470.6 | 601.9 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.5 | 375.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 375.0 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 375.0 | 2.45× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 375.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 274.7 | 112.2 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,641.7 | 5,570.9 | 2.45× faster |
| integer minimum | 3 elements, int64 | 258.5 | 105.5 | 2.45× faster |
| copysign | 1,024 elements | 703.1 | 286.7 | 2.45× faster |
| unravel index | 3 elements | 466.7 | 189.6 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,747.9 | 5,583.4 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| transpose | 16 × 64 | 237.7 | 96.5 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| transpose | 1 × 3 | 238.3 | 96.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,792.0 | 1,937.5 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,916.0 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,637.5 | 5,500.0 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 266.7 | 107.4 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,395.5 | 4,584.0 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 264.7 | 106.3 | 2.49× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 102.0 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,433.3 | 3,783.3 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,438.0 | 4,584.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 334.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.5 | 2.50× faster |
| signbit | 3 elements | 230.2 | 92.1 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 5,292.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| arccos | 3 elements | 237.7 | 95.0 | 2.50× faster |
| hypot | 3 elements | 259.3 | 103.4 | 2.51× faster |
| column stack | 1,024 elements | 1,878.3 | 748.7 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 433.4 | 2.51× faster |
| unique: return counts | 512 elements | 7,493.7 | 2,975.0 | 2.52× faster |
| square | 3 elements | 237.3 | 94.2 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 959.0 | 2.52× faster |
| tan | 3 elements | 237.2 | 94.1 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,208.3 | 875.0 | 2.52× faster |
| maximum | 3 elements | 262.5 | 104.0 | 2.52× faster |
| integer floor divide | 3 elements, int64 | 256.8 | 101.7 | 2.53× faster |
| squared distance | 1,024 elements | 969.7 | 383.9 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,791.0 | 708.0 | 2.53× faster |
| logical and | 3 elements | 261.8 | 103.4 | 2.53× faster |
| minimum | 3 elements | 262.8 | 103.7 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 269.9 | 106.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 312.5 | 2.53× faster |
| cos | 3 elements | 236.2 | 93.1 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.2 | 100.0 | 2.54× faster |
| isnan | 3 elements | 237.9 | 93.5 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 593.8 | 233.3 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 274.2 | 107.7 | 2.55× faster |
| sin | 3 elements | 236.6 | 92.9 | 2.55× faster |
| nonzero | 3 elements | 335.6 | 131.7 | 2.55× faster |
| count nonzero | 3 elements | 166.7 | 65.4 | 2.55× faster |
| isinf | 3 elements | 237.9 | 93.3 | 2.55× faster |
| integer negative | 3 elements, int64 | 229.5 | 89.8 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.4 | 570.8 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,521.0 | 4,500.0 | 2.56× faster |
| integer remainder | 3 elements, int64 | 256.8 | 100.3 | 2.56× faster |
| isfinite | 3 elements | 238.1 | 92.9 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 4,500.0 | 2.56× faster |
| result type | 1,024 elements | 134.4 | 52.4 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,771.0 | 4,583.0 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,104.5 | 2,375.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 4,584.0 | 2.57× faster |
| positive | 3 elements | 234.4 | 91.1 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 254.2 | 2.57× faster |
| bitwise invert | 3 elements | 231.3 | 89.8 | 2.58× faster |
| integer mod | 3 elements, int64 | 256.8 | 99.7 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 266.6 | 103.5 | 2.58× faster |
| integer positive | 3 elements, int64 | 232.4 | 90.2 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| round.decimals | 1,024 elements | 2,014.8 | 781.5 | 2.58× faster |
| around.decimals | 1,024 elements | 2,002.3 | 774.6 | 2.58× faster |
| result type | 3 elements | 134.7 | 52.1 | 2.59× faster |
| atleast 2d | 1,024 elements | 309.6 | 119.6 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.3 | 254.1 | 2.59× faster |
| atleast 2d | 3 elements | 309.4 | 119.4 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,583.0 | 4,083.0 | 2.59× faster |
| bitwise xor | 3 elements | 257.2 | 99.2 | 2.59× faster |
| sign | 3 elements | 238.5 | 91.9 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,792.0 | 4,542.0 | 2.60× faster |
| invert | 3 elements | 233.3 | 89.8 | 2.60× faster |
| sign | 1,024 elements | 979.3 | 376.8 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| bitwise not | 3 elements | 233.3 | 89.7 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 833.0 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 141.6 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 5,167.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.4 | 262.5 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| bitwise or | 3 elements | 261.5 | 99.5 | 2.63× faster |
| operator.right shift | 3 elements | 267.3 | 101.7 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,854.5 | 4,500.0 | 2.63× faster |
| isscalar | 3 elements | 469.2 | 178.1 | 2.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.0 | 1,770.5 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| bitwise and | 3 elements | 261.6 | 99.2 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 248.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,750.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,312.5 | 875.0 | 2.64× faster |
| isscalar | 1,024 elements | 471.2 | 178.1 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| unravel index | 1,024 elements | 1,875.6 | 707.9 | 2.65× faster |
| integer abs | 3 elements, int64 | 231.5 | 87.2 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,187.0 | 3,833.5 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,542.0 | 3,959.0 | 2.66× faster |
| arcsin | 1,024 elements | 4,509.2 | 1,692.9 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 187.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,112.1 | 3,031.5 | 2.68× faster |
| integer absolute | 3 elements, int64 | 233.5 | 87.2 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,042.0 | 3,375.0 | 2.68× faster |
| operator.left shift | 3 elements | 270.8 | 101.0 | 2.68× faster |
| linalg.norm | 1,024 elements | 831.8 | 310.2 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,297.9 | 1,973.0 | 2.69× faster |
| diag | 32 elements | 881.9 | 328.1 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.5 | 3,792.0 | 2.69× faster |
| integer not equal | 3 elements, int64 | 259.2 | 96.2 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,042.0 | 3,354.5 | 2.70× faster |
| integer less | 3 elements, int64 | 259.3 | 96.0 | 2.70× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.3 | 150.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,815.3 | 670.1 | 2.71× faster |
| integer equal | 3 elements, int64 | 259.0 | 95.5 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 259.9 | 95.8 | 2.71× faster |
| integer less equal | 3 elements, int64 | 259.3 | 95.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 291.0 | 2.72× faster |
| less | 3 elements | 263.7 | 97.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.0 | 2.72× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,760.4 | 2,481.2 | 2.72× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| integer pow | 1,024 elements, int64 | 1,816.3 | 665.9 | 2.73× faster |
| not equal | 3 elements | 264.3 | 96.8 | 2.73× faster |
| less equal | 3 elements | 264.1 | 96.7 | 2.73× faster |
| equal | 3 elements | 264.2 | 96.7 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,840.7 | 673.7 | 2.73× faster |
| integer greater | 3 elements, int64 | 260.3 | 95.2 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.3 | 667.9 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.5 | 792.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| greater | 3 elements | 264.3 | 96.4 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,750.0 | 5,000.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 5,000.0 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| diagonal | 1 × 3 | 399.4 | 145.0 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,840.2 | 667.8 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.0 | 3,167.0 | 2.76× faster |
| operator.floordiv | 3 elements | 271.3 | 98.4 | 2.76× faster |
| diagonal | 32 × 32 | 402.1 | 145.8 | 2.76× faster |
| sqrt | 3 elements | 229.1 | 83.0 | 2.76× faster |
| greater equal | 3 elements | 265.0 | 96.0 | 2.76× faster |
| column stack | 3 elements | 1,079.4 | 391.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 3,166.0 | 2.76× faster |
| pow | 3 elements | 274.8 | 99.4 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,833.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 580.1 | 209.5 | 2.77× faster |
| power | 3 elements | 274.7 | 99.2 | 2.77× faster |
| vstack | 3 elements | 1,159.2 | 418.1 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 4,833.5 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,847.7 | 665.6 | 2.78× faster |
| flip | 1,024 elements | 270.2 | 97.3 | 2.78× faster |
| Output reuse: divide | 8 × 3, float64 | 393.7 | 141.7 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 620.8 | 2.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,495.8 | 537.5 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,250.0 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 265.3 | 95.3 | 2.78× faster |
| arange | 3 elements | 258.5 | 92.8 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,731.2 | 620.9 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 312.5 | 2.80× faster |
| negative | 3 elements | 237.7 | 84.7 | 2.81× faster |
| round.decimals | 3 elements | 1,447.3 | 515.6 | 2.81× faster |
| flip | 3 elements | 271.5 | 96.7 | 2.81× faster |
| around.decimals | 3 elements | 1,459.0 | 519.6 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 916.0 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| operator.xor | 3 elements | 271.9 | 96.2 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| stack | 1,024 elements | 1,568.2 | 553.1 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| Array method: astype | 1,024 elements | 652.3 | 229.8 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 236.2 | 83.2 | 2.84× faster |
| absolute | 3 elements | 236.8 | 83.4 | 2.84× faster |
| ix  | 1,024 elements | 1,304.7 | 459.4 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 917.0 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 237.4 | 83.5 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 916.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 273.4 | 96.1 | 2.84× faster |
| abs | 3 elements | 237.2 | 83.3 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 997.9 | 350.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 141.6 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 242.9 | 85.0 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,631.3 | 570.8 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.5 | 291.5 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,425.0 | 497.9 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,208.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 917.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 917.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.5 | 291.0 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 271.4 | 94.7 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 291.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 291.0 | 2.87× faster |
| floor divide | 1,024 elements | 5,140.2 | 1,792.8 | 2.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,554.2 | 541.7 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,208.5 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 241.0 | 83.7 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 272.4 | 94.6 | 2.88× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,125.0 | 737.5 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 272.3 | 94.4 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 750.0 | 2.89× faster |
| bool | scalar 1,024 | 162.7 | 56.3 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,209.0 | 2.89× faster |
| bool | scalar 3 | 162.7 | 56.2 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.3 | 82.3 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 358.3 | 2.90× faster |
| logical not | 3 elements | 236.3 | 81.6 | 2.90× faster |
| integer operator.less equal | 3 elements, int64 | 273.2 | 94.3 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 245.4 | 84.7 | 2.90× faster |
| integer operator.greater | 3 elements, int64 | 273.9 | 94.5 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 85.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| take | 1,024 elements | 2,891.0 | 994.2 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| squeeze | 1 × 3 | 193.3 | 66.2 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,460.5 | 1,183.3 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 292.0 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.9 | 94.2 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,766.6 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 242.8 | 82.8 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.2 | 94.5 | 2.93× faster |
| matmul | 1,024 elements | 656.2 | 223.4 | 2.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,000.0 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 709.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 708.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 792.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.5 | 833.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 917.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 947.9 | 320.8 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,437.5 | 4,542.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,093.7 | 1,720.6 | 2.96× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 225.0 | 2.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.9 | 614.6 | 2.96× faster |
| dot | 1,024 elements | 504.0 | 169.7 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 425.0 | 2.97× faster |
| ceil | 3 elements | 233.3 | 78.5 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 792.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,521.0 | 4,542.0 | 2.98× faster |
| fliplr | 3 elements | 228.5 | 76.7 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,167.0 | 4,416.0 | 2.98× faster |
| fliplr | 1,024 elements | 228.7 | 76.7 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,792.0 | 4,625.0 | 2.98× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 209.0 | 2.99× faster |
| floor | 3 elements | 235.2 | 78.5 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| determinant | 32 × 32 | 4,795.8 | 1,599.1 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,125.0 | 4,375.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 291.5 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 4,562.0 | 3.01× faster |
| array | 1,024 elements | 20,064.4 | 6,656.7 | 3.01× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 266.7 | 3.02× faster |
| linalg.det | 32 × 32 | 4,823.9 | 1,599.0 | 3.02× faster |
| ix  | 3 elements | 1,304.9 | 432.4 | 3.02× faster |
| diag | 3 elements | 647.1 | 214.2 | 3.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 958.0 | 3.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.5 | 812.5 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 80.1 | 3.03× faster |
| diff | 1,024 elements | 1,324.4 | 435.4 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,729.2 | 1,554.2 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.1 | 3,958.3 | 3.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 262.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,541.0 | 833.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 245.8 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,641.6 | 537.5 | 3.05× faster |
| add | 3 elements | 259.1 | 84.8 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 981.3 | 320.9 | 3.06× faster |
| Array method: min | 3 elements | 380.7 | 124.3 | 3.06× faster |
| array equiv | 3 elements | 913.3 | 298.1 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,417.0 | 4,375.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 729.2 | 237.5 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| broadcast arrays | 3 elements | 747.7 | 243.3 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.0 | 4,375.0 | 3.08× faster |
| broadcast arrays | 1,024 elements | 748.7 | 243.3 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 537.5 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| Array method: prod | 3 elements | 435.2 | 140.8 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 318.1 | 102.7 | 3.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 3,708.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 833.0 | 3.10× faster |
| random.rand | 3 elements | 343.7 | 110.8 | 3.10× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,770.5 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,395.5 | 3,667.0 | 3.11× faster |
| frombuffer.offset | 3 elements | 317.5 | 102.1 | 3.11× faster |
| Array method: max | 3 elements | 379.8 | 122.1 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,667.0 | 1,500.0 | 3.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 985.4 | 316.6 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,542.0 | 3,708.0 | 3.11× faster |
| inner | 1,024 elements | 611.2 | 195.8 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 308.3 | 3.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 358.3 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,563.0 | 3,687.5 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 292.0 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 691.6 | 3.14× faster |
| flatnonzero | 3 elements | 580.0 | 184.4 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| hstack | 1,024 elements | 1,155.3 | 367.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 516.5 | 164.0 | 3.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.8 | 133.4 | 3.15× faster |
| eye | 32 × 32 | 974.2 | 308.5 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,604.5 | 1,458.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| hypot | 1,024 elements | 2,276.1 | 719.2 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.9 | 306.3 | 3.17× faster |
| distance | 1,024 elements | 1,305.5 | 411.5 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,247.9 | 708.3 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 958.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,264.6 | 1,970.8 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 685.4 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,504.2 | 2,358.3 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,854.0 | 3,709.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,959.0 | 3,729.5 | 3.21× faster |
| equal | 1,024 elements | 669.3 | 208.3 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 875.0 | 3.21× faster |
| not equal | 1,024 elements | 670.7 | 208.6 | 3.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 3,667.0 | 3.22× faster |
| less | 1,024 elements | 670.0 | 208.3 | 3.22× faster |
| subtract | 3 elements | 258.3 | 80.3 | 3.22× faster |
| greater equal | 1,024 elements | 670.3 | 208.3 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| less equal | 1,024 elements | 670.6 | 208.2 | 3.22× faster |
| greater | 1,024 elements | 671.0 | 208.3 | 3.22× faster |
| logical xor | 1,024 elements | 969.8 | 300.2 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,020.8 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.0 | 2,833.0 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 3,667.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,104.5 | 958.0 | 3.24× faster |
| multiply | 3 elements | 259.9 | 80.2 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,654.1 | 816.7 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 812.5 | 250.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 812.5 | 250.0 | 3.25× faster |
| positive | 1,024 elements | 631.2 | 194.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 247.6 | 76.1 | 3.25× faster |
| moveaxis | 1 × 3 | 1,555.4 | 477.9 | 3.25× faster |
| moveaxis | 16 × 64 | 1,561.2 | 479.4 | 3.26× faster |
| squared length | 1,024 elements | 522.0 | 160.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 370.8 | 3.27× faster |
| cumprod | 1,024 elements | 4,464.6 | 1,365.2 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 541.0 | 3.27× faster |
| all | 1,024 elements | 1,462.6 | 445.5 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,562.5 | 4,125.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 1,000.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 14,047.1 | 4,265.3 | 3.29× faster |
| 2D vector negation | pre-existing rows | 247.5 | 75.1 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 208.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,562.5 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,709.0 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 541.5 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 2,708.0 | 3.31× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.4 | 229.2 | 3.31× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.3 | 379.2 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 250.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| count nonzero | 1,024 elements | 511.5 | 153.3 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.5 | 3.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,542.0 | 4,042.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,959.0 | 583.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,191.7 | 354.2 | 3.36× faster |
| array equiv | 1,024 elements | 1,369.8 | 407.1 | 3.36× faster |
| eye | 2 × 2 | 668.5 | 198.5 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,125.0 | 3.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,209.0 | 3,917.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 834.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,833.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 542.0 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 209.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 660.4 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,167.0 | 3,875.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,229.5 | 1,833.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,743.7 | 1,395.8 | 3.40× faster |
| intp | scalar 3 | 187.7 | 55.2 | 3.40× faster |
| trace | 32 × 32 | 693.1 | 203.7 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 208.0 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,687.5 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 458.5 | 3.41× faster |
| array equal | 3 elements | 774.4 | 226.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| rollaxis | 1 × 3 | 388.8 | 113.5 | 3.43× faster |
| intp | scalar 1,024 | 187.9 | 54.8 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,687.5 | 3.43× faster |
| operator.matmul | 1,024 elements | 664.4 | 193.5 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.5 | 958.0 | 3.44× faster |
| full | 1,024 elements | 642.9 | 186.9 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 2,541.7 | 3.44× faster |
| int64 | scalar 3 | 189.4 | 55.0 | 3.44× faster |
| 3D vector addition | pre-existing rows | 275.5 | 79.9 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 459.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,746.3 | 506.2 | 3.45× faster |
| vecdot | 1,024 elements | 624.2 | 180.6 | 3.46× faster |
| rollaxis | 16 × 64 | 391.7 | 113.3 | 3.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,154.2 | 333.3 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,791.5 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 937.5 | 3.47× faster |
| int64 | scalar 1,024 | 190.0 | 54.8 | 3.47× faster |
| logical or | 1,024 elements | 1,057.0 | 303.8 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,770.5 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,525.0 | 437.5 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,666.5 | 3.49× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 167.0 | 3.49× faster |
| diff | 3 elements | 1,134.2 | 324.8 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,834.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| 2D vector addition | pre-existing rows | 274.8 | 78.4 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,625.0 | 3.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 283.4 | 3.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,000.0 | 3.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.9 | 268.7 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 1,000.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,332.7 | 1,787.5 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| Array protocol: iter | 3 int64 elements | 426.7 | 120.2 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.2 | 268.7 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 562.5 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,520.5 | 1,833.5 | 3.56× faster |
| 3D vector subtraction | pre-existing rows | 270.0 | 75.9 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,375.0 | 1,792.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 250.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,062.5 | 3.57× faster |
| divmod | 3 elements | 611.4 | 171.2 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,084.0 | 583.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,500.0 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 604.5 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.0 | 1,833.5 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 175.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 125.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.5 | 1,625.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,625.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,718.8 | 1,308.3 | 3.61× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 76.2 | 3.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,187.5 | 3.61× faster |
| full like | 1,024 elements | 743.7 | 205.6 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| Array method: any | 3 elements | 736.9 | 203.5 | 3.62× faster |
| 2D vector subtraction | pre-existing rows | 269.5 | 74.4 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,543.7 | 425.0 | 3.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,542.0 | 1,250.0 | 3.63× faster |
| where | 1,024 elements | 1,044.8 | 287.4 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 584.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,459.0 | 1,500.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 709.0 | 3.64× faster |
| trace | 1 × 3 | 685.0 | 187.7 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,195.8 | 1,970.9 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,209.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 458.0 | 125.0 | 3.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,156.2 | 6,589.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.0 | 1,625.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,000.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,770.5 | 3.67× faster |
| array equal | 1,024 elements | 1,244.0 | 338.5 | 3.68× faster |
| ones | 1,024 elements | 705.5 | 191.9 | 3.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 520.5 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,262.5 | 1,970.8 | 3.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.2 | 74.4 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 209.0 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,656.2 | 1,804.1 | 3.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,241.7 | 6,568.8 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,750.0 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 834.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,395.5 | 1,459.0 | 3.70× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 500.0 | 3.71× faster |
| identity | 32 × 32 | 1,226.9 | 330.8 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| repeat | 1,024 elements | 1,265.0 | 339.6 | 3.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 833.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,459.0 | 1,459.0 | 3.74× faster |
| isneginf | 1,024 elements | 1,159.8 | 309.6 | 3.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 834.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 833.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.5 | 1,541.5 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,779.1 | 6,581.3 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 187.5 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 209.0 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 209.0 | 3.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,706.2 | 450.0 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,812.5 | 6,543.8 | 3.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 208.5 | 3.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 812.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 916.5 | 3.80× faster |
| stack | 3 elements | 1,232.0 | 324.5 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 208.0 | 3.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 208.0 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 208.0 | 3.81× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 709.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,625.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 212.5 | 3.82× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.5 | 108.4 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| take | 3 elements | 596.5 | 155.4 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,456.3 | 1,420.9 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,456.3 | 1,420.8 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,422.9 | 6,618.7 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.6 | 108.4 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 812.5 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,625.0 | 3.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.1 | 131.0 | 3.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,209.0 | 833.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 584.0 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 583.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 917.0 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 458.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,292.0 | 1,625.0 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.5 | 133.8 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,523.0 | 6,577.1 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,062.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.5 | 1,604.5 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,708.0 | 2,500.0 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,709.0 | 2,500.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,270.5 | 584.0 | 3.89× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 827.1 | 212.5 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.9 | 134.2 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,691.7 | 6,577.1 | 3.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| Output reuse: prod | 512 × 3, float64 | 3,858.3 | 987.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,583.0 | 917.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.5 | 1,458.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 500.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.9 | 133.6 | 3.92× faster |
| round | 1,024 elements | 765.5 | 195.0 | 3.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.0 | 583.0 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 245.8 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,799.9 | 6,558.3 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,312.5 | 2,875.0 | 3.93× faster |
| around | 1,024 elements | 793.3 | 201.5 | 3.94× faster |
| expand dims | 3 elements | 912.5 | 231.5 | 3.94× faster |
| expand dims | 1,024 elements | 912.9 | 231.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| ravel multi index | 3 elements | 599.2 | 151.9 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 458.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,539.6 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 162.5 | 3.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,616.6 | 406.2 | 3.98× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 209.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| integer divide | 3 elements, int64 | 535.4 | 133.9 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 457.8 | 114.3 | 4.01× faster |
| broadcast shapes | 3 elements | 747.9 | 186.7 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 145.5 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.0 | 135.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.6 | 131.8 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,158.3 | 287.5 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 789.6 | 195.9 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.8 | 135.4 | 4.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 854.5 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 750.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 759.8 | 187.1 | 4.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 408.4 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.5 | 127.6 | 4.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 834.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 542.0 | 4.07× faster |
| integer true divide | 3 elements, int64 | 543.2 | 133.3 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,333.0 | 4.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,583.0 | 875.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.5 | 1,333.0 | 4.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,681.3 | 410.4 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.8 | 133.9 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.4 | 128.1 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,000.0 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.8 | 127.8 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 195.8 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.3 | 124.9 | 4.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 875.0 | 4.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 833.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.4 | 195.8 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| fromiter | 1,024 elements | 11,789.8 | 2,835.8 | 4.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,687.5 | 645.5 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.5 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| argmax | 1,024 elements | 1,296.3 | 310.8 | 4.17× faster |
| cumsum | 1,024 elements | 4,461.5 | 1,067.1 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.8 | 129.3 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.9 | 129.8 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 791.5 | 187.5 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,646.0 | 2,520.5 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 968.8 | 229.2 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 542.0 | 4.23× faster |
| identity | 2 × 2 | 905.8 | 214.2 | 4.23× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,000.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.5 | 129.5 | 4.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 167.0 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,137.5 | 504.1 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.8 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.4 | 126.4 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 487.5 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,004.6 | 4,699.8 | 4.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 141.7 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,666.5 | 625.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.5 | 625.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| interp.unordered | 3 elements | 504.4 | 117.7 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,410.5 | 329.1 | 4.29× faster |
| ptp | 1,024 elements | 1,505.4 | 351.2 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,254.1 | 758.3 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,148.0 | 266.7 | 4.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,292.0 | 1,458.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,387.1 | 321.3 | 4.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.4 | 268.7 | 4.32× faster |
| Array method: sum | 3 elements | 384.0 | 88.9 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 543.1 | 125.6 | 4.32× faster |
| array split | 1,024 elements | 3,489.4 | 806.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| bincount | 1,024 elements | 1,548.8 | 356.5 | 4.34× faster |
| interp | 3 elements | 504.4 | 116.0 | 4.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,295.8 | 756.2 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 729.5 | 167.0 | 4.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 791.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 20,265.4 | 4,619.0 | 4.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,062.5 | 2,520.5 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 470.9 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.5 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 792.0 | 4.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 542.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 584.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 917.0 | 4.45× faster |
| meshgrid | two 3-element vectors | 5,830.4 | 1,307.9 | 4.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 500.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.5 | 583.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 834.0 | 4.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,233.3 | 945.8 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| split | 1,024 elements | 3,879.2 | 859.8 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,993.7 | 1,102.1 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 542.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,645.5 | 583.0 | 4.54× faster |
| array split | 3 elements | 3,039.0 | 669.4 | 4.54× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| full | 3 elements | 468.5 | 102.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 583.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.5 | 291.5 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,021.0 | 875.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 959.0 | 208.5 | 4.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 542.0 | 4.61× faster |
| broadcast to | 1,024 elements | 1,390.0 | 301.3 | 4.61× faster |
| prod | 1,024 elements | 2,156.3 | 466.9 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.1 | 97.3 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D vector addition | existing row, tuple as right operand | 452.8 | 97.8 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,056.7 | 444.0 | 4.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.0 | 875.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 709.0 | 4.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,147.9 | 462.5 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,292.0 | 708.0 | 4.65× faster |
| ones like | 1,024 elements | 852.7 | 183.1 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 625.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,334.0 | 500.0 | 4.67× faster |
| broadcast to | 3 elements | 1,403.7 | 299.8 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,850.0 | 1,458.4 | 4.70× faster |
| split | 3 elements | 3,410.2 | 726.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as left operand | 453.6 | 96.4 | 4.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.4 | 447.9 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.7 | 96.1 | 4.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,241.6 | 475.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,562.5 | 542.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 625.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.0 | 562.5 | 4.74× faster |
| matmul | 3 elements | 515.2 | 108.7 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 792.0 | 167.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 792.0 | 167.0 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,581.3 | 543.7 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.9 | 92.4 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.3 | 94.1 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.2 | 94.7 | 4.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,593.8 | 333.3 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.8 | 98.9 | 4.79× faster |
| 3D vector addition | existing row, tuple as right operand | 475.8 | 99.3 | 4.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 729.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| full like | 3 elements | 586.0 | 121.7 | 4.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.2 | 99.1 | 4.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 583.0 | 4.82× faster |
| where | 3 elements | 520.4 | 107.8 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,368.8 | 283.3 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.0 | 916.0 | 4.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,646.0 | 958.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,877.1 | 1,004.2 | 4.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.5 | 4.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,123.0 | 6,816.7 | 4.86× faster |
| repeat | 3 elements | 557.9 | 114.8 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 583.0 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.0 | 91.1 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.4 | 97.1 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 145.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| zeros like | 1,024 elements | 800.9 | 164.3 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,854.0 | 584.0 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 458.5 | 4.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 500.0 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 875.0 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.0 | 96.3 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.0 | 916.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,881.3 | 583.4 | 4.94× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 708.0 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.9 | 93.6 | 4.96× faster |
| sum | 1,024 elements | 1,045.6 | 210.9 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 477.9 | 96.0 | 4.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,812.5 | 2,167.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.4 | 93.0 | 5.02× faster |
| zeros like: dtype=int | 512 elements | 837.5 | 166.6 | 5.03× faster |
| vecdot | 3 elements | 467.7 | 92.9 | 5.03× faster |
| remainder | 1,024 elements | 5,243.1 | 1,041.4 | 5.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,625.0 | 917.0 | 5.04× faster |
| mod | 1,024 elements | 5,267.0 | 1,041.4 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,958.5 | 1,959.0 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,908.4 | 5,879.2 | 5.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,666.5 | 917.0 | 5.09× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,866.6 | 562.5 | 5.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 625.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 792.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 583.0 | 5.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 750.0 | 5.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,833.4 | 358.4 | 5.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,208.0 | 625.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 584.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 875.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| integer operator.matmul | 3 elements, int64 | 498.3 | 96.8 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,677.1 | 325.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,729.5 | 916.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.5 | 250.0 | 5.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 750.0 | 5.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 150.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,229.5 | 625.0 | 5.17× faster |
| amin | 1,024 elements | 916.2 | 177.3 | 5.17× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 120.9 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.9 | 862.5 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 417.0 | 5.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| amax | 1,024 elements | 915.0 | 175.4 | 5.22× faster |
| Array method: all | 3 elements | 661.5 | 126.8 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 583.0 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,283.4 | 437.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 375.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,792.0 | 917.0 | 5.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,834.0 | 542.0 | 5.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,834.0 | 542.0 | 5.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,833.0 | 541.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,917.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 250.0 | 5.25× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,629.1 | 5,825.0 | 5.26× faster |
| clip | 1,024 elements | 1,878.5 | 356.7 | 5.27× faster |
| flatnonzero | 1,024 elements | 2,630.4 | 499.2 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 542.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 459.0 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 304.4 | 57.2 | 5.32× faster |
| Output reuse: stack | 512 × 3, float64 | 6,116.6 | 1,148.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| nonzero | 1,024 elements | 2,382.7 | 446.3 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,896.0 | 541.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 459.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 291.0 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| zeros like: dtype=bool | 8 elements | 716.6 | 133.3 | 5.38× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 133.3 | 5.38× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 133.3 | 5.38× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,525.0 | 283.3 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 270.5 | 5.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 708.0 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.1 | 277.1 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,443.8 | 450.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 291.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 145.5 | 5.44× faster |
| Array method: any | 1,024 elements | 1,123.1 | 206.0 | 5.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,666.0 | 854.5 | 5.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 541.5 | 5.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,504.2 | 275.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 729.5 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,792.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 292.0 | 5.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,291.5 | 417.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 791.0 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 500.0 | 5.54× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,841.6 | 512.5 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 137.5 | 5.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,541.5 | 458.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,610.4 | 649.6 | 5.56× faster |
| random.randint | 1,024 elements | 8,519.2 | 1,532.1 | 5.56× faster |
| interp.unordered | 1,024 elements | 51,912.1 | 9,328.1 | 5.57× faster |
| linspace: dtype=float64 | 512 samples | 3,033.4 | 537.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.5 | 541.5 | 5.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.5 | 541.5 | 5.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 270.5 | 5.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 541.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,410.5 | 770.9 | 5.72× faster |
| argmax | 3 elements | 604.4 | 105.6 | 5.72× faster |
| rad2deg | 1,024 elements | 1,270.7 | 221.7 | 5.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.2 | 650.0 | 5.74× faster |
| tile | 1,024 elements | 1,854.2 | 323.1 | 5.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,066.7 | 1,229.2 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| radians | 1,024 elements | 1,271.7 | 220.8 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 6,658.4 | 1,154.2 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 417.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,833.0 | 5.80× faster |
| argmin | 3 elements | 605.2 | 104.2 | 5.81× faster |
| inner | 3 elements | 467.5 | 80.4 | 5.81× faster |
| fabs | 1,024 elements | 1,285.2 | 221.0 | 5.82× faster |
| deg2rad | 1,024 elements | 1,272.1 | 218.4 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,041.0 | 5.84× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.9 | 200.0 | 5.85× faster |
| degrees | 1,024 elements | 1,272.0 | 217.2 | 5.86× faster |
| argwhere | 1,024 elements | 3,738.0 | 637.7 | 5.86× faster |
| Array method: mean | 3 elements | 1,177.7 | 200.2 | 5.88× faster |
| ones | 3 elements | 541.4 | 91.7 | 5.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,400.0 | 404.2 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,020.5 | 5.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,979.5 | 667.0 | 5.97× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 295.8 | 5.97× faster |
| searchsorted | 3 elements | 571.7 | 95.4 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| operator.matmul | 3 elements | 511.0 | 85.2 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,225.0 | 370.9 | 6.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 293.8 | 6.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,185.4 | 362.5 | 6.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,520.5 | 583.0 | 6.04× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,208.3 | 200.0 | 6.04× faster |
| around | 3 elements | 603.1 | 99.6 | 6.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 583.0 | 6.07× faster |
| unique: return index | 512 elements | 13,675.0 | 2,250.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 500.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 500.0 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,583.3 | 416.6 | 6.20× faster |
| hstack | 3 elements | 843.4 | 135.9 | 6.21× faster |
| argsort | 3 elements, non-monotonic | 714.0 | 114.4 | 6.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 154.2 | 6.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,383.4 | 537.5 | 6.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.7 | 175.0 | 6.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.8 | 179.2 | 6.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,687.5 | 417.0 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,343.8 | 6.46× faster |
| linspace: dtype=int64 | 512 samples | 3,787.5 | 585.4 | 6.47× faster |
| mean | 1,024 elements | 1,587.3 | 244.2 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 416.0 | 6.51× faster |
| Output reuse: amax | 8 × 3, float64 | 1,248.0 | 191.7 | 6.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,708.5 | 416.0 | 6.51× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,685.4 | 258.3 | 6.52× faster |
| diagflat | 32 elements | 2,434.8 | 372.9 | 6.53× faster |
| 3D vector dot product | pre-existing rows | 364.1 | 55.3 | 6.58× faster |
| dot | 3 elements | 363.5 | 55.2 | 6.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,616.7 | 850.0 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 361.7 | 54.5 | 6.64× faster |
| unique: return index | 8 elements | 2,600.0 | 391.7 | 6.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,271.0 | 792.0 | 6.66× faster |
| Output reuse: take | 8 × 3, float64 | 1,012.5 | 152.1 | 6.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 437.5 | 6.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,292.0 | 791.0 | 6.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,222.9 | 779.2 | 6.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 229.5 | 6.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,243.7 | 183.4 | 6.78× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.4 | 137.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.6 | 170.8 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 458.0 | 6.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 8,027.0 | 1,175.0 | 6.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 250.0 | 6.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 687.5 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,502.1 | 656.2 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.5 | 458.0 | 6.87× faster |
| round | 3 elements | 589.3 | 85.8 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,175.0 | 170.9 | 6.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 500.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 292.0 | 6.92× faster |
| Arguments: unique options | 512 elements | 20,350.0 | 2,935.4 | 6.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,589.6 | 1,814.6 | 6.94× faster |
| ones like | 3 elements | 686.7 | 98.5 | 6.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,220.9 | 1,748.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,279.2 | 1,745.9 | 7.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 500.0 | 7.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,768.8 | 250.0 | 7.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 417.0 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 382.7 | 53.9 | 7.10× faster |
| squared length | 3 elements | 382.1 | 53.8 | 7.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 395.5 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.6 | 304.2 | 7.12× faster |
| isclose | 1,024 elements | 9,700.8 | 1,359.8 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,435.4 | 481.3 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,500.0 | 350.0 | 7.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.5 | 792.0 | 7.15× faster |
| Output reuse: logical or | 8 × 3, float64 | 939.6 | 131.3 | 7.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 708.0 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 708.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 458.0 | 7.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D vector squared length | pre-existing rows | 383.1 | 53.1 | 7.21× faster |
| argmin | 1,024 elements | 1,298.7 | 179.6 | 7.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,466.6 | 339.6 | 7.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 458.5 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 209.0 | 7.28× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.5 | 1,625.0 | 7.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.5 | 208.5 | 7.39× faster |
| linspace: dtype=float64 | 8 samples | 2,591.6 | 350.0 | 7.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,504.2 | 6,783.4 | 7.45× faster |
| linspace: dtype=int64 | 8 samples | 3,020.8 | 404.2 | 7.47× faster |
| outer | 3 elements | 1,074.2 | 143.3 | 7.50× faster |
| cumsum | 3 elements | 847.9 | 112.9 | 7.51× faster |
| allclose | 1,024 elements | 10,746.5 | 1,423.5 | 7.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,839.5 | 375.0 | 7.57× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.7 | 200.0 | 7.58× faster |
| ptp | 3 elements | 1,315.2 | 172.9 | 7.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,771.0 | 625.0 | 7.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.2 | 125.0 | 7.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,512.5 | 195.9 | 7.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.4 | 149.1 | 7.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 458.0 | 7.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,791.0 | 229.5 | 7.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,208.3 | 2,700.0 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,171.9 | 529.8 | 7.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 375.0 | 7.89× faster |
| random.uniform | 3 elements | 1,052.1 | 133.1 | 7.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,625.0 | 458.5 | 7.91× faster |
| Arguments: interp period | 8 elements | 5,518.7 | 695.8 | 7.93× faster |
| zeros like | 3 elements | 636.6 | 79.8 | 7.98× faster |
| isposinf | 1,024 elements | 1,491.2 | 186.9 | 7.98× faster |
| Output reuse: isneginf | 8 × 3, float64 | 833.3 | 104.1 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| squared distance | 3 elements | 624.9 | 77.6 | 8.05× faster |
| linspace: endpoint=False | 512 samples | 2,658.4 | 329.2 | 8.08× faster |
| 3D vector squared distance | pre-existing rows | 626.1 | 77.4 | 8.09× faster |
| outer | 1,024 elements | 8,657.3 | 1,069.8 | 8.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,375.0 | 416.0 | 8.11× faster |
| diagflat | 3 elements | 2,161.9 | 262.7 | 8.23× faster |
| prod | 3 elements | 842.3 | 102.1 | 8.25× faster |
| linspace: retstep=True | 512 samples | 2,873.0 | 347.9 | 8.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,437.5 | 416.0 | 8.26× faster |
| var | 1,024 elements | 5,173.3 | 625.2 | 8.27× faster |
| std | 1,024 elements | 5,431.2 | 654.0 | 8.30× faster |
| cross | 1,024 × 3 | 14,930.2 | 1,796.2 | 8.31× faster |
| linspace: dtype=bool | 8 samples | 2,791.7 | 335.4 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 623.6 | 74.9 | 8.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.9 | 116.7 | 8.34× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 500.0 | 8.35× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,152.1 | 137.5 | 8.38× faster |
| indices | 2 × 2 | 1,486.5 | 176.9 | 8.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,791.5 | 687.5 | 8.42× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 195.8 | 8.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,658.3 | 195.8 | 8.47× faster |
| cumprod | 3 elements | 807.8 | 95.3 | 8.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,481.3 | 645.9 | 8.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,750.0 | 1,375.0 | 8.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,917.0 | 458.0 | 8.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,248.0 | 145.9 | 8.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 375.0 | 8.55× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,454.2 | 283.3 | 8.66× faster |
| Output reuse: take | 512 × 3, float64 | 3,887.5 | 447.9 | 8.68× faster |
| isneginf | 3 elements | 801.7 | 91.0 | 8.81× faster |
| any | 3 elements | 1,108.5 | 125.6 | 8.83× faster |
| linspace: endpoint=False | 8 samples | 2,247.9 | 254.2 | 8.84× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,108.3 | 125.0 | 8.87× faster |
| interp.periodic | 3 elements | 5,311.9 | 586.0 | 9.06× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,241.7 | 2,220.9 | 9.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 250.0 | 9.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| amin | 3 elements | 822.1 | 89.4 | 9.20× faster |
| distance | 3 elements | 959.0 | 103.8 | 9.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,175.0 | 127.0 | 9.25× faster |
| 3D vector distance | pre-existing rows | 961.1 | 103.8 | 9.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 459.0 | 9.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 458.0 | 9.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,370.8 | 360.4 | 9.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,229.5 | 666.0 | 9.35× faster |
| amax | 3 elements | 821.6 | 87.0 | 9.44× faster |
| sum | 3 elements | 849.3 | 89.9 | 9.45× faster |
| 2D vector distance | pre-existing rows | 954.9 | 100.8 | 9.47× faster |
| linspace | 1,024 elements | 2,990.9 | 313.4 | 9.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.8 | 225.0 | 9.65× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,183.4 | 225.0 | 9.70× faster |
| clip | 3 elements | 1,153.6 | 118.1 | 9.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,542.0 | 666.0 | 9.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,167.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,187.5 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,250.0 | 625.0 | 10.00× faster |
| roll | 1,024 elements | 3,490.8 | 348.1 | 10.03× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,814.5 | 175.0 | 10.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,645.8 | 158.4 | 10.39× faster |
| Output reuse: mean | 8 × 3, float64 | 2,079.1 | 200.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,521.0 | 625.0 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.8 | 100.0 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,563.0 | 625.0 | 10.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.5 | 229.5 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,370.8 | 687.5 | 10.72× faster |
| all | 3 elements | 1,073.5 | 97.2 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 584.0 | 11.06× faster |
| linalg.norm | 3 elements | 686.3 | 61.7 | 11.12× faster |
| mean | 3 elements | 1,369.8 | 123.1 | 11.13× faster |
| 3D vector length (norm) | pre-existing rows | 691.1 | 61.7 | 11.20× faster |
| 2D vector length (norm) | pre-existing rows | 682.7 | 60.7 | 11.25× faster |
| isposinf | 3 elements | 1,025.4 | 91.0 | 11.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,670.9 | 1,277.0 | 11.49× faster |
| nansum | 3 elements, finite/NaN | 2,129.8 | 182.3 | 11.68× faster |
| any | 1,024 elements | 1,494.8 | 126.0 | 11.86× faster |
| random.randint | 3 elements | 2,204.8 | 185.6 | 11.88× faster |
| interp | 1,024 elements | 4,940.0 | 415.6 | 11.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 479.5 | 12.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.8 | 12.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,104.2 | 412.5 | 12.37× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,545.9 | 200.0 | 12.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,834.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.0 | 459.0 | 12.75× faster |
| unique: return counts | 8 elements | 4,387.5 | 343.8 | 12.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,896.0 | 458.5 | 12.86× faster |
| determinant | 3 × 3 | 1,443.5 | 110.6 | 13.05× faster |
| linalg.det | 3 × 3 | 1,445.6 | 110.6 | 13.07× faster |
| Output reuse: std | 8 × 3, float64 | 5,381.3 | 408.3 | 13.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,779.2 | 2,327.1 | 13.23× faster |
| roll | 3 elements | 3,303.1 | 248.5 | 13.29× faster |
| argwhere | 3 elements | 1,251.3 | 93.1 | 13.44× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,687.5 | 570.8 | 13.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,209.0 | 458.5 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.5 | 458.5 | 13.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.5 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,433.4 | 2,300.0 | 13.67× faster |
| tile | 3 elements | 1,607.3 | 116.7 | 13.77× faster |
| Arguments: unique equal nan | 8 elements | 4,341.6 | 312.5 | 13.89× faster |
| normalize | 3 elements | 1,085.8 | 77.2 | 14.06× faster |
| linspace | 3 elements | 2,291.7 | 161.7 | 14.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 375.0 | 14.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,875.0 | 131.3 | 14.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,375.0 | 375.0 | 14.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 167.0 | 14.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,950.1 | 2,327.1 | 14.59× faster |
| 3D vector normalization | pre-existing rows | 1,118.9 | 76.2 | 14.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 208.0 | 14.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,787.5 | 1,879.1 | 14.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,197.9 | 350.0 | 14.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,889.6 | 1,875.0 | 14.87× faster |
| 2D vector normalization | pre-existing rows | 1,116.8 | 75.0 | 14.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.0 | 354.5 | 15.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.0 | 333.0 | 15.14× faster |
| Arguments: unique options | 8 elements | 7,641.7 | 504.2 | 15.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,064.6 | 1,850.0 | 15.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,827.0 | 450.0 | 15.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 375.0 | 15.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,287.6 | 1,845.9 | 15.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,889.5 | 445.9 | 15.45× faster |
| Arguments: var correction | 8 × 3, float64 | 5,137.5 | 329.2 | 15.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,768.8 | 812.5 | 15.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,435.4 | 1,616.7 | 15.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,341.6 | 148.0 | 15.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,639.5 | 1,604.2 | 15.98× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 187.5 | 16.00× faster |
| nanmax | 3 elements, finite/NaN | 1,506.9 | 92.7 | 16.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,740.6 | 1,698.1 | 16.34× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,499.5 | 333.0 | 16.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,500.0 | 333.0 | 16.52× faster |
| nanmin | 3 elements, finite/NaN | 1,510.4 | 90.2 | 16.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,127.1 | 304.2 | 16.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,772.9 | 1,583.4 | 16.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,545.9 | 325.0 | 17.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 334.0 | 17.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,029.2 | 1,579.2 | 17.12× faster |
| random.seed | seed value | 1,510.6 | 87.9 | 17.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 292.0 | 17.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,410.4 | 304.2 | 17.79× faster |
| Arguments: std correction | 8 × 3, float64 | 5,466.6 | 304.1 | 17.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,537.5 | 712.5 | 19.00× faster |
| Array protocol: contains | 3 int64 elements | 960.3 | 50.5 | 19.02× faster |
| unique | 3 elements | 3,833.0 | 187.6 | 20.43× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,979.2 | 2,300.0 | 22.60× faster |
| unique | 1,024 elements | 13,606.7 | 522.5 | 26.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,941.7 | 583.4 | 27.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,850.6 | 1,302.3 | 29.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,114.6 | 604.2 | 29.98× faster |
| unique: axis=0, return index | 8 × 2 | 12,941.7 | 429.2 | 30.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,350.0 | 5,400.0 | 31.73× faster |
| unique: axis=0, return counts | 512 × 2 | 126,102.1 | 3,918.7 | 32.18× faster |
| unique: axis=0, return counts | 8 × 2 | 14,702.0 | 445.8 | 32.98× faster |
| isclose | 3 elements | 7,399.6 | 215.8 | 34.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,085.4 | 3,995.9 | 35.31× faster |
| std | 3 elements | 4,738.5 | 121.7 | 38.94× faster |
| unique: axis=0, return index | 512 × 2 | 133,520.8 | 3,379.2 | 39.51× faster |
| var | 3 elements | 4,423.5 | 92.7 | 47.72× faster |
| allclose | 3 elements | 8,272.9 | 122.1 | 67.76× faster |
| cross | 3 elements | 9,527.0 | 81.5 | 116.90× faster |
| 3D vector cross product | pre-existing rows | 9,562.9 | 80.7 | 118.50× faster |
| Array protocol: repr | 3 int64 elements | 10,009.6 | 81.5 | 122.82× faster |
| coplanar | 4 points | 11,692.3 | 49.0 | 238.62× faster |
| coplanar | 1,024 points | 695,379.0 | 1,083.1 | 642.03× faster |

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

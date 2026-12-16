# nvarray full benchmark (arm64, darwin)

**2026-12-16 08:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **3.35× faster** · Average nvarray vs NumPy: **5.03× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,893.7 | 3,981.3 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,752.9 | 2,808.3 | 1.02× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 9,827.1 | 9,929.2 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 58.5 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 58.7 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 3 elements | 58.8 | 58.8 | same speed |
| ascontiguousarray | 1,024 elements | 58.8 | 58.8 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 300.0 | 1.01× faster |
| Array method: reshape | 1,024 elements | 141.2 | 137.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 219.0 | 210.4 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,616.7 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 202.8 | 193.1 | 1.05× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,066.2 | 10,879.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,154.6 | 46,361.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,155.0 | 50,930.4 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,262.7 | 57,815.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 93.7 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.4 | 1,071.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,430.8 | 38,156.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 150.8 | 127.9 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 152.1 | 127.7 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Array method: reshape | 3 elements | 140.9 | 116.5 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.8 | 136.3 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,018.7 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.6 | 329.2 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 91.6 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,779.1 | 5,250.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| Array method: ravel | 3 elements | 95.9 | 74.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 95.9 | 74.0 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 17,000.0 | 1.30× faster |
| arcsinh | 1,024 elements | 7,261.9 | 5,585.2 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.5 | 102.5 | 1.30× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.9 | 8,162.5 | 1.31× faster |
| zeros | 1,024 elements | 242.8 | 185.4 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 577.1 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,347.8 | 11,300.0 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,362.5 | 11,300.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.8 | 1,075.7 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,645.8 | 11,366.6 | 1.38× faster |
| float64 | scalar 3 | 85.8 | 61.7 | 1.39× faster |
| float64 | scalar 1,024 | 86.3 | 61.7 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 5,291.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,017.5 | 1,414.8 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 729.5 | 500.0 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| nvarray | 1,024 elements | 238.5 | 161.2 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 5,167.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.6 | 212.5 | 1.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,145.5 | 1.49× faster |
| sqrt | 1,024 elements | 592.5 | 393.4 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 5,000.0 | 1.51× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 216.6 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.2 | 870.9 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 750.0 | 1.56× faster |
| empty | 1,024 elements | 142.0 | 91.2 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.3 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 667.0 | 1.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 6,125.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 198.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 218.8 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,895.5 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 200.0 | 1.58× faster |
| iterable | 3 elements | 93.5 | 59.0 | 1.58× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 212.5 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 195.8 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,762.5 | 2,356.2 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 312.5 | 1.60× faster |
| zeros | 3 elements | 123.3 | 77.0 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,718.8 | 2,945.9 | 1.60× faster |
| maximum | 1,024 elements | 496.5 | 309.4 | 1.60× faster |
| empty | 3 elements | 117.1 | 72.8 | 1.61× faster |
| iterable | 1,024 elements | 95.2 | 59.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,906.5 | 1,180.5 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.5 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,187.5 | 733.3 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| log | 1,024 elements | 3,250.0 | 2,002.7 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| minimum | 1,024 elements | 496.8 | 304.5 | 1.63× faster |
| nvarray | 3 elements | 122.8 | 74.6 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 354.5 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 433.3 | 262.5 | 1.65× faster |
| array | 3 elements | 222.1 | 134.1 | 1.66× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 195.9 | 1.66× faster |
| sqrt out | 512 elements | 429.1 | 258.4 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 258.3 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,756.2 | 2,845.9 | 1.67× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,233.4 | 1.69× faster |
| Array method: copy | 1,024 elements | 334.4 | 197.8 | 1.69× faster |
| log2 | 1,024 elements | 3,303.3 | 1,936.7 | 1.71× faster |
| Array method: flatten | 1,024 elements | 337.3 | 197.3 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 204.2 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 273.0 | 158.3 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 425.0 | 245.9 | 1.73× faster |
| ndim | 3 elements | 121.5 | 70.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| ndim | 1,024 elements | 121.7 | 70.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 141.5 | 81.2 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 141.9 | 81.2 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 333.5 | 1.75× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,243.7 | 2,987.5 | 1.76× faster |
| trunc | 3 elements | 236.3 | 134.6 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,625.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,044.1 | 1,722.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,604.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.5 | 375.0 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.8 | 250.0 | 1.78× faster |
| add | 1,024 elements | 455.1 | 254.6 | 1.79× faster |
| log10 | 1,024 elements | 3,576.5 | 1,999.8 | 1.79× faster |
| cos | 1,024 elements | 2,849.0 | 1,590.7 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,791.0 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,625.0 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,208.0 | 1.80× faster |
| isnan | 1,024 elements | 383.8 | 212.9 | 1.80× faster |
| concatenate | 1,024 elements | 679.8 | 376.9 | 1.80× faster |
| isinf | 1,024 elements | 382.3 | 211.7 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| multiply | 1,024 elements | 455.6 | 251.2 | 1.81× faster |
| subtract | 1,024 elements | 453.7 | 249.6 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 583.4 | 320.9 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,145.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,208.0 | 1.83× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.6 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 451.1 | 246.7 | 1.83× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 816.6 | 445.8 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| logical not | 1,024 elements | 635.9 | 347.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,769.5 | 1,509.5 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 672.9 | 366.7 | 1.84× faster |
| Output reuse: degrees | 8 × 3, float64 | 283.4 | 154.1 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 597.9 | 325.0 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 800.0 | 433.4 | 1.85× faster |
| Array method: copy | 3 elements | 167.4 | 90.6 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 804.1 | 433.4 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| Array method: flatten | 3 elements | 169.5 | 91.2 | 1.86× faster |
| fmax | 1,024 elements | 505.6 | 271.9 | 1.86× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 237.5 | 1.86× faster |
| mod | 3 elements | 269.2 | 144.7 | 1.86× faster |
| fmin | 1,024 elements | 505.0 | 271.0 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 443.7 | 237.5 | 1.87× faster |
| remainder | 3 elements | 268.2 | 143.2 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,500.0 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.7 | 433.3 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,520.5 | 1.88× faster |
| sin out | 8 elements | 268.7 | 141.6 | 1.90× faster |
| true divide | 1,024 elements | 482.5 | 253.6 | 1.90× faster |
| right shift | 1,024 elements | 490.9 | 257.8 | 1.90× faster |
| divide | 1,024 elements | 483.8 | 253.6 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.4 | 241.0 | 1.91× faster |
| fmin.different | 1,024 elements | 480.2 | 250.4 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,358.3 | 1.92× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.3 | 212.5 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| rint | 1,024 elements | 401.9 | 208.8 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,000.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,354.5 | 1.93× faster |
| fromiter | 3 elements | 347.5 | 180.0 | 1.93× faster |
| trunc | 1,024 elements | 407.7 | 211.0 | 1.93× faster |
| sinh | 1,024 elements | 3,495.8 | 1,803.3 | 1.94× faster |
| empty like | 3 elements | 177.5 | 91.5 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 291.7 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.8 | 525.0 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.9 | 432.1 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 445.9 | 229.1 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,620.8 | 2,366.6 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,792.0 | 1.95× faster |
| left shift | 1,024 elements | 463.1 | 237.1 | 1.95× faster |
| bitwise xor | 1,024 elements | 450.6 | 230.5 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 725.8 | 371.0 | 1.96× faster |
| operator.right shift | 1,024 elements | 500.8 | 255.6 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.1 | 166.7 | 1.96× faster |
| arcsinh | 3 elements | 250.6 | 127.7 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.5 | 1,645.4 | 1.96× faster |
| bitwise or | 1,024 elements | 453.7 | 230.7 | 1.97× faster |
| Output reuse: abs | 512 × 3, float64 | 468.7 | 237.5 | 1.97× faster |
| bitwise and | 1,024 elements | 456.2 | 230.8 | 1.98× faster |
| size | 3 elements | 146.5 | 73.8 | 1.99× faster |
| arccos | 1,024 elements | 4,173.3 | 2,096.8 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.8 | 3,118.7 | 1.99× faster |
| size | 1,024 elements | 146.7 | 73.5 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 6,375.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,791.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.5 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 287.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 395.5 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 5,916.5 | 2.01× faster |
| operator.left shift | 1,024 elements | 473.0 | 235.4 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 410.4 | 204.1 | 2.01× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.8 | 195.9 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.9 | 366.2 | 2.02× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.8 | 183.4 | 2.02× faster |
| fabs | 3 elements | 234.4 | 115.6 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,187.5 | 2.03× faster |
| copy | 1,024 elements | 444.4 | 218.5 | 2.03× faster |
| fmax | 3 elements | 265.6 | 130.2 | 2.04× faster |
| square | 1,024 elements | 406.5 | 199.2 | 2.04× faster |
| fmin | 3 elements | 266.5 | 130.4 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,617.9 | 791.5 | 2.04× faster |
| operator.xor | 1,024 elements | 465.9 | 227.9 | 2.04× faster |
| Output reuse: sum | 512 × 3, float64 | 4,268.7 | 2,087.5 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,612.1 | 788.1 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 439.6 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.0 | 228.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 431.1 | 209.7 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.1 | 227.3 | 2.06× faster |
| divmod | 1,024 elements | 5,212.0 | 2,528.2 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 262.5 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 408.5 | 197.9 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 405.8 | 196.5 | 2.07× faster |
| arange | 1,024 elements | 425.3 | 205.7 | 2.07× faster |
| arctan | 1,024 elements | 3,983.7 | 1,925.6 | 2.07× faster |
| arcsin | 3 elements | 240.0 | 116.0 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 431.6 | 208.4 | 2.07× faster |
| power | 1,024 elements | 7,678.7 | 3,696.8 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.2 | 2.08× faster |
| pow | 1,024 elements | 7,681.0 | 3,695.2 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.8 | 154.2 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 6,417.0 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 433.5 | 208.3 | 2.08× faster |
| deg2rad | 3 elements | 227.8 | 109.4 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 150.0 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 434.7 | 208.4 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 434.9 | 208.4 | 2.09× faster |
| Output reuse: subtract | 512 × 3, float64 | 591.7 | 283.3 | 2.09× faster |
| radians | 3 elements | 226.9 | 108.6 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.5 | 458.5 | 2.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 5,792.0 | 2.09× faster |
| arctan2 | 1,024 elements | 6,823.6 | 3,254.8 | 2.10× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 345.8 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| log1p | 3 elements | 242.3 | 115.4 | 2.10× faster |
| integer abs | 1,024 elements, int64 | 413.9 | 196.9 | 2.10× faster |
| frombuffer | 3 elements | 159.4 | 75.8 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 443.8 | 211.0 | 2.10× faster |
| frombuffer | 1,024 elements | 160.0 | 76.0 | 2.11× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 325.0 | 154.1 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 375.0 | 2.11× faster |
| Array method: astype | 3 elements | 211.2 | 100.1 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 414.4 | 196.3 | 2.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 2,770.9 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 2,595.9 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,770.5 | 4,625.0 | 2.11× faster |
| logical xor | 3 elements | 256.3 | 121.3 | 2.11× faster |
| divide | 3 elements | 250.9 | 118.7 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.1 | 250.0 | 2.12× faster |
| integer add | 1,024 elements, int64 | 452.3 | 213.7 | 2.12× faster |
| integer maximum | 1,024 elements, int64 | 506.1 | 238.8 | 2.12× faster |
| integer operator.absolute | 1,024 elements, int64 | 408.4 | 192.7 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 2,854.2 | 1,343.9 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.1 | 107.4 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 507.1 | 238.6 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,804.1 | 7,904.2 | 2.13× faster |
| floor divide | 3 elements | 274.0 | 128.8 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.8 | 162.5 | 2.13× faster |
| reshape | 1,024 elements | 409.4 | 192.3 | 2.13× faster |
| integer add | 3 elements, int64 | 256.7 | 120.4 | 2.13× faster |
| true divide | 3 elements | 250.7 | 117.5 | 2.13× faster |
| bitwise not | 1,024 elements | 401.2 | 187.9 | 2.14× faster |
| Output reuse: add | 512 × 3, float64 | 587.5 | 275.0 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.1 | 208.8 | 2.14× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 120.8 | 2.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,539.6 | 3,058.3 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 412.4 | 192.7 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 447.0 | 208.8 | 2.14× faster |
| invert | 1,024 elements | 402.0 | 187.6 | 2.14× faster |
| bitwise invert | 1,024 elements | 401.9 | 187.4 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,584.0 | 2.15× faster |
| Output reuse: multiply | 512 × 3, float64 | 591.7 | 275.0 | 2.15× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,292.0 | 2.15× faster |
| logical or | 3 elements | 260.0 | 120.8 | 2.15× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 416.0 | 2.15× faster |
| ceil | 1,024 elements | 403.3 | 187.3 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 449.7 | 208.7 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| log | 3 elements | 238.1 | 110.4 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.4 | 208.8 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.5 | 4,375.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,396.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 451.4 | 208.8 | 2.16× faster |
| floor | 1,024 elements | 405.1 | 187.3 | 2.16× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 200.0 | 2.17× faster |
| negative | 1,024 elements | 415.9 | 191.3 | 2.17× faster |
| Array method: max | 1,024 elements | 461.3 | 212.1 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,822.9 | 837.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,375.0 | 2.18× faster |
| arctan | 3 elements | 240.6 | 110.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| concatenate | 3 elements | 382.5 | 174.4 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 411.1 | 187.4 | 2.19× faster |
| sinh | 3 elements | 239.2 | 109.0 | 2.19× faster |
| Array method: min | 1,024 elements | 462.2 | 210.4 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.6 | 209.2 | 2.20× faster |
| abs | 1,024 elements | 412.2 | 187.5 | 2.20× faster |
| log10 | 3 elements | 238.3 | 108.3 | 2.20× faster |
| log2 | 3 elements | 237.9 | 108.1 | 2.20× faster |
| expm1 | 3 elements | 237.5 | 107.9 | 2.20× faster |
| log1p | 1,024 elements | 4,581.7 | 2,078.5 | 2.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.3 | 241.7 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 199.6 | 90.4 | 2.21× faster |
| absolute | 1,024 elements | 416.3 | 188.3 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.3 | 116.7 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 922.9 | 416.7 | 2.21× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| exp | 3 elements | 236.2 | 106.3 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 466.0 | 209.7 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| integer multiply | 3 elements, int64 | 256.5 | 115.4 | 2.22× faster |
| integer subtract | 3 elements, int64 | 254.4 | 114.4 | 2.22× faster |
| empty like | 1,024 elements | 206.2 | 92.7 | 2.22× faster |
| rint | 3 elements | 230.8 | 103.7 | 2.23× faster |
| fmin.different | 3 elements | 242.5 | 108.7 | 2.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,129.2 | 954.2 | 2.23× faster |
| random.rand | 1,024 elements | 3,756.7 | 1,683.1 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 179.2 | 2.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 375.0 | 2.23× faster |
| tan | 1,024 elements | 3,557.8 | 1,590.9 | 2.24× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 154.2 | 2.24× faster |
| copysign | 3 elements | 257.3 | 114.6 | 2.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,607.4 | 715.8 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 602.0 | 266.7 | 2.26× faster |
| operator.divmod | 3 elements | 613.0 | 271.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,291.0 | 2.26× faster |
| Array method: all | 1,024 elements | 1,054.2 | 466.3 | 2.26× faster |
| logical and | 1,024 elements | 1,053.9 | 465.1 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 411.6 | 181.6 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.5 | 126.3 | 2.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,012.5 | 445.8 | 2.27× faster |
| operator.floordiv | 1,024 elements | 1,619.9 | 713.1 | 2.27× faster |
| rad2deg | 3 elements | 227.3 | 99.6 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 437.5 | 2.29× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 116.6 | 2.29× faster |
| degrees | 3 elements | 227.7 | 99.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,112.5 | 5,727.1 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,125.0 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 268.7 | 116.7 | 2.30× faster |
| atleast 1d | 1,024 elements | 158.5 | 68.8 | 2.30× faster |
| Arguments: transpose axes | 8 × 3, float64 | 345.8 | 150.0 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,248.3 | 973.5 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,229.0 | 963.5 | 2.31× faster |
| integer divmod | 3 elements, int64 | 599.9 | 259.3 | 2.31× faster |
| atleast 1d | 3 elements | 158.7 | 68.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.5 | 3,875.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,979.5 | 3,875.0 | 2.32× faster |
| shape | 1,024 elements | 137.9 | 59.4 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| shape | 3 elements | 137.9 | 59.2 | 2.33× faster |
| integer pow | 3 elements, int64 | 255.7 | 109.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| integer power | 3 elements, int64 | 255.0 | 109.3 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| in-place power | 3 elements | 292.0 | 125.0 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,243.7 | 5,660.4 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,292.0 | 1,833.5 | 2.34× faster |
| arctan2 | 3 elements | 266.8 | 113.4 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 292.0 | 2.35× faster |
| vstack | 1,024 elements | 1,492.7 | 633.5 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.0 | 875.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 291.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,667.0 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,262.5 | 5,606.2 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.5 | 3,666.5 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,610.4 | 5,725.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,929.8 | 9,215.6 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,750.0 | 2.38× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 104.5 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 273.1 | 114.1 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,164.6 | 5,495.8 | 2.40× faster |
| signbit | 1,024 elements | 351.7 | 146.7 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| left shift | 3 elements | 253.0 | 105.0 | 2.41× faster |
| isfinite | 1,024 elements | 371.2 | 154.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 254.6 | 105.3 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 604.5 | 250.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,229.2 | 920.8 | 2.42× faster |
| normalize | 1,024 elements | 1,460.2 | 602.8 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 292.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.5 | 2.43× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 106.3 | 2.43× faster |
| right shift | 3 elements | 253.3 | 104.2 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 334.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 256.1 | 105.2 | 2.43× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 104.2 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.3 | 525.0 | 2.44× faster |
| copy | 3 elements | 279.2 | 114.2 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 375.0 | 2.45× faster |
| copysign | 1,024 elements | 701.9 | 286.7 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| maximum | 3 elements | 260.1 | 106.2 | 2.45× faster |
| Arguments: interp period | 512 elements | 9,443.8 | 3,852.1 | 2.45× faster |
| 3D vector component-wise division | pre-existing rows | 266.9 | 108.8 | 2.45× faster |
| hypot | 3 elements | 257.4 | 104.9 | 2.45× faster |
| minimum | 3 elements | 260.2 | 105.9 | 2.46× faster |
| Output reuse: isinf | 8 × 3, float64 | 256.2 | 104.2 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,104.5 | 854.5 | 2.46× faster |
| reshape | 3 elements | 420.2 | 170.6 | 2.46× faster |
| transpose | 16 × 64 | 239.2 | 97.1 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 270.5 | 2.47× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,460.4 | 591.7 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,804.2 | 5,583.3 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 264.6 | 106.9 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,062.5 | 429.1 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,917.0 | 2.48× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| Arguments: std correction | 512 × 3, float64 | 13,760.5 | 5,550.0 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,643.8 | 5,502.1 | 2.48× faster |
| transpose | 1 × 3 | 240.0 | 96.7 | 2.48× faster |
| integer operator.subtract | 3 elements, int64 | 269.6 | 108.6 | 2.48× faster |
| arccos | 3 elements | 233.7 | 94.1 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 270.9 | 109.0 | 2.49× faster |
| integer floor divide | 3 elements, int64 | 255.9 | 102.8 | 2.49× faster |
| column stack | 1,024 elements | 1,872.7 | 751.9 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| isnan | 3 elements | 233.8 | 93.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| square | 3 elements | 235.6 | 94.2 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 108.3 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 333.0 | 2.50× faster |
| cos | 3 elements | 234.3 | 93.6 | 2.50× faster |
| signbit | 3 elements | 226.3 | 90.4 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 166.5 | 2.50× faster |
| sin | 3 elements | 232.1 | 92.6 | 2.51× faster |
| tan | 3 elements | 233.5 | 93.1 | 2.51× faster |
| unravel index | 3 elements | 464.6 | 185.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,709.0 | 1,875.0 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 5,250.0 | 2.52× faster |
| squared distance | 1,024 elements | 968.3 | 384.8 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,166.5 | 2.52× faster |
| nonzero | 3 elements | 334.6 | 132.7 | 2.52× faster |
| integer remainder | 3 elements, int64 | 255.5 | 101.2 | 2.52× faster |
| unique: return counts | 512 elements | 7,523.0 | 2,979.1 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,437.5 | 568.7 | 2.53× faster |
| integer mod | 3 elements, int64 | 256.0 | 101.2 | 2.53× faster |
| count nonzero | 3 elements | 168.3 | 66.5 | 2.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 643.7 | 254.2 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 312.5 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,479.5 | 4,125.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 254.2 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,042.0 | 2,375.0 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 265.2 | 104.2 | 2.55× faster |
| atleast 2d | 1,024 elements | 303.1 | 119.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| isinf | 3 elements | 234.0 | 91.7 | 2.55× faster |
| logical and | 3 elements | 260.2 | 101.9 | 2.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| round.decimals | 1,024 elements | 2,006.7 | 784.4 | 2.56× faster |
| atleast 2d | 3 elements | 303.7 | 118.7 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 667.0 | 2.56× faster |
| Output reuse: mean | 512 × 3, float64 | 5,345.8 | 2,087.5 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,083.4 | 423.0 | 2.56× faster |
| around.decimals | 1,024 elements | 1,994.4 | 778.3 | 2.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,248.0 | 877.1 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 3,958.0 | 2.56× faster |
| sign | 3 elements | 233.8 | 91.2 | 2.56× faster |
| bitwise xor | 3 elements | 254.7 | 99.2 | 2.57× faster |
| isfinite | 3 elements | 235.0 | 91.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,166.0 | 3,958.0 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.3 | 227.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 643.7 | 250.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,979.5 | 3,479.5 | 2.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.4 | 100.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| sign | 1,024 elements | 976.8 | 375.9 | 2.60× faster |
| integer negative | 3 elements, int64 | 229.4 | 88.2 | 2.60× faster |
| isscalar | 3 elements | 469.8 | 180.6 | 2.60× faster |
| bitwise invert | 3 elements | 231.9 | 89.1 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,021.0 | 3,459.0 | 2.61× faster |
| isscalar | 1,024 elements | 469.2 | 179.8 | 2.61× faster |
| bitwise and | 3 elements | 259.4 | 99.3 | 2.61× faster |
| bincount | 3 elements | 240.6 | 92.1 | 2.61× faster |
| linalg.norm | 1,024 elements | 810.3 | 310.1 | 2.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 916.5 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 4,375.0 | 2.61× faster |
| integer abs | 3 elements, int64 | 231.5 | 88.5 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| bitwise or | 3 elements | 260.4 | 99.4 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,687.5 | 3,312.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,187.5 | 833.0 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 5,125.0 | 2.63× faster |
| bitwise not | 3 elements | 231.4 | 88.1 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 4,375.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 792.0 | 2.63× faster |
| invert | 3 elements | 231.5 | 87.9 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 604.5 | 229.5 | 2.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 91.7 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.5 | 2.64× faster |
| result type | 3 elements | 134.8 | 51.1 | 2.64× faster |
| result type | 1,024 elements | 134.8 | 51.1 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| operator.right shift | 3 elements | 266.2 | 100.8 | 2.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.1 | 266.6 | 2.64× faster |
| integer absolute | 3 elements, int64 | 233.0 | 88.2 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.5 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 770.5 | 291.5 | 2.64× faster |
| integer not equal | 3 elements, int64 | 258.5 | 97.7 | 2.65× faster |
| integer less | 3 elements, int64 | 257.2 | 96.9 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,646.0 | 3,250.0 | 2.66× faster |
| arcsin | 1,024 elements | 4,504.8 | 1,692.9 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,542.0 | 5,083.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.5 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 312.5 | 2.67× faster |
| unravel index | 1,024 elements | 1,885.8 | 706.9 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| not equal | 3 elements | 261.5 | 97.9 | 2.67× faster |
| searchsorted | 1,024 elements | 8,117.3 | 3,032.7 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,292.0 | 2.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 950.0 | 354.2 | 2.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 950.0 | 354.2 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,520.5 | 5,041.0 | 2.68× faster |
| operator.left shift | 3 elements | 268.4 | 100.0 | 2.68× faster |
| diag | 32 elements | 887.9 | 330.8 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 258.3 | 96.2 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,542.0 | 4,292.0 | 2.69× faster |
| integer less equal | 3 elements, int64 | 256.8 | 95.3 | 2.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| arange | 3 elements | 257.4 | 95.2 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.7 | 675.4 | 2.70× faster |
| integer power | 1,024 elements, int64 | 1,815.0 | 670.7 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,084.0 | 4,833.5 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 4,354.5 | 2.71× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.3 | 150.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| integer equal | 3 elements, int64 | 259.0 | 95.6 | 2.71× faster |
| less | 3 elements | 263.1 | 97.1 | 2.71× faster |
| greater equal | 3 elements | 260.7 | 96.2 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,816.6 | 670.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| integer greater | 3 elements, int64 | 257.8 | 95.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,770.5 | 4,334.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| positive | 3 elements | 230.5 | 84.8 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,604.5 | 958.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 229.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,167.0 | 4,833.5 | 2.72× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 96.6 | 2.73× faster |
| operator.floordiv | 3 elements | 268.7 | 98.5 | 2.73× faster |
| integer positive | 3 elements, int64 | 232.3 | 85.1 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,250.0 | 2.73× faster |
| sqrt | 3 elements | 225.0 | 82.3 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,835.2 | 670.9 | 2.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 792.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,835.7 | 669.9 | 2.74× faster |
| equal | 3 elements | 262.0 | 95.6 | 2.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,462.5 | 533.4 | 2.74× faster |
| greater | 3 elements | 260.9 | 95.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 167.0 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 575.6 | 209.2 | 2.75× faster |
| power | 3 elements | 271.9 | 98.8 | 2.75× faster |
| pow | 3 elements | 271.9 | 98.7 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.3 | 629.1 | 2.76× faster |
| less equal | 3 elements | 263.4 | 95.6 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,291.5 | 2.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 379.2 | 137.5 | 2.76× faster |
| flip | 3 elements | 268.5 | 97.3 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,250.0 | 2.77× faster |
| flip | 1,024 elements | 269.2 | 97.3 | 2.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.8 | 666.4 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,895.5 | 4,292.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,433.3 | 2.78× faster |
| vstack | 3 elements | 1,139.4 | 409.4 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 209.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 616.7 | 2.79× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 145.9 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| around.decimals | 3 elements | 1,451.3 | 517.3 | 2.81× faster |
| negative | 3 elements | 231.7 | 82.4 | 2.81× faster |
| Array method: astype | 1,024 elements | 648.7 | 230.4 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 352.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| column stack | 3 elements | 1,082.3 | 383.8 | 2.82× faster |
| stack | 1,024 elements | 1,576.0 | 558.5 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 708.0 | 2.82× faster |
| round.decimals | 3 elements | 1,447.1 | 511.7 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 271.8 | 96.1 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 271.8 | 96.1 | 2.83× faster |
| ix  | 1,024 elements | 1,299.3 | 458.9 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.6 | 314.6 | 2.83× faster |
| abs | 3 elements | 239.3 | 84.4 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,085.5 | 735.5 | 2.84× faster |
| diagonal | 1 × 3 | 405.2 | 142.9 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| diagonal | 32 × 32 | 406.5 | 143.3 | 2.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 295.8 | 104.2 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.5 | 1,041.0 | 2.84× faster |
| operator.xor | 3 elements | 270.7 | 95.2 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 272.8 | 95.8 | 2.85× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 233.3 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 709.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 273.1 | 95.8 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| absolute | 3 elements | 239.2 | 83.8 | 2.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,554.1 | 543.8 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,209.0 | 2.86× faster |
| integer operator.greater | 3 elements, int64 | 273.2 | 95.5 | 2.86× faster |
| bool | scalar 3 | 162.3 | 56.7 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 274.4 | 95.8 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 145.5 | 2.87× faster |
| floor divide | 1,024 elements | 5,145.1 | 1,792.6 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 240.6 | 83.6 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.5 | 750.0 | 2.89× faster |
| integer operator.negative | 3 elements, int64 | 241.6 | 83.6 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.9 | 95.1 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 239.9 | 82.9 | 2.89× faster |
| bool | scalar 1,024 | 162.7 | 56.2 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.8 | 95.6 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,270.5 | 4,583.0 | 2.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 604.5 | 208.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,312.5 | 4,584.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,225.0 | 420.9 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| matmul | 1,024 elements | 659.6 | 226.0 | 2.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,106.2 | 2,777.1 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 792.0 | 2.92× faster |
| ix  | 3 elements | 1,287.9 | 441.0 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| squeeze | 1 × 3 | 194.6 | 66.5 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,427.1 | 487.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 4,625.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,937.5 | 4,416.5 | 2.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 618.7 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,958.0 | 4,417.0 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 709.0 | 2.94× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| logical not | 3 elements | 236.4 | 80.3 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,625.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 792.0 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,187.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.5 | 791.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 244.7 | 82.8 | 2.96× faster |
| ceil | 3 elements | 232.1 | 78.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 4,458.0 | 2.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 962.5 | 325.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,096.3 | 1,719.8 | 2.96× faster |
| dot | 1,024 elements | 504.4 | 170.2 | 2.96× faster |
| integer operator.positive | 3 elements, int64 | 244.2 | 82.4 | 2.96× faster |
| Array method: max | 3 elements | 368.0 | 124.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 243.3 | 81.9 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 243.9 | 82.1 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 4,458.0 | 2.97× faster |
| fliplr | 1,024 elements | 228.1 | 76.7 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| add | 3 elements | 258.6 | 86.7 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 81.8 | 2.99× faster |
| 3D vector unary plus | pre-existing rows | 245.7 | 82.1 | 2.99× faster |
| floor | 3 elements | 231.7 | 77.4 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 792.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,833.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.0 | 3.00× faster |
| array | 1,024 elements | 20,045.6 | 6,679.2 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| fliplr | 3 elements | 230.4 | 76.7 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 983.3 | 327.1 | 3.01× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| determinant | 32 × 32 | 4,840.4 | 1,607.6 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,618.7 | 537.5 | 3.01× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,054.1 | 350.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,848.9 | 1,607.8 | 3.02× faster |
| Array method: prod | 3 elements | 431.5 | 142.7 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 812.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,166.5 | 3.03× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 133.4 | 3.03× faster |
| diag | 3 elements | 643.3 | 211.7 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,735.4 | 1,558.3 | 3.04× faster |
| diff | 1,024 elements | 1,324.4 | 434.8 | 3.05× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 537.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.5 | 3,145.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| Array method: min | 3 elements | 369.3 | 121.0 | 3.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 133.4 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 133.3 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| array equiv | 3 elements | 922.1 | 300.4 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 818.7 | 266.7 | 3.07× faster |
| variable-count repeat | 8 elements, float64, reversed | 895.5 | 291.5 | 3.07× faster |
| broadcast arrays | 1,024 elements | 748.5 | 243.1 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 500.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,312.5 | 750.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.5 | 3.09× faster |
| eye | 32 × 32 | 966.0 | 312.9 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| broadcast arrays | 3 elements | 748.5 | 242.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,664.5 | 537.5 | 3.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 787.5 | 254.2 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 241.7 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 208.0 | 3.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 208.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,209.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| hstack | 1,024 elements | 1,125.1 | 361.3 | 3.11× faster |
| inner | 1,024 elements | 614.2 | 196.9 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 500.0 | 3.12× faster |
| random.rand | 3 elements | 343.5 | 109.8 | 3.13× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 235.4 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.5 | 1,458.0 | 3.14× faster |
| distance | 1,024 elements | 1,301.8 | 413.9 | 3.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 145.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.4 | 304.1 | 3.15× faster |
| sort | 3 elements, non-monotonic | 519.4 | 164.8 | 3.15× faster |
| not equal | 1,024 elements | 665.0 | 210.8 | 3.15× faster |
| hypot | 1,024 elements | 2,275.2 | 719.6 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 319.6 | 101.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 683.3 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.6 | 700.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,525.0 | 1,112.5 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,520.8 | 2,370.8 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| less | 1,024 elements | 666.7 | 209.7 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 250.0 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 4,187.5 | 3.19× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| greater equal | 1,024 elements | 666.0 | 208.4 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 937.5 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 683.3 | 3.20× faster |
| less equal | 1,024 elements | 667.2 | 208.4 | 3.20× faster |
| greater | 1,024 elements | 666.9 | 208.3 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 833.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 208.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,145.5 | 2,854.5 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,292.0 | 4,145.5 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| equal | 1,024 elements | 668.6 | 208.4 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 792.0 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.5 | 1,000.0 | 3.21× faster |
| multiply | 3 elements | 258.5 | 80.5 | 3.21× faster |
| frombuffer.offset | 3 elements | 325.2 | 101.2 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| logical xor | 1,024 elements | 965.8 | 300.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.5 | 958.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| flatnonzero | 3 elements | 584.0 | 181.2 | 3.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,356.2 | 1,970.8 | 3.23× faster |
| subtract | 3 elements | 256.5 | 79.5 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,008.3 | 312.5 | 3.23× faster |
| 3D vector negation | pre-existing rows | 245.9 | 76.2 | 3.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,677.1 | 829.2 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 1,020.8 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 983.4 | 304.2 | 3.23× faster |
| moveaxis | 1 × 3 | 1,549.6 | 477.1 | 3.25× faster |
| 2D vector negation | pre-existing rows | 245.6 | 75.6 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 3,500.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,000.0 | 3.25× faster |
| squared length | 1,024 elements | 522.0 | 160.2 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 3,500.0 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 625.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 370.8 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 979.5 | 3.28× faster |
| cumprod | 1,024 elements | 4,474.7 | 1,365.7 | 3.28× faster |
| moveaxis | 16 × 64 | 1,562.9 | 476.7 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,570.9 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,020.5 | 3,958.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 709.0 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,479.5 | 3,479.5 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.5 | 3.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 667.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 792.0 | 3.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,604.0 | 3,500.0 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 854.5 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 917.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,169.8 | 4,265.8 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.5 | 3.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.0 | 3.33× faster |
| positive | 1,024 elements | 630.7 | 189.6 | 3.33× faster |
| all | 1,024 elements | 1,449.0 | 435.3 | 3.33× faster |
| array equiv | 1,024 elements | 1,382.1 | 415.2 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.5 | 1,833.0 | 3.33× faster |
| count nonzero | 1,024 elements | 514.0 | 154.2 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,141.7 | 341.7 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 958.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.5 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 3,542.0 | 3.35× faster |
| Arguments: take wrap | 8 × 3, float64 | 768.7 | 229.1 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,666.0 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,208.3 | 654.2 | 3.38× faster |
| intp | scalar 3 | 188.3 | 55.6 | 3.39× faster |
| Arguments: astype dtype | 512 × 3, float64 | 862.5 | 254.2 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,131.3 | 333.4 | 3.39× faster |
| operator.matmul | 1,024 elements | 665.4 | 196.0 | 3.39× faster |
| rollaxis | 16 × 64 | 387.7 | 114.2 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 345.9 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,645.5 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,766.7 | 1,400.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 3,458.5 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,937.5 | 3,500.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.5 | 1,667.0 | 3.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,625.0 | 3.41× faster |
| rollaxis | 1 × 3 | 390.4 | 114.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| int64 | scalar 3 | 188.5 | 55.0 | 3.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,625.0 | 3.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,312.5 | 3.43× faster |
| int64 | scalar 1,024 | 188.1 | 54.8 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 3,458.0 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,587.5 | 2,500.0 | 3.44× faster |
| full | 1,024 elements | 626.9 | 182.5 | 3.44× faster |
| Output reuse: stack | 8 × 3, float64 | 1,495.8 | 435.4 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 958.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,729.5 | 1,667.0 | 3.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 370.9 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,742.5 | 506.7 | 3.44× faster |
| intp | scalar 1,024 | 188.5 | 54.8 | 3.44× faster |
| trace | 32 × 32 | 689.6 | 200.4 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.5 | 1,792.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 520.5 | 3.44× faster |
| logical or | 1,024 elements | 1,052.7 | 305.3 | 3.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 977.1 | 283.3 | 3.45× faster |
| eye | 2 × 2 | 666.2 | 193.1 | 3.45× faster |
| diff | 3 elements | 1,111.3 | 322.1 | 3.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,000.0 | 3.46× faster |
| array equal | 3 elements | 779.0 | 225.2 | 3.46× faster |
| 3D vector addition | pre-existing rows | 276.4 | 79.9 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 709.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 708.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,083.5 | 1,750.0 | 3.48× faster |
| vecdot | 1,024 elements | 629.8 | 181.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,895.5 | 2,834.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| 2D vector addition | pre-existing rows | 275.2 | 78.5 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 208.0 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 208.0 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 943.7 | 268.7 | 3.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 875.0 | 3.52× faster |
| Array method: any | 3 elements | 719.2 | 204.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,625.0 | 3.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,333.0 | 1,792.0 | 3.53× faster |
| divmod | 3 elements | 610.7 | 172.7 | 3.54× faster |
| Arguments: index tuple | 8 × 3, float64 | 929.2 | 262.5 | 3.54× faster |
| Array protocol: iter | 3 int64 elements | 426.1 | 120.3 | 3.54× faster |
| 3D vector subtraction | pre-existing rows | 271.0 | 76.3 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,361.2 | 1,787.9 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,625.0 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.5 | 917.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 584.0 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 979.5 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.5 | 583.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.0 | 500.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.5 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 76.7 | 3.59× faster |
| where | 1,024 elements | 1,046.5 | 291.2 | 3.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 1,042.0 | 3.60× faster |
| 2D vector subtraction | pre-existing rows | 270.0 | 75.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 520.5 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.0 | 1,792.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.9 | 1,308.3 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| full like | 1,024 elements | 731.3 | 202.1 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.5 | 1,583.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,160.4 | 1,977.1 | 3.62× faster |
| array equal | 1,024 elements | 1,239.0 | 341.9 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,792.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 958.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 791.0 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,562.5 | 429.2 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 622.9 | 170.9 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,770.5 | 1,583.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 834.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 2,375.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.5 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 833.0 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 833.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,829.2 | 500.0 | 3.66× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 170.8 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,235.4 | 1,977.1 | 3.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 125.0 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,158.4 | 6,589.6 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,750.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.0 | 74.6 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,625.0 | 1,800.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,583.5 | 3.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,193.7 | 6,548.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 417.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 541.0 | 3.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 833.5 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,395.5 | 1,458.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,479.5 | 1,750.0 | 3.70× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 208.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 584.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 804.1 | 216.7 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 583.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| trace | 1 × 3 | 684.8 | 184.0 | 3.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 604.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,437.5 | 1,459.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,021.0 | 542.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,542.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| isneginf | 1,024 elements | 1,161.9 | 310.6 | 3.74× faster |
| identity | 32 × 32 | 1,199.2 | 320.4 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.5 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,425.0 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,354.1 | 1,425.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,764.6 | 6,581.3 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 216.7 | 3.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.8 | 450.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,458.0 | 3.77× faster |
| Output reuse: greater | 8 × 3, float64 | 425.0 | 112.5 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 584.0 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 417.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| repeat | 1,024 elements | 1,279.0 | 336.7 | 3.80× faster |
| stack | 3 elements | 1,230.0 | 323.6 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 208.0 | 3.80× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,827.1 | 6,522.9 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,395.5 | 1,417.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 959.0 | 250.0 | 3.84× faster |
| take | 3 elements | 592.5 | 154.4 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,370.9 | 6,608.4 | 3.84× faster |
| ones | 1,024 elements | 703.3 | 183.1 | 3.84× faster |
| Output reuse: equal | 8 × 3, float64 | 416.6 | 108.4 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.4 | 134.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,541.0 | 917.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.6 | 131.4 | 3.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 245.9 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 645.5 | 167.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 916.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,479.5 | 3.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,627.1 | 6,585.4 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.8 | 134.2 | 3.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,512.5 | 6,547.9 | 3.90× faster |
| Output reuse: prod | 512 × 3, float64 | 3,848.0 | 987.5 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.9 | 134.7 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| expand dims | 1,024 elements | 911.9 | 233.3 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.5 | 1,584.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| round | 1,024 elements | 765.2 | 194.8 | 3.93× faster |
| around | 1,024 elements | 798.3 | 203.1 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,835.4 | 6,562.5 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,166.5 | 2,834.0 | 3.94× faster |
| expand dims | 3 elements | 923.7 | 234.4 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,562.5 | 3.95× faster |
| ravel multi index | 3 elements | 600.2 | 151.9 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| integer true divide | 3 elements, int64 | 531.7 | 134.5 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,187.5 | 1,562.5 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,541.7 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.9 | 136.2 | 3.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.8 | 132.7 | 3.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.9 | 113.8 | 3.99× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,612.5 | 404.2 | 3.99× faster |
| integer divide | 3 elements, int64 | 537.2 | 134.4 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.5 | 792.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,167.0 | 1,042.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.5 | 166.0 | 4.02× faster |
| broadcast shapes | 3 elements | 746.9 | 186.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.5 | 130.1 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.5 | 1,333.0 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 408.4 | 4.05× faster |
| broadcast shapes | 1,024 elements | 754.6 | 186.3 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.5 | 135.4 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.8 | 127.6 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.6 | 134.3 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| in-place mod | 1,024 elements | 2,041.0 | 500.0 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.5 | 125.6 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.9 | 128.1 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,677.0 | 408.4 | 4.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 114.6 | 4.11× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 231.2 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.8 | 187.5 | 4.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 541.5 | 4.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 114.6 | 4.13× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 229.2 | 4.14× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 229.2 | 4.14× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 229.2 | 4.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| fromiter | 1,024 elements | 11,783.3 | 2,838.5 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| argmax | 1,024 elements | 1,295.6 | 311.9 | 4.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.4 | 131.3 | 4.16× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,312.5 | 795.9 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 633.3 | 152.1 | 4.16× faster |
| in-place right shift | 3 elements | 520.5 | 125.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.3 | 129.8 | 4.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 834.0 | 4.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,133.3 | 270.9 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 209.0 | 4.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,191.7 | 760.5 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.6 | 130.2 | 4.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,145.8 | 272.9 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,437.5 | 1,292.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,411.7 | 1,046.9 | 4.21× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.5 | 127.2 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 487.5 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,851.7 | 4,698.7 | 4.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 708.5 | 4.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 191.7 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Array method: sum | 3 elements | 376.5 | 88.6 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 800.0 | 187.5 | 4.27× faster |
| ptp | 1,024 elements | 1,471.5 | 344.8 | 4.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,770.5 | 2,520.5 | 4.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 491.7 | 4.28× faster |
| Array method: mean | 1,024 elements | 1,382.3 | 322.7 | 4.28× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| identity | 2 × 2 | 891.0 | 207.5 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,256.3 | 758.3 | 4.29× faster |
| array split | 1,024 elements | 3,485.4 | 808.3 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 501.0 | 116.0 | 4.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 791.0 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.0 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 125.0 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,408.4 | 325.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,333.0 | 1,458.0 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.8 | 4,623.5 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,271.0 | 292.0 | 4.35× faster |
| meshgrid | two 3-element vectors | 5,849.8 | 1,340.6 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.5 | 334.0 | 4.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.5 | 2,541.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.5 | 4.37× faster |
| integer operator.true divide | 3 elements, int64 | 548.0 | 125.2 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,042.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.3 | 475.0 | 4.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 792.0 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.5 | 4.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| interp | 3 elements | 500.2 | 113.3 | 4.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 541.5 | 4.42× faster |
| split | 1,024 elements | 3,836.9 | 865.2 | 4.43× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,883.3 | 1,100.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 708.5 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 542.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 625.0 | 4.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 709.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,042.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 834.0 | 4.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 834.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 1,042.0 | 4.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 834.0 | 4.52× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,277.1 | 945.8 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 312.5 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 542.0 | 4.54× faster |
| array split | 3 elements | 3,020.2 | 662.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 666.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.5 | 500.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,021.0 | 875.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 1,042.0 | 4.60× faster |
| prod | 1,024 elements | 2,147.9 | 466.5 | 4.60× faster |
| broadcast to | 1,024 elements | 1,401.9 | 304.4 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 875.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,312.5 | 500.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 584.0 | 4.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 875.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| indices | 32 × 32 | 2,063.5 | 444.2 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.2 | 458.3 | 4.65× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,316.7 | 283.4 | 4.65× faster |
| split | 3 elements | 3,338.1 | 718.1 | 4.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,020.5 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,802.1 | 1,458.4 | 4.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 312.5 | 4.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| broadcast to | 3 elements | 1,411.5 | 302.1 | 4.67× faster |
| ones like | 1,024 elements | 854.8 | 182.9 | 4.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,292.0 | 917.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.0 | 333.0 | 4.69× faster |
| matmul | 3 elements | 511.9 | 109.1 | 4.69× faster |
| where | 3 elements | 520.9 | 110.9 | 4.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,566.7 | 545.8 | 4.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 917.0 | 4.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 450.0 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector addition | existing row, tuple as right operand | 452.0 | 95.7 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.9 | 92.9 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| full | 3 elements | 471.7 | 99.8 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.0 | 542.0 | 4.73× faster |
| bincount | 1,024 elements | 1,558.5 | 329.6 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 625.0 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 167.0 | 4.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 729.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 334.0 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 583.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 583.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.6 | 94.5 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,260.4 | 475.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.5 | 92.6 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.5 | 458.0 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.2 | 93.5 | 4.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 917.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.5 | 750.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,050.0 | 6,854.2 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,209.0 | 458.0 | 4.82× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 160.5 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 500.0 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.8 | 325.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| full like | 3 elements | 574.8 | 118.8 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.0 | 93.6 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 584.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 474.1 | 97.7 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 583.0 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.9 | 95.0 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.2 | 97.3 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,541.5 | 2,167.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 625.0 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 453.5 | 93.2 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.1 | 92.7 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| zeros like | 1,024 elements | 815.2 | 167.4 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.7 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.7 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,939.6 | 1,008.4 | 4.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.4 | 97.2 | 4.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 709.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.2 | 95.9 | 4.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.7 | 94.4 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 125.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 581.3 | 4.95× faster |
| vecdot | 3 elements | 476.3 | 96.3 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 479.5 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 579.2 | 4.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 812.5 | 4.97× faster |
| sum | 1,024 elements | 1,049.6 | 210.9 | 4.98× faster |
| 3D vector addition | existing row, tuple as left operand | 476.9 | 95.6 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.5 | 917.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,354.5 | 270.5 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.3 | 94.7 | 5.01× faster |
| remainder | 1,024 elements | 5,195.1 | 1,036.9 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 750.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 500.0 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 916.5 | 5.05× faster |
| mod | 1,024 elements | 5,239.7 | 1,036.7 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,825.0 | 558.3 | 5.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,860.4 | 5,889.6 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 583.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 500.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| repeat | 3 elements | 568.3 | 111.5 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 583.0 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,771.0 | 542.0 | 5.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.5 | 916.5 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,916.0 | 1,937.5 | 5.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 542.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,275.0 | 441.7 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 541.0 | 5.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 541.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 500.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.5 | 500.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 1,937.5 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 495.0 | 95.5 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 562.5 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,812.5 | 542.0 | 5.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 520.5 | 5.20× faster |
| amax | 1,024 elements | 913.3 | 175.4 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,464.6 | 856.3 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 458.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| amin | 1,024 elements | 916.8 | 175.1 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 875.0 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,620.9 | 5,839.6 | 5.24× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,843.8 | 350.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.5 | 458.5 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| clip | 1,024 elements | 1,882.9 | 355.9 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,679.1 | 316.7 | 5.30× faster |
| nonzero | 1,024 elements | 2,384.2 | 448.7 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,631.2 | 494.8 | 5.32× faster |
| integer divide | 1,024 elements, int64 | 1,578.3 | 296.3 | 5.33× faster |
| integer true divide | 1,024 elements, int64 | 1,578.3 | 296.2 | 5.33× faster |
| 2D vector cross product | pre-existing rows | 304.4 | 57.1 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 812.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.0 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,145.5 | 584.0 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 541.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 270.5 | 5.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,145.5 | 583.0 | 5.40× faster |
| Output reuse: stack | 512 × 3, float64 | 6,208.3 | 1,148.0 | 5.41× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,533.3 | 283.3 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| Array method: any | 1,024 elements | 1,115.2 | 205.8 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,000.0 | 5.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 541.0 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 792.0 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,529.1 | 279.2 | 5.48× faster |
| Array method: all | 3 elements | 645.2 | 117.8 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| random.randint | 1,024 elements | 8,419.0 | 1,532.7 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 292.0 | 5.49× faster |
| zeros like: dtype=bool | 8 elements | 710.4 | 129.2 | 5.50× faster |
| interp.unordered | 1,024 elements | 51,919.2 | 9,441.3 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 137.5 | 5.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 129.2 | 5.55× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,596.7 | 287.5 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,610.2 | 649.8 | 5.56× faster |
| linspace: dtype=float64 | 512 samples | 2,964.6 | 533.3 | 5.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,552.1 | 279.1 | 5.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,735.5 | 491.7 | 5.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,304.2 | 770.8 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 708.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 417.0 | 5.59× faster |
| Output reuse: amin | 512 × 3, float64 | 6,639.5 | 1,183.4 | 5.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 709.0 | 5.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 429.2 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| rad2deg | 1,024 elements | 1,270.1 | 223.3 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,854.5 | 5.71× faster |
| argmax | 3 elements | 604.2 | 105.8 | 5.71× faster |
| radians | 1,024 elements | 1,270.0 | 221.3 | 5.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,731.3 | 650.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,270.2 | 220.5 | 5.76× faster |
| tile | 1,024 elements | 1,867.5 | 324.0 | 5.76× faster |
| degrees | 1,024 elements | 1,270.5 | 219.2 | 5.80× faster |
| Array method: mean | 3 elements | 1,184.0 | 204.2 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 520.5 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.0 | 583.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,745.1 | 637.5 | 5.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,187.5 | 541.0 | 5.89× faster |
| argmin | 3 elements | 610.6 | 103.5 | 5.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,187.0 | 708.0 | 5.91× faster |
| unique: return index | 512 elements | 13,487.5 | 2,279.2 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 542.0 | 5.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,733.4 | 291.7 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,220.8 | 1,212.5 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 402.1 | 5.96× faster |
| searchsorted | 3 elements | 570.6 | 95.6 | 5.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 584.0 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,208.3 | 366.7 | 6.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 500.0 | 6.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,183.3 | 195.8 | 6.04× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 291.7 | 6.06× faster |
| around | 3 elements | 618.8 | 102.1 | 6.06× faster |
| operator.matmul | 3 elements | 513.3 | 84.6 | 6.07× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 364.6 | 6.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,241.6 | 204.2 | 6.08× faster |
| fabs | 1,024 elements | 1,286.2 | 211.5 | 6.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 479.5 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| inner | 3 elements | 470.2 | 76.9 | 6.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,562.5 | 416.7 | 6.15× faster |
| hstack | 3 elements | 829.4 | 134.6 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.1 | 154.2 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,333.3 | 533.4 | 6.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,604.0 | 416.5 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 229.5 | 6.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,887.5 | 1,575.0 | 6.28× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.2 | 183.4 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 713.7 | 112.9 | 6.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,020.5 | 792.0 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,137.5 | 179.1 | 6.35× faster |
| Output reuse: amax | 8 × 3, float64 | 1,220.8 | 191.7 | 6.37× faster |
| mean | 1,024 elements | 1,556.0 | 243.3 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.5 | 6.40× faster |
| linspace: dtype=int64 | 512 samples | 3,762.5 | 587.5 | 6.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,525.0 | 1,325.0 | 6.43× faster |
| 3D vector dot product | pre-existing rows | 362.8 | 56.2 | 6.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 542.0 | 6.46× faster |
| dot | 3 elements | 362.9 | 56.1 | 6.47× faster |
| diagflat | 32 elements | 2,450.4 | 378.8 | 6.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,521.0 | 542.0 | 6.50× faster |
| Output reuse: take | 8 × 3, float64 | 1,029.1 | 158.3 | 6.50× faster |
| 2D vector dot product | pre-existing rows | 362.4 | 55.4 | 6.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 541.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,729.5 | 416.0 | 6.56× faster |
| unique: return index | 8 elements | 2,600.0 | 395.8 | 6.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,781.3 | 1,179.2 | 6.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 845.9 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 416.5 | 6.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,227.1 | 783.3 | 6.67× faster |
| ones | 3 elements | 540.3 | 80.9 | 6.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,396.0 | 208.0 | 6.71× faster |
| round | 3 elements | 584.2 | 87.0 | 6.71× faster |
| Arguments: unique options | 512 elements | 20,208.4 | 2,979.2 | 6.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.3 | 137.5 | 6.79× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 170.8 | 6.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 658.3 | 6.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,168.8 | 170.8 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.2 | 179.2 | 6.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 943.8 | 137.5 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.5 | 458.0 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,152.1 | 166.6 | 6.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.5 | 500.0 | 6.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,618.8 | 1,820.8 | 6.93× faster |
| ones like | 3 elements | 690.8 | 99.6 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 417.0 | 6.94× faster |
| take | 1,024 elements | 2,897.1 | 416.5 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,521.0 | 791.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,260.4 | 1,745.8 | 7.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,333.3 | 1,750.0 | 7.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 416.5 | 7.05× faster |
| squared length | 3 elements | 380.6 | 53.9 | 7.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 941.7 | 133.3 | 7.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,604.0 | 792.0 | 7.08× faster |
| 3D vector squared length | pre-existing rows | 381.8 | 53.9 | 7.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,438.0 | 625.0 | 7.10× faster |
| isclose | 1,024 elements | 9,669.8 | 1,361.0 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 3,362.5 | 470.8 | 7.14× faster |
| 2D vector squared length | pre-existing rows | 380.6 | 53.2 | 7.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.5 | 250.0 | 7.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 250.0 | 7.17× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,183.3 | 304.2 | 7.18× faster |
| argmin | 1,024 elements | 1,295.8 | 179.8 | 7.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,477.1 | 343.7 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.0 | 1,604.5 | 7.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 479.5 | 7.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 270.5 | 7.39× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,475.0 | 6,825.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 250.0 | 7.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 333.3 | 7.43× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,733.4 | 233.4 | 7.43× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,825.0 | 379.2 | 7.45× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,462.5 | 195.8 | 7.47× faster |
| linspace: dtype=float64 | 8 samples | 2,543.8 | 339.6 | 7.49× faster |
| allclose | 1,024 elements | 10,686.5 | 1,425.6 | 7.50× faster |
| linspace: dtype=int64 | 8 samples | 2,970.8 | 395.8 | 7.51× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,856.3 | 1,579.2 | 7.51× faster |
| cumsum | 3 elements | 844.4 | 111.9 | 7.55× faster |
| ptp | 3 elements | 1,281.5 | 169.2 | 7.57× faster |
| outer | 3 elements | 1,086.5 | 143.3 | 7.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,920.9 | 2,737.5 | 7.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| Arguments: interp period | 8 elements | 5,375.0 | 691.7 | 7.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 209.0 | 7.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,161.5 | 149.1 | 7.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 417.0 | 7.79× faster |
| nansum | 1,024 elements, finite/NaN | 4,149.4 | 530.8 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 104.2 | 7.82× faster |
| isposinf | 1,024 elements | 1,480.0 | 188.7 | 7.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 120.9 | 7.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 417.0 | 7.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,579.1 | 200.0 | 7.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,625.0 | 459.0 | 7.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,118.7 | 141.6 | 7.90× faster |
| squared distance | 3 elements | 621.0 | 78.6 | 7.90× faster |
| random.uniform | 3 elements | 1,060.0 | 133.1 | 7.96× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 167.0 | 7.99× faster |
| 3D vector squared distance | pre-existing rows | 624.8 | 78.0 | 8.01× faster |
| outer | 1,024 elements | 8,643.7 | 1,068.3 | 8.09× faster |
| zeros like | 3 elements | 638.2 | 78.8 | 8.10× faster |
| var | 1,024 elements | 5,119.8 | 627.7 | 8.16× faster |
| linspace: endpoint=False | 512 samples | 2,618.8 | 320.9 | 8.16× faster |
| linspace: retstep=True | 512 samples | 2,800.0 | 341.6 | 8.20× faster |
| std | 1,024 elements | 5,360.0 | 653.3 | 8.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 991.6 | 120.8 | 8.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| 2D vector squared distance | pre-existing rows | 620.8 | 75.3 | 8.24× faster |
| prod | 3 elements | 844.6 | 102.3 | 8.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.7 | 504.1 | 8.27× faster |
| cross | 1,024 × 3 | 14,858.1 | 1,788.9 | 8.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.5 | 395.5 | 8.32× faster |
| diagflat | 3 elements | 2,170.0 | 260.6 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,631.3 | 195.8 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,631.3 | 195.8 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| cumprod | 3 elements | 814.5 | 97.0 | 8.40× faster |
| linspace: dtype=bool | 8 samples | 2,737.5 | 325.0 | 8.42× faster |
| indices | 2 × 2 | 1,488.5 | 176.5 | 8.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,233.3 | 145.9 | 8.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.0 | 667.0 | 8.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 645.9 | 8.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,792.0 | 1,375.0 | 8.58× faster |
| isneginf | 3 elements | 793.8 | 91.9 | 8.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,906.3 | 452.1 | 8.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 250.0 | 8.67× faster |
| linspace: retstep=True | 8 samples | 2,387.5 | 275.0 | 8.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 167.0 | 8.73× faster |
| any | 3 elements | 1,102.7 | 126.0 | 8.75× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 125.0 | 8.77× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.5 | 8.79× faster |
| 3D vector distance | pre-existing rows | 948.6 | 106.5 | 8.91× faster |
| distance | 3 elements | 950.6 | 106.4 | 8.93× faster |
| linspace: endpoint=False | 8 samples | 2,200.0 | 245.9 | 8.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 209.0 | 9.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,270.5 | 250.0 | 9.08× faster |
| interp.periodic | 3 elements | 5,196.0 | 571.2 | 9.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 458.0 | 9.10× faster |
| 2D vector distance | pre-existing rows | 946.0 | 103.4 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,429.1 | 2,220.8 | 9.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 458.0 | 9.28× faster |
| sum | 3 elements | 853.9 | 91.1 | 9.37× faster |
| linspace | 1,024 elements | 2,948.5 | 314.3 | 9.38× faster |
| amax | 3 elements | 817.3 | 86.7 | 9.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,327.1 | 350.0 | 9.51× faster |
| amin | 3 elements | 816.8 | 85.5 | 9.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,227.1 | 127.0 | 9.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,181.2 | 225.0 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 625.0 | 9.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 225.0 | 9.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 625.0 | 9.77× faster |
| clip | 3 elements | 1,156.5 | 118.1 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.5 | 625.0 | 9.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 104.1 | 10.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,675.0 | 166.6 | 10.05× faster |
| roll | 1,024 elements | 3,480.6 | 345.4 | 10.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.5 | 625.0 | 10.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.5 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 625.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,679.1 | 160.5 | 10.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,812.5 | 173.0 | 10.48× faster |
| Output reuse: mean | 8 × 3, float64 | 2,124.9 | 200.0 | 10.62× faster |
| linalg.norm | 3 elements | 669.8 | 61.7 | 10.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,335.5 | 670.9 | 10.93× faster |
| isposinf | 3 elements | 1,007.3 | 92.1 | 10.94× faster |
| 3D vector length (norm) | pre-existing rows | 677.3 | 61.7 | 10.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 209.0 | 11.06× faster |
| mean | 3 elements | 1,359.8 | 122.1 | 11.14× faster |
| 2D vector length (norm) | pre-existing rows | 676.2 | 60.7 | 11.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,082.7 | 180.8 | 11.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 500.0 | 11.67× faster |
| random.randint | 3 elements | 2,173.5 | 185.4 | 11.72× faster |
| any | 1,024 elements | 1,484.6 | 126.2 | 11.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,918.8 | 1,262.5 | 11.82× faster |
| interp | 1,024 elements | 4,868.3 | 407.5 | 11.95× faster |
| Output reuse: var | 8 × 3, float64 | 5,037.5 | 412.5 | 12.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,477.1 | 120.8 | 12.23× faster |
| all | 3 elements | 1,042.2 | 85.1 | 12.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 250.0 | 12.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 459.0 | 12.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| unique: return counts | 8 elements | 4,433.3 | 345.9 | 12.82× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,579.2 | 200.0 | 12.90× faster |
| determinant | 3 × 3 | 1,431.5 | 111.0 | 12.90× faster |
| linalg.det | 3 × 3 | 1,434.2 | 111.0 | 12.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,316.7 | 408.3 | 13.02× faster |
| roll | 3 elements | 3,255.4 | 249.8 | 13.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,841.7 | 2,325.0 | 13.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.5 | 250.0 | 13.33× faster |
| argwhere | 3 elements | 1,247.6 | 93.2 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 459.0 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 459.0 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,656.2 | 566.7 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,475.0 | 2,300.0 | 13.68× faster |
| linspace | 3 elements | 2,258.1 | 161.8 | 13.96× faster |
| tile | 3 elements | 1,619.6 | 115.6 | 14.01× faster |
| normalize | 3 elements | 1,071.6 | 76.4 | 14.03× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.3 | 14.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.0 | 14.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 167.0 | 14.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.5 | 375.0 | 14.22× faster |
| Arguments: unique equal nan | 8 elements | 4,360.5 | 304.2 | 14.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,114.6 | 354.1 | 14.44× faster |
| 3D vector normalization | pre-existing rows | 1,109.3 | 76.5 | 14.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,945.8 | 2,327.0 | 14.59× faster |
| 2D vector normalization | pre-existing rows | 1,108.7 | 75.0 | 14.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,084.0 | 208.0 | 14.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 333.0 | 15.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,747.9 | 445.9 | 15.13× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,750.0 | 445.8 | 15.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 354.5 | 15.16× faster |
| Arguments: var correction | 8 × 3, float64 | 5,048.0 | 329.2 | 15.33× faster |
| Arguments: unique options | 8 elements | 7,606.3 | 495.8 | 15.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,941.6 | 816.6 | 15.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,312.5 | 209.0 | 15.85× faster |
| nanmin | 3 elements, finite/NaN | 1,512.5 | 94.6 | 15.99× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,339.5 | 145.9 | 16.03× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,452.1 | 1,710.5 | 16.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,754.2 | 1,708.3 | 16.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,459.0 | 333.0 | 16.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,758.4 | 1,685.5 | 16.47× faster |
| nanmax | 3 elements, finite/NaN | 1,519.6 | 91.5 | 16.61× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,346.9 | 1,639.4 | 16.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,437.5 | 325.0 | 16.73× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,266.7 | 1,687.5 | 16.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,056.2 | 300.0 | 16.85× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,959.0 | 292.0 | 16.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,687.0 | 333.0 | 17.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 334.0 | 17.09× faster |
| random.seed | seed value | 1,511.3 | 87.9 | 17.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 334.0 | 17.22× faster |
| Arguments: std correction | 8 × 3, float64 | 5,377.1 | 304.2 | 17.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,527.1 | 1,441.7 | 17.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,702.0 | 1,441.7 | 17.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 208.0 | 17.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,508.3 | 302.1 | 18.23× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,822.9 | 1,412.5 | 18.99× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,900.0 | 1,412.5 | 19.04× faster |
| Array protocol: contains | 3 int64 elements | 968.1 | 50.5 | 19.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,450.0 | 689.6 | 19.50× faster |
| unique | 3 elements | 3,708.0 | 182.2 | 20.35× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,920.9 | 2,300.0 | 22.57× faster |
| unique | 1,024 elements | 13,570.0 | 521.7 | 26.01× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,041.7 | 600.0 | 26.74× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,204.6 | 1,299.6 | 28.63× faster |
| unique: axis=0, return index | 8 × 2 | 13,060.4 | 431.2 | 30.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,133.3 | 595.9 | 30.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,133.3 | 5,414.6 | 31.79× faster |
| unique: axis=0, return counts | 512 × 2 | 125,837.5 | 3,933.4 | 31.99× faster |
| unique: axis=0, return counts | 8 × 2 | 14,812.5 | 445.9 | 33.22× faster |
| isclose | 3 elements | 7,367.3 | 214.6 | 34.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,454.2 | 4,000.0 | 35.36× faster |
| std | 3 elements | 4,664.2 | 121.5 | 38.39× faster |
| unique: axis=0, return index | 512 × 2 | 133,747.9 | 3,385.4 | 39.51× faster |
| var | 3 elements | 4,399.0 | 95.0 | 46.31× faster |
| allclose | 3 elements | 8,289.2 | 122.7 | 67.56× faster |
| cross | 3 elements | 9,522.2 | 81.8 | 116.41× faster |
| 3D vector cross product | pre-existing rows | 9,430.0 | 80.8 | 116.71× faster |
| Array protocol: repr | 3 int64 elements | 9,955.8 | 81.5 | 122.16× faster |
| coplanar | 4 points | 11,744.6 | 49.4 | 237.74× faster |
| coplanar | 1,024 points | 693,974.2 | 1,082.7 | 640.97× faster |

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

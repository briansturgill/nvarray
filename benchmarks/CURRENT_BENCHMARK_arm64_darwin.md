# nvarray full benchmark (arm64, darwin)

**2026-12-16 09:07 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **3.35× faster** · Average nvarray vs NumPy: **5.06× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,751.5 | 2,800.8 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 308.3 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 58.8 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.7 | 3,983.4 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,022.9 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,835.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 218.5 | 209.7 | 1.04× faster |
| Array method: reshape | 1,024 elements | 142.0 | 135.8 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 206.3 | 192.9 | 1.07× faster |
| Array method: tolist | 3 elements | 110.7 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,062.9 | 10,879.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,579.4 | 46,695.8 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,736.9 | 58,816.3 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,225.3 | 1,076.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,619.0 | 51,314.4 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,931.5 | 38,565.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.7 | 129.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 151.7 | 127.5 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 110.4 | 91.7 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: reshape | 3 elements | 142.1 | 114.7 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.8 | 136.7 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,275.0 | 5,006.2 | 1.25× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 105.8 | 1.27× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,316.7 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,766.7 | 5,250.0 | 1.29× faster |
| arcsinh | 1,024 elements | 7,266.5 | 5,584.2 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 16,916.0 | 1.31× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 937.5 | 708.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 575.0 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,770.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 234.2 | 175.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 95.9 | 71.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 95.9 | 71.5 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,462.4 | 1,076.0 | 1.36× faster |
| float64 | scalar 1,024 | 86.5 | 63.5 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,518.8 | 11,300.0 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,591.7 | 11,297.9 | 1.38× faster |
| float64 | scalar 3 | 86.3 | 62.5 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,772.9 | 11,360.4 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,291.0 | 5,167.0 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 218.8 | 1.45× faster |
| nvarray | 1,024 elements | 232.3 | 160.1 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.6 | 216.6 | 1.46× faster |
| Output reuse: log10 | 8 × 3, float64 | 322.9 | 220.8 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,044.2 | 1,391.7 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,500.0 | 5,084.0 | 1.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 4,917.0 | 1.50× faster |
| sqrt | 1,024 elements | 591.1 | 393.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.6 | 208.3 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.5 | 1,125.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.5 | 220.8 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 204.1 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 225.0 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,350.0 | 870.9 | 1.55× faster |
| iterable | 1,024 elements | 92.5 | 59.6 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 750.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| iterable | 3 elements | 92.5 | 59.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 292.0 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,604.5 | 4,833.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 6,083.0 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 1,888.1 | 1,188.0 | 1.59× faster |
| maximum | 1,024 elements | 494.4 | 309.7 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,354.2 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,706.3 | 2,937.5 | 1.60× faster |
| empty | 1,024 elements | 143.0 | 88.9 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,084.0 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,792.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 709.0 | 437.5 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.5 | 334.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,189.5 | 733.4 | 1.62× faster |
| log | 1,024 elements | 3,249.0 | 2,000.6 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| minimum | 1,024 elements | 495.2 | 304.8 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 333.0 | 1.63× faster |
| nvarray | 3 elements | 122.2 | 75.1 | 1.63× faster |
| zeros | 3 elements | 122.2 | 75.1 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| empty | 3 elements | 116.8 | 71.1 | 1.64× faster |
| array | 3 elements | 221.9 | 134.0 | 1.66× faster |
| sqrt out | 512 elements | 422.9 | 254.2 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,841.7 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 208.3 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 262.5 | 1.68× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 5,333.0 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,772.9 | 2,233.3 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 541.0 | 1.70× faster |
| log2 | 1,024 elements | 3,302.9 | 1,937.3 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 141.0 | 82.7 | 1.70× faster |
| ndim | 3 elements | 119.8 | 70.2 | 1.71× faster |
| ndim | 1,024 elements | 120.2 | 70.4 | 1.71× faster |
| Array method: copy | 1,024 elements | 337.0 | 197.2 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 141.5 | 82.5 | 1.72× faster |
| Array method: flatten | 1,024 elements | 336.9 | 195.9 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 250.0 | 1.73× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 252.1 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,041.6 | 1,742.6 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 333.0 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.1 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,583.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.2 | 158.3 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,937.5 | 1.77× faster |
| trunc | 3 elements | 239.0 | 134.8 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 577.1 | 325.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| log10 | 1,024 elements | 3,574.6 | 2,000.6 | 1.79× faster |
| cos | 1,024 elements | 2,847.9 | 1,590.2 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| isnan | 1,024 elements | 388.5 | 215.8 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| isinf | 1,024 elements | 388.5 | 215.6 | 1.80× faster |
| add | 1,024 elements | 455.7 | 252.8 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,542.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 241.7 | 1.81× faster |
| multiply | 1,024 elements | 453.4 | 249.8 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,187.5 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 447.3 | 246.0 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,250.0 | 5,083.0 | 1.82× faster |
| subtract | 1,024 elements | 455.0 | 248.9 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 370.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,770.2 | 1,508.7 | 1.84× faster |
| logical not | 1,024 elements | 638.6 | 347.1 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.7 | 320.9 | 1.84× faster |
| concatenate | 1,024 elements | 709.6 | 384.8 | 1.84× faster |
| Output reuse: floor | 512 × 3, float64 | 445.8 | 241.7 | 1.84× faster |
| Array method: copy | 3 elements | 168.5 | 91.1 | 1.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,146.0 | 5,479.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,167.0 | 1.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,208.5 | 5,500.0 | 1.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,520.5 | 5,667.0 | 1.86× faster |
| Output reuse: invert | 512 × 3, int64 | 433.4 | 233.3 | 1.86× faster |
| mod | 3 elements | 267.7 | 143.1 | 1.87× faster |
| remainder | 3 elements | 268.6 | 143.3 | 1.87× faster |
| Array method: flatten | 3 elements | 169.7 | 90.5 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 235.4 | 1.88× faster |
| fromiter | 3 elements | 347.9 | 184.8 | 1.88× faster |
| right shift | 1,024 elements | 487.4 | 257.6 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 162.5 | 1.90× faster |
| divide | 1,024 elements | 481.9 | 253.3 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.9 | 242.1 | 1.91× faster |
| Output reuse: negative | 512 × 3, float64 | 445.9 | 233.4 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,167.0 | 1.91× faster |
| true divide | 1,024 elements | 484.4 | 253.4 | 1.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,187.5 | 6,375.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 429.2 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 827.1 | 431.2 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 156.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,125.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 295.8 | 1.93× faster |
| rint | 1,024 elements | 401.9 | 207.5 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,495.6 | 1,802.7 | 1.94× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,854.5 | 6,104.5 | 1.94× faster |
| left shift | 1,024 elements | 460.5 | 237.1 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 533.3 | 1.95× faster |
| bitwise and | 1,024 elements | 449.1 | 230.6 | 1.95× faster |
| bitwise xor | 1,024 elements | 449.2 | 230.1 | 1.95× faster |
| bitwise or | 1,024 elements | 450.0 | 230.5 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.1 | 2,408.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.1 | 431.6 | 1.95× faster |
| size | 3 elements | 144.2 | 73.7 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 724.1 | 370.0 | 1.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,792.0 | 5,000.0 | 1.96× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,645.5 | 5,937.5 | 1.96× faster |
| size | 1,024 elements | 144.8 | 73.8 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| operator.right shift | 1,024 elements | 501.7 | 255.5 | 1.96× faster |
| expm1 | 1,024 elements | 3,234.6 | 1,644.4 | 1.97× faster |
| trunc | 1,024 elements | 409.8 | 208.3 | 1.97× faster |
| empty like | 3 elements | 179.8 | 91.0 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,479.5 | 6,312.5 | 1.98× faster |
| arccos | 1,024 elements | 4,171.4 | 2,096.5 | 1.99× faster |
| Arguments: fromiter count | 8 Python integers | 448.0 | 225.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.5 | 459.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.8 | 3,112.5 | 2.00× faster |
| arcsinh | 3 elements | 253.3 | 126.7 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| operator.left shift | 1,024 elements | 472.8 | 235.2 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,200.0 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 738.7 | 365.2 | 2.02× faster |
| square | 1,024 elements | 409.4 | 201.7 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.9 | 281.2 | 2.03× faster |
| operator.xor | 1,024 elements | 465.0 | 228.8 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.7 | 228.5 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| fabs | 3 elements | 238.3 | 116.7 | 2.04× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 183.4 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.1 | 258.3 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 162.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 316.6 | 154.2 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 408.3 | 198.5 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 437.5 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,627.3 | 790.2 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.1 | 226.3 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 266.7 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,629.6 | 790.0 | 2.06× faster |
| arctan | 1,024 elements | 3,982.7 | 1,925.6 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 432.0 | 208.8 | 2.07× faster |
| deg2rad | 3 elements | 225.8 | 109.1 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.8 | 2,820.9 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.3 | 2,645.8 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,709.0 | 2.07× faster |
| power | 1,024 elements | 7,676.5 | 3,698.2 | 2.08× faster |
| pow | 1,024 elements | 7,675.6 | 3,696.7 | 2.08× faster |
| integer less | 1,024 elements, int64 | 431.9 | 207.8 | 2.08× faster |
| reshape | 1,024 elements | 403.3 | 194.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 200.0 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 406.4 | 195.1 | 2.08× faster |
| frombuffer | 3 elements | 160.2 | 76.9 | 2.08× faster |
| arcsin | 3 elements | 242.7 | 116.5 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 6,416.5 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 433.3 | 207.8 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.8 | 107.3 | 2.09× faster |
| invert | 1,024 elements | 406.5 | 194.7 | 2.09× faster |
| divmod | 1,024 elements | 5,247.7 | 2,511.5 | 2.09× faster |
| logical xor | 3 elements | 256.3 | 122.5 | 2.09× faster |
| copy | 1,024 elements | 448.3 | 214.2 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 436.0 | 207.9 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 436.1 | 207.8 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| frombuffer | 1,024 elements | 160.4 | 76.2 | 2.10× faster |
| radians | 3 elements | 228.7 | 108.6 | 2.11× faster |
| integer add | 1,024 elements, int64 | 449.2 | 213.2 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 2,864.6 | 1,359.4 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 402.6 | 191.0 | 2.11× faster |
| arctan2 | 1,024 elements | 6,862.2 | 3,251.8 | 2.11× faster |
| sqrt out | 8 elements | 237.5 | 112.5 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| sin out | 512 elements | 1,770.9 | 837.5 | 2.11× faster |
| integer maximum | 1,024 elements, int64 | 506.0 | 239.2 | 2.12× faster |
| divide | 3 elements | 248.8 | 117.5 | 2.12× faster |
| arange | 1,024 elements | 425.2 | 200.3 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 401.2 | 188.9 | 2.12× faster |
| Array method: astype | 3 elements | 212.2 | 99.9 | 2.12× faster |
| logical or | 3 elements | 260.3 | 122.4 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 508.3 | 238.9 | 2.13× faster |
| floor divide | 3 elements | 273.8 | 128.6 | 2.13× faster |
| bitwise not | 1,024 elements | 406.6 | 190.8 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 444.4 | 208.3 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,206.2 | 1,970.9 | 2.13× faster |
| integer add | 3 elements, int64 | 255.7 | 119.7 | 2.14× faster |
| true divide | 3 elements | 251.4 | 117.6 | 2.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,791.6 | 837.5 | 2.14× faster |
| bitwise invert | 1,024 elements | 410.3 | 191.5 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 741.6 | 345.8 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,333.0 | 2.14× faster |
| ceil | 1,024 elements | 402.9 | 187.8 | 2.15× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 279.1 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 447.0 | 207.7 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 245.8 | 2.15× faster |
| floor | 1,024 elements | 405.9 | 188.5 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.2 | 207.6 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,708.0 | 4,500.0 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 448.2 | 207.6 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,645.5 | 4,459.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 125.0 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 345.9 | 2.17× faster |
| rint | 3 elements | 232.9 | 107.3 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,187.5 | 7,916.7 | 2.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 412.9 | 189.7 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.1 | 207.7 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,354.5 | 4,291.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,354.5 | 4,291.0 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.9 | 207.7 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.5 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,052.1 | 2.18× faster |
| log1p | 3 elements | 243.5 | 111.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,334.0 | 2.19× faster |
| concatenate | 3 elements | 400.4 | 182.7 | 2.19× faster |
| fmax | 1,024 elements | 509.4 | 232.3 | 2.19× faster |
| abs | 1,024 elements | 415.9 | 189.6 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.1 | 150.0 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.1 | 275.0 | 2.20× faster |
| fmin | 1,024 elements | 509.0 | 231.7 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 275.0 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 954.2 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 416.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| Array method: min | 1,024 elements | 464.1 | 210.5 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.4 | 208.1 | 2.21× faster |
| log1p | 1,024 elements | 4,583.3 | 2,075.8 | 2.21× faster |
| Array method: max | 1,024 elements | 463.9 | 210.1 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 179.2 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.7 | 127.3 | 2.21× faster |
| expm1 | 3 elements | 241.7 | 109.2 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.4 | 116.7 | 2.21× faster |
| arctan | 3 elements | 242.7 | 109.6 | 2.21× faster |
| log2 | 3 elements | 241.0 | 108.8 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 770.5 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 266.7 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 465.7 | 209.9 | 2.22× faster |
| integer multiply | 3 elements, int64 | 256.4 | 115.5 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| log10 | 3 elements | 241.3 | 108.5 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 421.0 | 189.2 | 2.23× faster |
| sinh | 3 elements | 241.5 | 108.5 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 90.6 | 2.23× faster |
| absolute | 1,024 elements | 412.2 | 185.0 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 415.0 | 186.1 | 2.23× faster |
| integer subtract | 3 elements, int64 | 254.4 | 114.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,765.6 | 1,686.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,334.0 | 2.23× faster |
| tan | 1,024 elements | 3,558.3 | 1,590.3 | 2.24× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 366.7 | 2.24× faster |
| operator.divmod | 3 elements | 610.7 | 272.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,292.0 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 447.9 | 2.24× faster |
| degrees | 3 elements | 225.4 | 100.4 | 2.25× faster |
| atleast 1d | 3 elements | 161.9 | 72.1 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| exp | 3 elements | 238.7 | 106.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| log | 3 elements | 241.7 | 107.3 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 408.3 | 2.26× faster |
| negative | 1,024 elements | 429.3 | 190.1 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,941.7 | 5,712.5 | 2.27× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 154.2 | 2.27× faster |
| shape | 3 elements | 134.4 | 59.2 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.5 | 2.27× faster |
| where(condition): 2d | 8 × 2 | 435.4 | 191.7 | 2.27× faster |
| logical and | 1,024 elements | 1,060.5 | 466.9 | 2.27× faster |
| integer floor divide | 1,024 elements, int64 | 1,607.2 | 707.3 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,833.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,292.0 | 2.27× faster |
| Output reuse: square | 8 × 3, float64 | 256.2 | 112.5 | 2.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 292.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 161.5 | 70.8 | 2.28× faster |
| copysign | 3 elements | 260.4 | 113.7 | 2.29× faster |
| rad2deg | 3 elements | 229.1 | 100.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| shape | 1,024 elements | 135.4 | 59.0 | 2.29× faster |
| Array method: all | 1,024 elements | 1,073.5 | 466.8 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,246.0 | 975.5 | 2.30× faster |
| fmin.different | 1,024 elements | 484.0 | 210.2 | 2.30× faster |
| integer divmod | 1,024 elements, int64 | 2,228.2 | 967.1 | 2.30× faster |
| operator.floordiv | 1,024 elements | 1,607.9 | 696.6 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 771.0 | 333.0 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 420.5 | 181.4 | 2.32× faster |
| vstack | 1,024 elements | 1,497.5 | 645.8 | 2.32× faster |
| empty like | 1,024 elements | 212.7 | 91.7 | 2.32× faster |
| integer divmod | 3 elements, int64 | 600.9 | 259.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,812.5 | 2.32× faster |
| Arguments: var correction | 512 × 3, float64 | 12,989.5 | 5,593.8 | 2.32× faster |
| integer power | 3 elements, int64 | 256.6 | 110.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,075.0 | 5,606.3 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,448.0 | 5,731.2 | 2.35× faster |
| integer pow | 3 elements, int64 | 257.0 | 109.2 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,875.0 | 3,770.5 | 2.35× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,972.9 | 5,495.8 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| arctan2 | 3 elements | 265.7 | 112.1 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,896.0 | 3,750.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 273.6 | 115.1 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 437.5 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.4 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,958.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.0 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| isfinite | 1,024 elements | 377.1 | 157.3 | 2.40× faster |
| signbit | 1,024 elements | 357.7 | 149.2 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,125.0 | 9,222.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,395.8 | 579.1 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,542.0 | 3,541.0 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,562.5 | 3,542.0 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,464.5 | 5,566.6 | 2.42× faster |
| Output reuse: rint | 8 × 3, float64 | 252.1 | 104.2 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,218.8 | 916.7 | 2.42× faster |
| Output reuse: signbit | 8 × 3, float64 | 252.1 | 104.1 | 2.42× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,458.3 | 5,552.1 | 2.42× faster |
| integer maximum | 3 elements, int64 | 254.6 | 105.0 | 2.42× faster |
| copy | 3 elements | 280.0 | 115.4 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 292.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,585.5 | 5,583.4 | 2.43× faster |
| left shift | 3 elements | 254.8 | 104.7 | 2.43× faster |
| reshape | 3 elements | 419.0 | 172.1 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,666.0 | 1,916.0 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| right shift | 3 elements | 254.0 | 104.1 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 104.1 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.5 | 375.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 375.0 | 2.45× faster |
| normalize | 1,024 elements | 1,469.2 | 600.5 | 2.45× faster |
| minimum | 3 elements | 258.1 | 105.4 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| copysign | 1,024 elements | 704.8 | 287.5 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 514.6 | 2.45× faster |
| unravel index | 3 elements | 465.6 | 189.6 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 256.2 | 104.2 | 2.46× faster |
| integer minimum | 3 elements, int64 | 257.5 | 104.4 | 2.47× faster |
| transpose | 16 × 64 | 238.5 | 96.5 | 2.47× faster |
| transpose | 1 × 3 | 238.1 | 96.3 | 2.47× faster |
| maximum | 3 elements | 259.3 | 104.8 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 257.5 | 104.0 | 2.48× faster |
| square | 3 elements | 239.0 | 96.5 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 267.1 | 107.8 | 2.48× faster |
| arccos | 3 elements | 234.4 | 94.6 | 2.48× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,410.4 | 3,787.5 | 2.48× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 102.1 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 268.9 | 107.7 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 834.0 | 2.50× faster |
| logical and | 3 elements | 259.8 | 104.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 292.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| integer operator.multiply | 3 elements, int64 | 272.9 | 109.1 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 265.3 | 105.9 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 291.0 | 2.51× faster |
| around.decimals | 1,024 elements | 1,960.6 | 781.7 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,958.5 | 5,166.5 | 2.51× faster |
| cos | 3 elements | 234.1 | 93.3 | 2.51× faster |
| column stack | 1,024 elements | 1,890.8 | 753.1 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 895.5 | 2.51× faster |
| hypot | 3 elements | 258.2 | 102.5 | 2.52× faster |
| unique: return counts | 512 elements | 7,506.3 | 2,979.1 | 2.52× faster |
| round.decimals | 1,024 elements | 1,968.8 | 780.8 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 958.0 | 2.52× faster |
| bincount | 3 elements | 236.0 | 93.1 | 2.53× faster |
| tan | 3 elements | 234.9 | 92.6 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 265.0 | 104.4 | 2.54× faster |
| integer mod | 3 elements, int64 | 256.7 | 101.0 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,231.3 | 877.0 | 2.54× faster |
| integer remainder | 3 elements, int64 | 257.1 | 101.0 | 2.55× faster |
| count nonzero | 3 elements | 167.5 | 65.8 | 2.55× faster |
| signbit | 3 elements | 234.0 | 91.9 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,354.5 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 833.0 | 2.55× faster |
| isnan | 3 elements | 240.6 | 94.2 | 2.55× faster |
| nonzero | 3 elements | 339.0 | 132.5 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 667.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 667.0 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| sin | 3 elements | 234.3 | 91.2 | 2.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 647.9 | 252.1 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| squared distance | 1,024 elements | 985.3 | 382.6 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 4,417.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,464.6 | 568.7 | 2.58× faster |
| sign | 3 elements | 235.8 | 91.5 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| isinf | 3 elements | 240.6 | 93.3 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,395.5 | 4,417.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.6 | 229.1 | 2.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 250.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| atleast 2d | 3 elements | 308.5 | 119.4 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.8 | 2.58× faster |
| atleast 2d | 1,024 elements | 309.2 | 119.6 | 2.59× faster |
| isfinite | 3 elements | 242.1 | 93.5 | 2.59× faster |
| bitwise xor | 3 elements | 255.2 | 98.3 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,250.0 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| integer abs | 3 elements, int64 | 229.6 | 88.3 | 2.60× faster |
| sign | 1,024 elements | 976.6 | 375.5 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.0 | 4,020.5 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,062.5 | 792.0 | 2.60× faster |
| diag | 32 elements | 889.0 | 341.2 | 2.61× faster |
| bitwise and | 3 elements | 256.3 | 98.3 | 2.61× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 266.7 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 4,375.0 | 2.61× faster |
| bitwise not | 3 elements | 232.7 | 89.1 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,375.0 | 4,354.5 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.5 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,209.0 | 2.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,208.0 | 5,042.0 | 2.62× faster |
| integer negative | 3 elements, int64 | 232.9 | 88.9 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,042.0 | 3,833.0 | 2.62× faster |
| bitwise or | 3 elements | 257.4 | 98.2 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,375.0 | 3,958.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 792.0 | 2.63× faster |
| isscalar | 3 elements | 469.6 | 178.5 | 2.63× faster |
| operator.right shift | 3 elements | 268.0 | 101.8 | 2.63× faster |
| integer absolute | 3 elements, int64 | 232.6 | 88.3 | 2.63× faster |
| result type | 3 elements | 134.7 | 51.1 | 2.64× faster |
| result type | 1,024 elements | 134.7 | 51.1 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,667.0 | 4,417.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,667.0 | 4,416.5 | 2.64× faster |
| linalg.norm | 1,024 elements | 819.5 | 310.2 | 2.64× faster |
| bitwise invert | 3 elements | 235.8 | 89.1 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 154.2 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,416.5 | 5,062.5 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,209.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.0 | 3,375.0 | 2.65× faster |
| arcsin | 1,024 elements | 4,506.7 | 1,692.7 | 2.66× faster |
| isscalar | 1,024 elements | 467.1 | 175.4 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,437.5 | 5,041.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 312.5 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,266.7 | 1,975.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| unravel index | 1,024 elements | 1,889.2 | 708.3 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| operator.left shift | 3 elements | 269.7 | 101.0 | 2.67× faster |
| invert | 3 elements | 235.7 | 88.1 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 91.7 | 2.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 916.5 | 2.68× faster |
| searchsorted | 1,024 elements | 8,132.9 | 3,031.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,833.5 | 3,292.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,063.0 | 3,750.0 | 2.68× faster |
| operator.floordiv | 3 elements | 268.3 | 99.7 | 2.69× faster |
| integer power | 1,024 elements, int64 | 1,816.3 | 674.5 | 2.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| integer pow | 1,024 elements, int64 | 1,816.8 | 673.7 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 958.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,687.5 | 4,333.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,542.0 | 3,166.5 | 2.70× faster |
| integer equal | 3 elements, int64 | 259.1 | 95.9 | 2.70× faster |
| integer less equal | 3 elements, int64 | 258.7 | 95.6 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,084.0 | 4,833.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 4,334.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 966.7 | 356.3 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,837.9 | 676.3 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| integer less | 3 elements, int64 | 258.1 | 94.9 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,837.8 | 675.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,041.0 | 4,792.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.1 | 2,479.2 | 2.72× faster |
| Array method: sum | 1,024 elements | 570.6 | 209.2 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,695.8 | 620.8 | 2.73× faster |
| flip | 3 elements | 267.7 | 97.9 | 2.73× faster |
| equal | 3 elements | 261.9 | 95.7 | 2.74× faster |
| flip | 1,024 elements | 267.5 | 97.7 | 2.74× faster |
| integer greater equal | 3 elements, int64 | 259.1 | 94.6 | 2.74× faster |
| not equal | 3 elements | 262.7 | 95.9 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,825.9 | 666.3 | 2.74× faster |
| less equal | 3 elements | 261.2 | 95.3 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.1 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,702.1 | 620.8 | 2.74× faster |
| fmin | 3 elements | 269.6 | 98.3 | 2.74× faster |
| integer not equal | 3 elements, int64 | 259.8 | 94.6 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,584.0 | 3,125.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.5 | 1,167.0 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| fmax | 3 elements | 269.8 | 98.1 | 2.75× faster |
| integer greater | 3 elements, int64 | 259.4 | 94.3 | 2.75× faster |
| diagonal | 1 × 3 | 398.3 | 144.6 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.0 | 670.5 | 2.76× faster |
| pow | 3 elements | 271.8 | 98.6 | 2.76× faster |
| positive | 3 elements | 233.0 | 84.5 | 2.76× faster |
| power | 3 elements | 272.2 | 98.7 | 2.76× faster |
| less | 3 elements | 261.0 | 94.5 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 263.7 | 95.4 | 2.76× faster |
| diagonal | 32 × 32 | 401.5 | 145.0 | 2.77× faster |
| sqrt | 3 elements | 225.3 | 81.3 | 2.77× faster |
| greater equal | 3 elements | 261.9 | 94.5 | 2.77× faster |
| integer positive | 3 elements, int64 | 234.2 | 84.5 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| greater | 3 elements | 261.8 | 94.4 | 2.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,479.2 | 533.3 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 833.0 | 2.78× faster |
| column stack | 3 elements | 1,098.1 | 395.4 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.5 | 958.0 | 2.78× faster |
| bool | scalar 1,024 | 162.3 | 58.3 | 2.78× faster |
| arange | 3 elements | 258.4 | 92.7 | 2.79× faster |
| absolute | 3 elements | 233.9 | 83.8 | 2.79× faster |
| vstack | 3 elements | 1,175.8 | 421.0 | 2.79× faster |
| negative | 3 elements | 233.5 | 83.6 | 2.79× faster |
| abs | 3 elements | 234.1 | 83.8 | 2.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.5 | 2.80× faster |
| around.decimals | 3 elements | 1,440.0 | 514.2 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 234.4 | 83.7 | 2.80× faster |
| operator.xor | 3 elements | 272.0 | 96.9 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,104.5 | 4,666.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 237.2 | 84.1 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 883.4 | 312.5 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.5 | 4,625.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| ix  | 1,024 elements | 1,293.5 | 455.8 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,792.0 | 1,333.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 733.4 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 292.0 | 2.86× faster |
| round.decimals | 3 elements | 1,463.3 | 511.7 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 750.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| Output reuse: divide | 8 × 3, float64 | 393.8 | 137.5 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 271.8 | 94.9 | 2.86× faster |
| Array method: astype | 1,024 elements | 649.3 | 226.7 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.5 | 291.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 916.0 | 2.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.6 | 537.5 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,410.4 | 491.7 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,271.0 | 791.0 | 2.87× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 231.3 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 833.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 271.6 | 94.4 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 272.4 | 94.6 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 272.5 | 94.6 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 708.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 708.0 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 272.4 | 94.3 | 2.89× faster |
| floor divide | 1,024 elements | 5,179.6 | 1,793.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 4,667.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 792.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.3 | 94.4 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,791.5 | 4,417.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 791.0 | 2.90× faster |
| stack | 1,024 elements | 1,577.7 | 544.4 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.5 | 94.7 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 274.3 | 94.6 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.1 | 82.1 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,437.0 | 2.90× faster |
| squeeze | 1 × 3 | 193.8 | 66.7 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,417.0 | 4,604.5 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,770.8 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,012.5 | 345.8 | 2.93× faster |
| bool | scalar 3 | 164.6 | 56.2 | 2.93× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,875.0 | 2.93× faster |
| ceil | 3 elements | 231.5 | 78.5 | 2.95× faster |
| logical not | 3 elements | 235.2 | 79.7 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 350.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 917.0 | 2.95× faster |
| matmul | 1,024 elements | 656.6 | 222.2 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 479.5 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 479.5 | 2.96× faster |
| dot | 1,024 elements | 503.6 | 170.4 | 2.96× faster |
| fliplr | 1,024 elements | 227.5 | 76.9 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 1,000.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,106.5 | 1,724.8 | 2.96× faster |
| fliplr | 3 elements | 229.2 | 77.3 | 2.97× faster |
| floor | 3 elements | 229.6 | 77.4 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 4,417.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 812.5 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 245.2 | 82.3 | 2.98× faster |
| ix  | 3 elements | 1,289.5 | 432.8 | 2.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,825.0 | 612.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,166.0 | 4,417.0 | 2.98× faster |
| determinant | 32 × 32 | 4,776.3 | 1,598.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| diag | 3 elements | 650.4 | 216.9 | 3.00× faster |
| linalg.det | 32 × 32 | 4,796.1 | 1,599.4 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 316.7 | 3.00× faster |
| broadcast arrays | 3 elements | 748.8 | 249.6 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| array | 1,024 elements | 20,031.9 | 6,656.5 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 541.6 | 3.02× faster |
| broadcast arrays | 1,024 elements | 750.0 | 248.5 | 3.02× faster |
| add | 3 elements | 259.2 | 85.8 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 242.6 | 80.3 | 3.02× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 792.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,500.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,166.5 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.0 | 3,166.0 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 247.8 | 81.6 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.8 | 1,558.3 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,268.8 | 416.6 | 3.05× faster |
| Output reuse: round | 512 × 3, float64 | 806.2 | 264.6 | 3.05× faster |
| integer operator.positive | 3 elements, int64 | 246.5 | 80.9 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 80.6 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 80.9 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 739.6 | 241.7 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 667.0 | 3.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| Array method: min | 3 elements | 371.2 | 121.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 270.5 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 258.4 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.5 | 270.5 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 500.0 | 3.08× faster |
| Array method: max | 3 elements | 376.7 | 122.1 | 3.09× faster |
| diff | 1,024 elements | 1,335.4 | 432.7 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 833.5 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,666.6 | 537.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.0 | 4,250.0 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 958.0 | 3.11× faster |
| frombuffer.offset | 3 elements | 316.0 | 101.5 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 320.8 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,125.0 | 4,208.0 | 3.12× faster |
| eye | 32 × 32 | 981.9 | 314.8 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 317.3 | 101.7 | 3.12× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 1,108.3 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 952.0 | 304.1 | 3.13× faster |
| array equiv | 3 elements | 924.8 | 295.4 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,683.3 | 537.5 | 3.13× faster |
| random.rand | 3 elements | 346.5 | 110.2 | 3.14× faster |
| sort | 3 elements, non-monotonic | 526.9 | 167.5 | 3.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 291.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 792.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 683.4 | 3.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,239.6 | 1,970.9 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,222.9 | 702.1 | 3.17× faster |
| hypot | 1,024 elements | 2,275.8 | 718.5 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| inner | 1,024 elements | 609.8 | 192.3 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,514.5 | 2,366.7 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 729.1 | 229.1 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,141.7 | 672.9 | 3.18× faster |
| distance | 1,024 elements | 1,310.1 | 411.3 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,875.0 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,122.9 | 352.1 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 304.2 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| subtract | 3 elements | 256.3 | 80.2 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 937.5 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 3,541.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| flatnonzero | 3 elements | 585.0 | 182.7 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,354.5 | 3,542.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,834.0 | 4,000.0 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 1,000.0 | 3.21× faster |
| multiply | 3 elements | 256.6 | 79.9 | 3.21× faster |
| less equal | 1,024 elements | 671.1 | 208.6 | 3.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,709.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,416.5 | 3,542.0 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 3,541.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 917.0 | 3.23× faster |
| less | 1,024 elements | 670.6 | 207.6 | 3.23× faster |
| not equal | 1,024 elements | 672.7 | 208.2 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 979.5 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,308.4 | 1,023.0 | 3.23× faster |
| logical xor | 1,024 elements | 974.2 | 301.1 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 708.0 | 3.24× faster |
| equal | 1,024 elements | 673.1 | 207.9 | 3.24× faster |
| greater | 1,024 elements | 672.8 | 207.8 | 3.24× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 245.8 | 3.24× faster |
| greater equal | 1,024 elements | 673.4 | 207.8 | 3.24× faster |
| fmin.different | 3 elements | 245.0 | 75.6 | 3.24× faster |
| Array method: prod | 3 elements | 429.0 | 132.1 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 917.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,917.0 | 3,958.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 247.0 | 75.6 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| squared length | 1,024 elements | 523.1 | 160.1 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,708.5 | 3,583.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 246.1 | 75.3 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,673.0 | 816.6 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,667.0 | 3,562.5 | 3.27× faster |
| positive | 1,024 elements | 630.7 | 192.3 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 583.0 | 3.29× faster |
| hstack | 1,024 elements | 1,150.6 | 349.7 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 300.0 | 3.29× faster |
| moveaxis | 16 × 64 | 1,559.0 | 473.5 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,566.7 | 3.30× faster |
| moveaxis | 1 × 3 | 1,562.1 | 474.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,102.9 | 4,266.7 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,708.5 | 3,542.0 | 3.31× faster |
| cumprod | 1,024 elements | 4,516.6 | 1,365.1 | 3.31× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.8 | 368.8 | 3.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 792.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 854.5 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 854.5 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 959.0 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 250.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,708.5 | 3,500.0 | 3.35× faster |
| count nonzero | 1,024 elements | 512.3 | 153.1 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 833.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.4 | 375.0 | 3.36× faster |
| eye | 2 × 2 | 671.3 | 200.0 | 3.36× faster |
| rollaxis | 1 × 3 | 389.4 | 116.0 | 3.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,666.0 | 3.36× faster |
| rollaxis | 16 × 64 | 388.5 | 115.6 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.5 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 958.0 | 3.37× faster |
| all | 1,024 elements | 1,469.1 | 435.5 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,667.0 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,667.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,395.9 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,771.0 | 1,708.5 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,183.3 | 350.0 | 3.38× faster |
| array equiv | 1,024 elements | 1,387.1 | 410.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.1 | 333.4 | 3.39× faster |
| int64 | scalar 1,024 | 188.3 | 55.6 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,083.0 | 1,792.0 | 3.39× faster |
| intp | scalar 1,024 | 188.3 | 55.4 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,645.5 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,270.5 | 667.0 | 3.40× faster |
| trace | 32 × 32 | 689.0 | 202.3 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.0 | 1,792.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 208.0 | 3.41× faster |
| int64 | scalar 3 | 188.3 | 55.2 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,792.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 541.0 | 3.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 875.0 | 3.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,312.5 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| intp | scalar 3 | 188.7 | 55.0 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,545.8 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,666.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 645.9 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,042.0 | 1,750.0 | 3.45× faster |
| 3D vector addition | pre-existing rows | 275.9 | 79.8 | 3.46× faster |
| array equal | 3 elements | 779.0 | 225.2 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 216.7 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,625.0 | 1,625.0 | 3.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 179.2 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.0 | 1,021.0 | 3.47× faster |
| vecdot | 1,024 elements | 628.5 | 181.2 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,750.6 | 504.4 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 708.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 2,854.5 | 3.47× faster |
| operator.matmul | 1,024 elements | 669.6 | 192.7 | 3.47× faster |
| logical or | 1,024 elements | 1,060.8 | 305.1 | 3.48× faster |
| diff | 3 elements | 1,134.0 | 325.2 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| Output reuse: stack | 8 × 3, float64 | 1,527.1 | 437.5 | 3.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 708.0 | 3.50× faster |
| 2D vector addition | pre-existing rows | 275.6 | 78.5 | 3.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 937.5 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 166.0 | 3.51× faster |
| full | 1,024 elements | 642.7 | 182.9 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 423.3 | 120.3 | 3.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 250.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 175.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 833.0 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 750.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.0 | 1,812.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,625.0 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| 3D vector subtraction | pre-existing rows | 270.8 | 75.9 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,395.5 | 1,792.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,084.0 | 583.5 | 3.57× faster |
| meshgrid | two 32-element vectors | 6,423.1 | 1,796.9 | 3.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| divmod | 3 elements | 609.8 | 170.3 | 3.58× faster |
| Output reuse: hypot | 8 × 3, float64 | 447.9 | 125.0 | 3.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 1,042.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 625.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| Array method: any | 3 elements | 732.9 | 203.5 | 3.60× faster |
| 3D vector component-wise multiplication | pre-existing rows | 274.6 | 76.2 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,396.0 | 1,770.5 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.1 | 1,308.4 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| where | 1,024 elements | 1,043.6 | 288.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,156.2 | 1,972.9 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 791.5 | 3.63× faster |
| 2D vector subtraction | pre-existing rows | 271.1 | 74.5 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,941.7 | 6,577.1 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,187.5 | 1,970.9 | 3.65× faster |
| trace | 1 × 3 | 684.6 | 187.7 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 262.5 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,506.2 | 6,437.5 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.0 | 1,562.5 | 3.67× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.5 | 2,375.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,000.0 | 3.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.0 | 74.4 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,813.0 | 1,584.0 | 3.67× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,102.0 | 6,562.5 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,452.1 | 6,654.1 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,508.3 | 410.4 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,437.5 | 1,479.5 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,791.7 | 487.5 | 3.68× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,167.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,437.5 | 1,750.0 | 3.68× faster |
| array equal | 1,024 elements | 1,243.5 | 337.9 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 917.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,584.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,650.0 | 1,804.1 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 209.0 | 3.69× faster |
| isneginf | 1,024 elements | 1,145.4 | 310.2 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,312.5 | 625.0 | 3.70× faster |
| full like | 1,024 elements | 760.8 | 205.4 | 3.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.5 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,020.5 | 3.72× faster |
| identity | 32 × 32 | 1,224.8 | 329.6 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,479.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,562.5 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 110.4 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.5 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,675.0 | 448.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.5 | 1,458.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,187.5 | 583.0 | 3.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.6 | 110.4 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 584.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.5 | 584.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,167.0 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 209.0 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 209.0 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.5 | 108.4 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 209.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,770.5 | 1,520.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,459.0 | 1,437.5 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 208.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 208.0 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.3 | 212.5 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| repeat | 1,024 elements | 1,284.4 | 337.1 | 3.81× faster |
| stack | 3 elements | 1,233.9 | 323.7 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,197.9 | 6,604.2 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 916.5 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,708.0 | 709.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,456.3 | 1,425.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.9 | 132.1 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,458.3 | 1,425.0 | 3.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 958.0 | 250.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,347.9 | 6,597.9 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 812.5 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 417.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 584.0 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.9 | 991.6 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.0 | 2,875.0 | 3.85× faster |
| take | 3 elements | 593.1 | 153.8 | 3.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,347.9 | 6,552.2 | 3.87× faster |
| ones | 1,024 elements | 704.0 | 181.8 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.5 | 1,479.5 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,062.5 | 3.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 212.5 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,491.6 | 6,562.5 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,604.2 | 412.5 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.4 | 132.7 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,167.0 | 1,584.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 792.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,166.5 | 1,583.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,583.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.8 | 133.7 | 3.93× faster |
| expand dims | 3 elements | 915.6 | 232.7 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 968.8 | 245.8 | 3.94× faster |
| expand dims | 1,024 elements | 911.7 | 231.3 | 3.94× faster |
| ravel multi index | 3 elements | 600.6 | 152.3 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.8 | 133.5 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,583.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 1,539.5 | 3.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 791.5 | 3.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 875.0 | 3.98× faster |
| round | 1,024 elements | 769.8 | 193.4 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| broadcast shapes | 3 elements | 747.7 | 186.9 | 4.00× faster |
| broadcast shapes | 1,024 elements | 750.2 | 186.9 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.6 | 134.7 | 4.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 875.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.9 | 131.3 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.1 | 135.2 | 4.05× faster |
| around | 1,024 elements | 815.4 | 201.5 | 4.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.1 | 112.4 | 4.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 792.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.4 | 129.5 | 4.06× faster |
| integer true divide | 3 elements, int64 | 540.7 | 133.2 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 129.2 | 4.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 834.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.9 | 127.4 | 4.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| in-place mod | 1,024 elements | 2,042.0 | 500.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.6 | 134.3 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 404.2 | 4.09× faster |
| integer divide | 3 elements, int64 | 545.6 | 133.2 | 4.10× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 833.5 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.6 | 400.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 158.3 | 4.11× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,229.5 | 2,000.0 | 4.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 167.0 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 687.5 | 167.0 | 4.12× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 233.3 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.1 | 124.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| argmax | 1,024 elements | 1,298.5 | 313.7 | 4.14× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 233.3 | 4.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 2,562.5 | 4.15× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| fromiter | 1,024 elements | 11,781.9 | 2,838.5 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.0 | 875.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,395.5 | 1,291.5 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.7 | 130.1 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 275.0 | 4.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 667.0 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 209.0 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 209.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.3 | 130.6 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,292.0 | 4.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,396.0 | 2,000.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.8 | 130.4 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.1 | 4.20× faster |
| cumsum | 1,024 elements | 4,476.3 | 1,065.0 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| Array method: sum | 3 elements | 372.8 | 88.6 | 4.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,218.7 | 760.4 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,845.4 | 4,687.5 | 4.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 708.0 | 4.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 708.0 | 167.0 | 4.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,688.0 | 2,520.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| identity | 2 × 2 | 909.8 | 214.2 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,381.3 | 795.8 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.9 | 126.5 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,170.9 | 275.0 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 495.8 | 4.26× faster |
| ptp | 1,024 elements | 1,505.0 | 353.1 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,212.5 | 752.1 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,229.5 | 1,458.0 | 4.27× faster |
| interp | 3 elements | 505.8 | 118.1 | 4.28× faster |
| interp.unordered | 3 elements | 496.2 | 115.6 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 479.2 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,390.6 | 322.7 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 541.0 | 4.31× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 793.8 | 183.4 | 4.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| array split | 1,024 elements | 3,497.7 | 806.7 | 4.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,156.2 | 958.3 | 4.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,410.4 | 325.0 | 4.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,520.5 | 2,187.5 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,118.7 | 4,622.4 | 4.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.6 | 187.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,041.0 | 4.36× faster |
| integer operator.true divide | 3 elements, int64 | 548.6 | 125.4 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 209.0 | 4.38× faster |
| meshgrid | two 3-element vectors | 5,866.5 | 1,338.3 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 466.7 | 4.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,042.0 | 4.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 708.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 500.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 291.5 | 4.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 916.5 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.5 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 541.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 708.5 | 4.47× faster |
| split | 1,024 elements | 3,842.9 | 857.3 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 1,041.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.0 | 542.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 708.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 1,042.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.4 | 1,095.8 | 4.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.0 | 708.0 | 4.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,209.0 | 708.0 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,834.0 | 625.0 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 542.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 334.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,379.4 | 302.1 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| broadcast to | 3 elements | 1,382.7 | 302.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.5 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 208.5 | 4.59× faster |
| array split | 3 elements | 3,065.4 | 666.7 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D vector addition | existing row, tuple as right operand | 452.8 | 98.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| prod | 1,024 elements | 2,169.2 | 468.1 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 584.0 | 4.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,231.2 | 479.2 | 4.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,156.3 | 462.5 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 583.0 | 125.0 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| full | 3 elements | 468.5 | 100.4 | 4.67× faster |
| indices | 32 × 32 | 2,066.5 | 442.7 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.1 | 96.2 | 4.67× faster |
| zeros like | 1,024 elements | 797.2 | 170.1 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,802.1 | 1,450.0 | 4.69× faster |
| bincount | 1,024 elements | 1,553.3 | 330.8 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.0 | 4.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 750.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,581.3 | 545.9 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 792.0 | 167.0 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.8 | 94.4 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.0 | 95.3 | 4.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 937.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.8 | 94.8 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 416.0 | 4.76× faster |
| split | 3 elements | 3,415.6 | 717.5 | 4.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 875.0 | 4.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,521.0 | 2,208.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| ones like | 1,024 elements | 870.8 | 181.9 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 441.7 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 583.0 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 583.0 | 4.79× faster |
| where | 3 elements | 520.5 | 108.6 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.2 | 91.8 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| matmul | 3 elements | 514.8 | 107.3 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 334.0 | 4.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.0 | 792.0 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,729.2 | 6,783.4 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.7 | 1,008.3 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.2 | 91.4 | 4.84× faster |
| 2D vector addition | existing row, tuple as left operand | 455.5 | 94.1 | 4.84× faster |
| vecdot | 3 elements | 471.0 | 97.3 | 4.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 667.0 | 4.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 937.5 | 4.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,354.2 | 279.2 | 4.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 584.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 584.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 475.1 | 97.9 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.1 | 97.6 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.7 | 4.87× faster |
| full like | 3 elements | 577.5 | 118.1 | 4.89× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 166.7 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,575.0 | 320.8 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 458.0 | 4.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.5 | 96.8 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 583.4 | 4.93× faster |
| sum | 1,024 elements | 1,045.8 | 212.2 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 312.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 625.0 | 4.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.0 | 916.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 291.0 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.9 | 93.6 | 4.95× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,631.2 | 5,987.5 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.9 | 95.3 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,895.8 | 583.3 | 4.96× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,193.8 | 441.7 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.6 | 95.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 916.5 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.5 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 583.0 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.9 | 93.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,710.4 | 5,922.9 | 5.02× faster |
| 3D vector addition | existing row, tuple as left operand | 477.2 | 95.0 | 5.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 875.0 | 5.02× faster |
| mod | 1,024 elements | 5,224.1 | 1,037.8 | 5.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 542.0 | 5.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,812.5 | 558.3 | 5.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 583.0 | 5.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 875.0 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,672.9 | 331.2 | 5.05× faster |
| remainder | 1,024 elements | 5,258.8 | 1,037.9 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.5 | 312.5 | 5.07× faster |
| repeat | 3 elements | 569.4 | 112.3 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 500.0 | 5.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 875.0 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,979.5 | 1,958.5 | 5.10× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 120.9 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 500.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,062.5 | 792.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,460.4 | 866.7 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| amin | 1,024 elements | 911.4 | 176.7 | 5.16× faster |
| amax | 1,024 elements | 915.1 | 177.3 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 500.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,020.5 | 584.0 | 5.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,835.4 | 354.1 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 496.2 | 95.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,041.5 | 1,917.0 | 5.24× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.4 | 1,170.8 | 5.24× faster |
| clip | 1,024 elements | 1,878.1 | 357.9 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 583.5 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 787.5 | 150.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,638.3 | 497.1 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 304.4 | 57.2 | 5.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.3 | 283.3 | 5.32× faster |
| integer true divide | 1,024 elements, int64 | 1,594.6 | 299.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| nonzero | 1,024 elements | 2,387.3 | 447.1 | 5.34× faster |
| integer divide | 1,024 elements, int64 | 1,591.2 | 297.6 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.0 | 1,791.5 | 5.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 541.0 | 5.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 709.0 | 5.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.0 | 875.0 | 5.38× faster |
| Array method: any | 1,024 elements | 1,111.5 | 206.5 | 5.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 437.5 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,495.9 | 275.0 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,270.5 | 417.0 | 5.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,791.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| linspace: dtype=float64 | 512 samples | 2,981.3 | 541.7 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| random.randint | 1,024 elements | 8,480.0 | 1,535.2 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| interp.unordered | 1,024 elements | 51,871.0 | 9,367.3 | 5.54× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 137.5 | 5.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 792.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,619.2 | 650.6 | 5.56× faster |
| Array method: all | 3 elements | 656.7 | 118.0 | 5.57× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 129.2 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 723.0 | 129.2 | 5.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,596.8 | 284.9 | 5.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,520.8 | 270.9 | 5.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 270.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,375.0 | 1,833.0 | 5.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,441.7 | 431.2 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.5 | 625.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,723.0 | 654.1 | 5.69× faster |
| argmax | 3 elements | 612.7 | 107.3 | 5.71× faster |
| argmin | 3 elements | 609.2 | 106.3 | 5.73× faster |
| radians | 1,024 elements | 1,270.7 | 221.7 | 5.73× faster |
| rad2deg | 1,024 elements | 1,270.5 | 221.6 | 5.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 766.7 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,396.0 | 417.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,267.1 | 220.0 | 5.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,818.7 | 487.5 | 5.78× faster |
| degrees | 1,024 elements | 1,267.7 | 219.2 | 5.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 687.5 | 5.79× faster |
| Output reuse: amin | 512 × 3, float64 | 6,664.5 | 1,150.0 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.4 | 1,208.4 | 5.80× faster |
| tile | 1,024 elements | 1,881.0 | 323.1 | 5.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,896.0 | 666.0 | 5.85× faster |
| argwhere | 1,024 elements | 3,736.6 | 636.9 | 5.87× faster |
| Output reuse: sum | 8 × 3, float64 | 1,177.0 | 200.0 | 5.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,547.9 | 429.1 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,133.3 | 358.3 | 5.95× faster |
| searchsorted | 3 elements | 570.2 | 95.2 | 5.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,181.3 | 362.5 | 6.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.1 | 200.0 | 6.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 395.8 | 6.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 958.3 | 158.3 | 6.05× faster |
| around | 3 elements | 619.2 | 102.1 | 6.06× faster |
| unique: return index | 512 elements | 13,677.1 | 2,252.1 | 6.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| operator.matmul | 3 elements | 517.3 | 85.0 | 6.09× faster |
| fabs | 1,024 elements | 1,287.5 | 211.5 | 6.09× faster |
| inner | 3 elements | 468.5 | 76.9 | 6.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 416.0 | 6.11× faster |
| Array method: mean | 3 elements | 1,186.5 | 194.0 | 6.12× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 287.5 | 6.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 287.5 | 6.14× faster |
| argsort | 3 elements, non-monotonic | 716.2 | 116.5 | 6.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 500.0 | 6.17× faster |
| hstack | 3 elements | 827.7 | 133.9 | 6.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,143.7 | 183.3 | 6.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,112.5 | 177.1 | 6.28× faster |
| linspace: dtype=int64 | 512 samples | 3,725.0 | 591.7 | 6.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 416.0 | 6.31× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,314.6 | 520.8 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,077.1 | 1,575.0 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 500.0 | 6.42× faster |
| mean | 1,024 elements | 1,579.6 | 245.8 | 6.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,688.0 | 416.5 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,239.6 | 191.7 | 6.47× faster |
| diagflat | 32 elements | 2,469.6 | 380.8 | 6.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 1,337.5 | 6.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 542.0 | 6.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 858.3 | 6.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 542.0 | 6.53× faster |
| dot | 3 elements | 361.2 | 55.2 | 6.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,187.5 | 792.0 | 6.55× faster |
| unique: return index | 8 elements | 2,595.8 | 395.8 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 362.8 | 55.2 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 459.0 | 6.58× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,775.0 | 1,179.2 | 6.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,270.5 | 792.0 | 6.65× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 54.5 | 6.66× faster |
| ones | 3 elements | 540.9 | 81.2 | 6.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,222.9 | 783.3 | 6.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,729.0 | 709.0 | 6.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,029.2 | 154.2 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,237.5 | 183.3 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.3 | 137.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 137.5 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 250.0 | 6.83× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 658.4 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,327.1 | 2,964.6 | 6.86× faster |
| Output reuse: all | 8 × 3, float64 | 1,189.6 | 173.0 | 6.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,729.5 | 250.0 | 6.92× faster |
| round | 3 elements | 584.7 | 84.2 | 6.94× faster |
| take | 1,024 elements | 2,908.8 | 418.3 | 6.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,195.8 | 170.9 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.5 | 458.0 | 7.01× faster |
| ones like | 3 elements | 692.5 | 98.8 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 291.0 | 7.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.5 | 291.0 | 7.02× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 133.4 | 7.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 625.0 | 7.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 375.0 | 7.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,162.5 | 164.6 | 7.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| isclose | 1,024 elements | 9,689.8 | 1,366.5 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 382.5 | 53.9 | 7.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,625.5 | 791.5 | 7.11× faster |
| squared length | 3 elements | 383.1 | 53.9 | 7.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,856.3 | 1,808.4 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,125.0 | 437.5 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,379.1 | 473.0 | 7.14× faster |
| argmin | 1,024 elements | 1,304.0 | 182.1 | 7.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,506.2 | 1,745.9 | 7.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,504.2 | 1,741.7 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 708.0 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.5 | 708.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 382.8 | 53.2 | 7.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,312.5 | 458.0 | 7.23× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,170.9 | 300.0 | 7.24× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,422.9 | 333.3 | 7.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,493.8 | 341.7 | 7.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 208.0 | 7.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 375.0 | 7.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 395.5 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| outer | 3 elements | 1,074.8 | 145.2 | 7.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,206.3 | 6,764.6 | 7.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 237.5 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.0 | 1,583.0 | 7.48× faster |
| linspace: dtype=int64 | 8 samples | 2,991.7 | 400.0 | 7.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,775.0 | 370.9 | 7.48× faster |
| allclose | 1,024 elements | 10,671.5 | 1,424.6 | 7.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 250.0 | 7.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 200.0 | 7.54× faster |
| linspace: dtype=float64 | 8 samples | 2,583.4 | 341.7 | 7.56× faster |
| ptp | 3 elements | 1,327.3 | 175.0 | 7.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,166.5 | 417.0 | 7.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,064.6 | 1,579.2 | 7.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 250.0 | 7.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 417.0 | 7.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 459.0 | 7.72× faster |
| cumsum | 3 elements | 850.6 | 110.2 | 7.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,512.5 | 195.8 | 7.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,937.5 | 250.0 | 7.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 250.0 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,156.7 | 149.1 | 7.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 417.0 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,006.2 | 2,693.7 | 7.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 208.0 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,218.7 | 538.1 | 7.84× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.7 | 104.1 | 7.85× faster |
| isposinf | 1,024 elements | 1,473.5 | 187.5 | 7.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 167.0 | 7.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,604.5 | 458.0 | 7.87× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 167.0 | 7.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,334.0 | 167.0 | 7.99× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.7 | 120.8 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| squared distance | 3 elements | 623.0 | 77.7 | 8.02× faster |
| Arguments: interp period | 8 elements | 5,487.5 | 683.4 | 8.03× faster |
| 3D vector squared distance | pre-existing rows | 629.0 | 78.3 | 8.03× faster |
| zeros like | 3 elements | 635.7 | 78.9 | 8.06× faster |
| outer | 1,024 elements | 8,662.5 | 1,067.1 | 8.12× faster |
| random.uniform | 3 elements | 1,076.5 | 132.1 | 8.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 209.0 | 8.17× faster |
| var | 1,024 elements | 5,126.9 | 625.0 | 8.20× faster |
| linspace: retstep=True | 512 samples | 2,837.5 | 345.8 | 8.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,812.0 | 708.0 | 8.21× faster |
| diagflat | 3 elements | 2,195.0 | 267.1 | 8.22× faster |
| prod | 3 elements | 847.7 | 102.7 | 8.25× faster |
| std | 1,024 elements | 5,426.5 | 657.1 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 624.4 | 75.5 | 8.27× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 316.7 | 8.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,402.1 | 650.0 | 8.31× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,662.5 | 200.0 | 8.31× faster |
| linspace: dtype=bool | 8 samples | 2,775.0 | 333.3 | 8.33× faster |
| cross | 1,024 × 3 | 14,904.0 | 1,788.8 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,173.0 | 500.0 | 8.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 195.9 | 8.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,127.1 | 133.3 | 8.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,645.5 | 1,375.0 | 8.47× faster |
| cumprod | 3 elements | 810.4 | 95.6 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| indices | 2 × 2 | 1,497.5 | 176.3 | 8.49× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,243.8 | 145.9 | 8.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,791.0 | 209.0 | 8.57× faster |
| any | 3 elements | 1,094.6 | 127.3 | 8.60× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,420.9 | 279.2 | 8.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,893.7 | 445.8 | 8.73× faster |
| isneginf | 3 elements | 801.2 | 91.2 | 8.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 125.0 | 8.80× faster |
| linspace: endpoint=False | 8 samples | 2,204.2 | 250.0 | 8.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 208.5 | 8.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 459.0 | 9.08× faster |
| interp.periodic | 3 elements | 5,168.3 | 568.1 | 9.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,102.1 | 2,204.2 | 9.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| 3D vector distance | pre-existing rows | 959.3 | 103.9 | 9.23× faster |
| distance | 3 elements | 962.2 | 104.0 | 9.25× faster |
| sum | 3 elements | 851.0 | 91.6 | 9.29× faster |
| amax | 3 elements | 822.6 | 88.3 | 9.32× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,206.2 | 129.1 | 9.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,370.8 | 360.5 | 9.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.5 | 209.0 | 9.37× faster |
| amin | 3 elements | 819.5 | 87.1 | 9.41× faster |
| 2D vector distance | pre-existing rows | 962.4 | 101.1 | 9.52× faster |
| linspace | 1,024 elements | 2,975.2 | 312.4 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.3 | 225.0 | 9.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,021.0 | 209.0 | 9.67× faster |
| clip | 3 elements | 1,155.5 | 118.9 | 9.72× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,189.6 | 225.0 | 9.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 666.0 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.0 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,480.6 | 351.5 | 9.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,662.5 | 166.7 | 9.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,047.9 | 104.1 | 10.07× faster |
| Output reuse: mean | 8 × 3, float64 | 2,095.8 | 204.2 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.0 | 625.0 | 10.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,438.0 | 625.0 | 10.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 209.0 | 10.36× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,647.9 | 158.3 | 10.41× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,810.4 | 170.9 | 10.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,275.0 | 668.7 | 10.88× faster |
| mean | 3 elements | 1,362.7 | 124.8 | 10.92× faster |
| linalg.norm | 3 elements | 676.5 | 61.7 | 10.96× faster |
| 3D vector length (norm) | pre-existing rows | 684.4 | 61.7 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 680.1 | 60.7 | 11.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,334.0 | 208.0 | 11.22× faster |
| isposinf | 3 elements | 1,034.6 | 91.0 | 11.37× faster |
| nansum | 3 elements, finite/NaN | 2,120.6 | 185.4 | 11.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,516.7 | 1,262.5 | 11.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 209.0 | 11.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 208.0 | 11.62× faster |
| random.randint | 3 elements | 2,204.0 | 189.4 | 11.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 500.0 | 11.75× faster |
| any | 1,024 elements | 1,470.0 | 125.0 | 11.76× faster |
| interp | 1,024 elements | 4,955.0 | 417.1 | 11.88× faster |
| Output reuse: var | 8 × 3, float64 | 5,116.6 | 416.6 | 12.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,146.0 | 500.0 | 12.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.8 | 12.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| all | 3 elements | 1,069.5 | 85.1 | 12.57× faster |
| determinant | 3 × 3 | 1,398.0 | 110.8 | 12.62× faster |
| unique: return counts | 8 elements | 4,425.0 | 350.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.5 | 458.0 | 12.65× faster |
| linalg.det | 3 × 3 | 1,403.7 | 110.8 | 12.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,834.0 | 458.5 | 12.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 250.0 | 12.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,568.7 | 200.0 | 12.84× faster |
| roll | 3 elements | 3,254.6 | 252.7 | 12.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,209.0 | 479.5 | 12.95× faster |
| argwhere | 3 elements | 1,251.2 | 96.2 | 13.01× faster |
| Output reuse: std | 8 × 3, float64 | 5,427.0 | 416.7 | 13.02× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 250.0 | 13.17× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,647.9 | 2,322.9 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 458.5 | 13.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,660.4 | 570.8 | 13.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 250.0 | 13.67× faster |
| normalize | 3 elements | 1,085.3 | 78.4 | 13.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.1 | 2,258.3 | 13.85× faster |
| tile | 3 elements | 1,612.7 | 116.2 | 13.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.0 | 14.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,875.0 | 133.3 | 14.07× faster |
| linspace | 3 elements | 2,273.7 | 161.3 | 14.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| Arguments: unique equal nan | 8 elements | 4,356.2 | 308.3 | 14.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,987.5 | 1,908.3 | 14.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 375.0 | 14.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 375.0 | 14.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,060.4 | 2,283.3 | 14.48× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,825.0 | 1,845.8 | 14.53× faster |
| 3D vector normalization | pre-existing rows | 1,119.5 | 77.0 | 14.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.5 | 209.0 | 14.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 208.5 | 14.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,042.0 | 208.5 | 14.59× faster |
| 2D vector normalization | pre-existing rows | 1,116.8 | 76.2 | 14.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,706.3 | 1,860.4 | 14.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 209.0 | 14.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,223.0 | 348.0 | 15.01× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 333.0 | 15.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,043.7 | 1,850.0 | 15.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,687.5 | 375.0 | 15.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,833.4 | 450.0 | 15.19× faster |
| Arguments: unique options | 8 elements | 7,616.7 | 500.0 | 15.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,904.2 | 441.7 | 15.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 209.0 | 15.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,160.4 | 329.2 | 15.68× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,766.6 | 812.5 | 15.71× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,959.0 | 312.5 | 15.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,612.5 | 1,604.2 | 15.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.3 | 145.8 | 16.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,274.2 | 1,668.5 | 16.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,325.0 | 1,604.1 | 16.41× faster |
| nanmax | 3 elements, finite/NaN | 1,525.4 | 92.5 | 16.49× faster |
| nanmin | 3 elements, finite/NaN | 1,522.3 | 91.7 | 16.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,541.5 | 333.0 | 16.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,206.3 | 1,550.0 | 16.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,552.0 | 327.1 | 16.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,962.5 | 1,583.4 | 17.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,127.1 | 300.0 | 17.09× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,708.5 | 333.0 | 17.14× faster |
| random.seed | seed value | 1,512.5 | 87.7 | 17.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,771.0 | 333.0 | 17.33× faster |
| Arguments: std correction | 8 × 3, float64 | 5,448.0 | 304.1 | 17.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 208.0 | 17.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,395.8 | 300.0 | 17.99× faster |
| Array protocol: contains | 3 int64 elements | 956.3 | 50.5 | 18.94× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,225.0 | 697.9 | 18.95× faster |
| unique | 3 elements | 3,750.0 | 183.8 | 20.40× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,462.5 | 2,300.0 | 22.38× faster |
| unique | 1,024 elements | 13,606.7 | 521.8 | 26.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,027.1 | 560.5 | 28.59× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,195.4 | 1,290.6 | 28.82× faster |
| unique: axis=0, return index | 8 × 2 | 13,018.8 | 435.5 | 29.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,064.6 | 595.9 | 30.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 178,956.2 | 5,389.6 | 33.20× faster |
| unique: axis=0, return counts | 8 × 2 | 14,722.9 | 441.7 | 33.33× faster |
| unique: axis=0, return counts | 512 × 2 | 130,925.0 | 3,918.8 | 33.41× faster |
| isclose | 3 elements | 7,353.3 | 219.6 | 33.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,881.3 | 3,973.0 | 36.47× faster |
| std | 3 elements | 4,682.7 | 126.0 | 37.16× faster |
| unique: axis=0, return index | 512 × 2 | 137,600.1 | 3,387.5 | 40.62× faster |
| var | 3 elements | 4,396.3 | 92.7 | 47.43× faster |
| allclose | 3 elements | 8,276.3 | 122.5 | 67.56× faster |
| 3D vector cross product | pre-existing rows | 9,577.6 | 80.7 | 118.68× faster |
| cross | 3 elements | 9,674.1 | 81.5 | 118.70× faster |
| Array protocol: repr | 3 int64 elements | 10,005.2 | 81.5 | 122.76× faster |
| coplanar | 4 points | 11,813.3 | 49.0 | 241.09× faster |
| coplanar | 1,024 points | 697,370.2 | 1,081.0 | 645.12× faster |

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

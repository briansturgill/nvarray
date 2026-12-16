# nvarray full benchmark (arm64, darwin)

**2026-12-16 08:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **4.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 60.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 60.8 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.8 | 2,802.1 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,995.9 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 58.7 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 304.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 58.7 | 58.5 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,929.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,835.5 | 1.02× faster |
| Array method: reshape | 1,024 elements | 140.8 | 136.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 216.8 | 202.9 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 209.1 | 194.3 | 1.08× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,054.2 | 10,904.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,454.4 | 46,655.2 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,617.3 | 51,247.3 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,678.8 | 58,221.9 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,245.5 | 1,076.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,741.3 | 38,418.1 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 155.6 | 129.6 | 1.20× faster |
| Array method: reshape | 3 elements | 140.7 | 115.2 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 160.4 | 130.2 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.4 | 136.5 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,327.0 | 5,016.7 | 1.26× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,672.9 | 8,325.0 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.2 | 103.7 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,797.9 | 5,245.8 | 1.30× faster |
| arcsinh | 1,024 elements | 7,265.4 | 5,586.2 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,042.0 | 16,895.5 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 575.0 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 95.9 | 71.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 95.9 | 71.5 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,295.8 | 11,291.7 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,325.0 | 11,295.8 | 1.36× faster |
| float64 | scalar 1,024 | 86.3 | 63.5 | 1.36× faster |
| zeros | 1,024 elements | 242.0 | 177.4 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,473.9 | 1,079.1 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,591.7 | 11,358.3 | 1.37× faster |
| float64 | scalar 3 | 86.7 | 62.5 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 5,291.0 | 1.40× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 314.6 | 214.5 | 1.47× faster |
| nvarray | 1,024 elements | 235.9 | 160.6 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,022.8 | 1,368.0 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 5,166.5 | 1.48× faster |
| iterable | 3 elements | 92.9 | 62.1 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 5,000.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 750.0 | 1.50× faster |
| sqrt | 1,024 elements | 593.5 | 393.4 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.6 | 208.4 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 204.1 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.5 | 220.8 | 1.53× faster |
| iterable | 1,024 elements | 93.5 | 61.0 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 222.9 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,358.3 | 870.9 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.0 | 1.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,958.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 214.5 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,084.0 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 6,041.0 | 1.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,945.8 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.2 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 312.5 | 1.60× faster |
| maximum | 1,024 elements | 496.3 | 309.7 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,181.2 | 733.4 | 1.61× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,895.4 | 1,169.6 | 1.62× faster |
| log | 1,024 elements | 3,247.5 | 2,003.3 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| minimum | 1,024 elements | 496.5 | 305.6 | 1.62× faster |
| empty | 1,024 elements | 144.6 | 88.9 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 212.5 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,750.0 | 1.63× faster |
| array | 3 elements | 221.1 | 134.9 | 1.64× faster |
| Array method: flatten | 1,024 elements | 333.4 | 202.3 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 266.6 | 1.66× faster |
| sqrt out | 512 elements | 429.2 | 258.3 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.1 | 2,850.0 | 1.67× faster |
| nvarray | 3 elements | 122.8 | 73.6 | 1.67× faster |
| ndim | 1,024 elements | 120.0 | 71.9 | 1.67× faster |
| ndim | 3 elements | 120.4 | 72.1 | 1.67× faster |
| zeros | 3 elements | 123.0 | 73.6 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 256.2 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.3 | 1.69× faster |
| empty | 3 elements | 118.0 | 69.7 | 1.69× faster |
| Array method: copy | 1,024 elements | 335.4 | 197.8 | 1.70× faster |
| log2 | 1,024 elements | 3,302.9 | 1,939.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,687.5 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,291.0 | 1.72× faster |
| trunc | 3 elements | 236.0 | 135.8 | 1.74× faster |
| frombuffer.writable | 3 elements | 141.5 | 81.3 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 141.9 | 81.3 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 334.0 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 248.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 729.5 | 417.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,066.4 | 1,752.1 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 577.1 | 329.1 | 1.75× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,943.8 | 1.77× faster |
| isnan | 1,024 elements | 392.9 | 222.3 | 1.77× faster |
| Array method: flatten | 3 elements | 168.6 | 95.1 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 245.9 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| log10 | 1,024 elements | 3,572.7 | 2,001.0 | 1.79× faster |
| add | 1,024 elements | 455.5 | 255.0 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 5,770.5 | 1.79× faster |
| cos | 1,024 elements | 2,849.0 | 1,590.0 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 5,625.0 | 1.80× faster |
| Array method: copy | 3 elements | 167.1 | 93.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,583.5 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| isinf | 1,024 elements | 392.7 | 217.9 | 1.80× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| subtract | 1,024 elements | 451.0 | 249.4 | 1.81× faster |
| Output reuse: trunc | 512 × 3, float64 | 456.3 | 252.1 | 1.81× faster |
| concatenate | 1,024 elements | 696.5 | 384.8 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,166.0 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 333.0 | 1.82× faster |
| multiply | 1,024 elements | 454.4 | 250.3 | 1.82× faster |
| isfinite | 1,024 elements | 386.9 | 213.1 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 375.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,208.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 148.0 | 1.83× faster |
| logical not | 1,024 elements | 636.5 | 347.6 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,769.0 | 1,508.8 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 5,125.0 | 1.84× faster |
| fmax | 1,024 elements | 508.5 | 275.4 | 1.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,312.5 | 5,583.0 | 1.85× faster |
| fmin | 1,024 elements | 506.9 | 274.4 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 454.9 | 245.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,167.0 | 1.86× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 237.5 | 1.86× faster |
| remainder | 3 elements | 269.2 | 144.6 | 1.86× faster |
| mod | 3 elements | 269.7 | 144.6 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,541.0 | 1.88× faster |
| right shift | 1,024 elements | 487.7 | 259.0 | 1.88× faster |
| trunc | 1,024 elements | 405.4 | 215.2 | 1.88× faster |
| true divide | 1,024 elements | 478.9 | 253.0 | 1.89× faster |
| bincount | 3 elements | 234.2 | 123.7 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| rint | 1,024 elements | 397.3 | 209.6 | 1.90× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 320.8 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.5 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| divide | 1,024 elements | 483.7 | 253.4 | 1.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,041.0 | 1.91× faster |
| size | 3 elements | 144.8 | 75.8 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 479.5 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 431.3 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,416.0 | 1.91× faster |
| fromiter | 3 elements | 348.1 | 181.7 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 2,354.1 | 1.92× faster |
| sin out | 8 elements | 264.6 | 137.5 | 1.92× faster |
| fmin.different | 1,024 elements | 481.7 | 250.2 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| empty like | 3 elements | 176.9 | 91.7 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.6 | 239.5 | 1.93× faster |
| sinh | 1,024 elements | 3,497.5 | 1,806.7 | 1.94× faster |
| left shift | 1,024 elements | 460.6 | 237.8 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,604.5 | 2,375.0 | 1.94× faster |
| arcsinh | 3 elements | 250.6 | 129.2 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 533.3 | 1.94× faster |
| bitwise or | 1,024 elements | 448.2 | 230.8 | 1.94× faster |
| bitwise and | 1,024 elements | 448.6 | 231.0 | 1.94× faster |
| size | 1,024 elements | 145.0 | 74.6 | 1.94× faster |
| bitwise xor | 1,024 elements | 448.8 | 230.6 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 2,416.7 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.8 | 431.5 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 724.6 | 371.2 | 1.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.9 | 291.6 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.5 | 1,648.1 | 1.96× faster |
| operator.right shift | 1,024 elements | 503.4 | 256.3 | 1.96× faster |
| fabs | 3 elements | 235.0 | 119.4 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 6,000.0 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 225.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,125.0 | 1.98× faster |
| arccos | 1,024 elements | 4,175.5 | 2,096.1 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,114.6 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,375.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| fmin | 3 elements | 266.9 | 132.9 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 314.6 | 156.3 | 2.01× faster |
| fmax | 3 elements | 267.3 | 132.7 | 2.01× faster |
| square | 1,024 elements | 404.8 | 200.2 | 2.02× faster |
| operator.left shift | 1,024 elements | 476.4 | 235.6 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 164.6 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,185.4 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 266.7 | 2.03× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 183.4 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.6 | 364.4 | 2.04× faster |
| copy | 1,024 elements | 446.0 | 218.7 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,816.2 | 1,380.5 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 204.2 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 204.1 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,617.5 | 789.6 | 2.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,500.0 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.4 | 226.8 | 2.05× faster |
| operator.xor | 1,024 elements | 466.0 | 226.9 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.7 | 226.7 | 2.05× faster |
| arcsin | 3 elements | 240.2 | 116.7 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,625.8 | 789.8 | 2.06× faster |
| divmod | 1,024 elements | 5,212.0 | 2,530.1 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| arctan | 1,024 elements | 3,983.3 | 1,927.5 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,848.0 | 2,829.2 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,487.5 | 2,654.1 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 5,833.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 897.9 | 433.3 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 432.6 | 208.6 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 408.6 | 196.8 | 2.08× faster |
| power | 1,024 elements | 7,675.7 | 3,696.7 | 2.08× faster |
| pow | 1,024 elements | 7,677.0 | 3,696.0 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.2 | 2.08× faster |
| integer less | 1,024 elements, int64 | 433.2 | 208.3 | 2.08× faster |
| radians | 3 elements | 226.6 | 108.8 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 433.7 | 208.1 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 404.3 | 193.9 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 587.5 | 281.2 | 2.09× faster |
| sqrt out | 8 elements | 243.8 | 116.6 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| log1p | 3 elements | 240.6 | 114.8 | 2.10× faster |
| frombuffer | 3 elements | 159.8 | 76.2 | 2.10× faster |
| arctan2 | 1,024 elements | 6,827.0 | 3,254.2 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 437.1 | 208.2 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 437.2 | 208.2 | 2.10× faster |
| deg2rad | 3 elements | 228.3 | 108.7 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.5 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 402.6 | 191.4 | 2.10× faster |
| reshape | 1,024 elements | 406.5 | 192.9 | 2.11× faster |
| integer add | 1,024 elements, int64 | 450.7 | 213.6 | 2.11× faster |
| arange | 1,024 elements | 427.4 | 202.5 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| frombuffer | 1,024 elements | 159.8 | 75.6 | 2.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 248.0 | 2.12× faster |
| logical xor | 3 elements | 256.6 | 121.2 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 442.3 | 208.7 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.9 | 108.4 | 2.12× faster |
| absolute | 1,024 elements | 404.1 | 190.5 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,858.3 | 7,943.7 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 334.0 | 2.12× faster |
| divide | 3 elements | 251.9 | 118.6 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 506.6 | 238.2 | 2.13× faster |
| integer absolute | 1,024 elements, int64 | 409.9 | 192.6 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 509.3 | 238.9 | 2.13× faster |
| Array method: astype | 3 elements | 211.0 | 98.9 | 2.13× faster |
| true divide | 3 elements | 250.5 | 117.4 | 2.13× faster |
| expm1 | 3 elements | 237.7 | 111.3 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 154.1 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 292.0 | 2.14× faster |
| bitwise not | 1,024 elements | 402.6 | 187.9 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| negative | 1,024 elements | 406.6 | 189.7 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,334.0 | 2.14× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| rint | 3 elements | 230.2 | 107.1 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 279.1 | 2.15× faster |
| floor divide | 3 elements | 276.8 | 128.7 | 2.15× faster |
| logical or | 3 elements | 259.6 | 120.7 | 2.15× faster |
| bitwise invert | 1,024 elements | 403.4 | 187.4 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,334.0 | 2.16× faster |
| arctan | 3 elements | 240.4 | 111.5 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.7 | 208.5 | 2.16× faster |
| abs | 1,024 elements | 406.8 | 188.6 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 449.6 | 208.4 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 792.0 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 450.3 | 208.6 | 2.16× faster |
| Array method: min | 1,024 elements | 463.2 | 214.3 | 2.16× faster |
| floor | 1,024 elements | 406.0 | 187.8 | 2.16× faster |
| invert | 1,024 elements | 405.4 | 187.5 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 179.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 250.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| integer add | 3 elements, int64 | 255.4 | 117.9 | 2.17× faster |
| ceil | 1,024 elements | 407.5 | 188.1 | 2.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 812.5 | 375.0 | 2.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,281.2 | 1,975.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| Array method: max | 1,024 elements | 462.7 | 213.1 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 201.3 | 92.7 | 2.17× faster |
| sinh | 3 elements | 239.0 | 110.0 | 2.17× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 379.1 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,058.3 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.3 | 208.5 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.1 | 162.5 | 2.18× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 116.6 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 455.2 | 208.7 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 4,291.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.5 | 4,479.5 | 2.19× faster |
| log2 | 3 elements | 238.3 | 109.0 | 2.19× faster |
| log | 3 elements | 237.5 | 108.1 | 2.20× faster |
| log10 | 3 elements | 238.1 | 108.3 | 2.20× faster |
| concatenate | 3 elements | 395.4 | 179.8 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.4 | 208.9 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.9 | 145.9 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 833.4 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,854.5 | 4,479.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,312.5 | 2.20× faster |
| log1p | 1,024 elements | 4,582.3 | 2,078.1 | 2.21× faster |
| exp | 3 elements | 236.3 | 107.1 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 127.1 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 331.2 | 150.0 | 2.21× faster |
| fmin.different | 3 elements | 242.7 | 109.8 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,041.0 | 1,375.0 | 2.21× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 737.5 | 333.3 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.9 | 450.0 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,114.6 | 954.2 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 268.8 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 467.1 | 210.1 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 417.8 | 187.7 | 2.23× faster |
| random.rand | 1,024 elements | 3,758.3 | 1,687.5 | 2.23× faster |
| empty like | 1,024 elements | 204.0 | 91.5 | 2.23× faster |
| shape | 1,024 elements | 135.2 | 60.6 | 2.23× faster |
| tan | 1,024 elements | 3,558.9 | 1,590.2 | 2.24× faster |
| operator.divmod | 3 elements | 613.8 | 274.2 | 2.24× faster |
| copysign | 3 elements | 257.3 | 114.8 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| atleast 1d | 3 elements | 161.5 | 71.9 | 2.25× faster |
| atleast 1d | 1,024 elements | 161.5 | 71.9 | 2.25× faster |
| integer multiply | 3 elements, int64 | 256.6 | 114.2 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| shape | 3 elements | 134.6 | 59.8 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 418.5 | 185.9 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.6 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| rad2deg | 3 elements | 227.1 | 100.7 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,292.0 | 2.26× faster |
| Array method: all | 1,024 elements | 1,057.0 | 466.6 | 2.27× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 312.5 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 312.5 | 2.27× faster |
| integer subtract | 3 elements, int64 | 255.3 | 112.5 | 2.27× faster |
| operator.floordiv | 1,024 elements | 1,594.0 | 702.4 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 459.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 917.0 | 2.27× faster |
| logical and | 1,024 elements | 1,060.4 | 466.8 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 421.5 | 185.5 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.5 | 375.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 927.1 | 406.3 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 191.7 | 2.28× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 1,292.0 | 2.29× faster |
| degrees | 3 elements | 228.4 | 99.7 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,160.4 | 5,720.9 | 2.30× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.4 | 692.3 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,228.5 | 960.7 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 417.8 | 179.9 | 2.32× faster |
| arctan2 | 3 elements | 266.3 | 114.6 | 2.32× faster |
| operator.divmod | 1,024 elements | 2,244.6 | 965.9 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,792.0 | 2.33× faster |
| copy | 3 elements | 279.2 | 120.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,592.3 | 684.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,594.1 | 684.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,104.5 | 2.34× faster |
| vstack | 1,024 elements | 1,494.4 | 639.0 | 2.34× faster |
| integer divmod | 3 elements, int64 | 599.7 | 256.3 | 2.34× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,354.5 | 1,000.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.5 | 1,792.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,593.3 | 674.3 | 2.36× faster |
| integer power | 3 elements, int64 | 257.0 | 108.7 | 2.36× faster |
| integer pow | 3 elements, int64 | 256.8 | 108.6 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,279.2 | 5,602.1 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.5 | 2.37× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,375.0 | 579.2 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,250.0 | 5,581.2 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,154.1 | 5,500.0 | 2.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,675.0 | 5,710.4 | 2.39× faster |
| right shift | 3 elements | 253.8 | 105.8 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,102.9 | 9,213.7 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| signbit | 1,024 elements | 362.1 | 150.6 | 2.40× faster |
| reshape | 3 elements | 414.4 | 172.3 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,750.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 708.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 254.2 | 105.3 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,279.2 | 529.1 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 604.5 | 250.0 | 2.42× faster |
| left shift | 3 elements | 255.4 | 105.6 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 273.1 | 112.9 | 2.42× faster |
| isnan | 3 elements | 240.0 | 99.2 | 2.42× faster |
| copysign | 1,024 elements | 703.7 | 290.6 | 2.42× faster |
| Output reuse: invert | 8 × 3, int64 | 252.1 | 104.1 | 2.42× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,958.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,104.0 | 3,750.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 257.9 | 106.2 | 2.43× faster |
| normalize | 1,024 elements | 1,473.6 | 606.6 | 2.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 106.3 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 375.0 | 2.45× faster |
| count nonzero | 3 elements | 167.1 | 68.3 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,542.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,062.5 | 433.3 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,250.0 | 916.7 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,709.0 | 1,917.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,542.0 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 256.2 | 104.2 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,775.0 | 5,575.0 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,687.5 | 5,533.3 | 2.47× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 5,333.5 | 2.48× faster |
| transpose | 16 × 64 | 238.7 | 96.3 | 2.48× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 266.4 | 107.4 | 2.48× faster |
| unravel index | 3 elements | 466.5 | 187.7 | 2.49× faster |
| maximum | 3 elements | 260.1 | 104.6 | 2.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,662.5 | 5,493.7 | 2.49× faster |
| minimum | 3 elements | 260.2 | 104.6 | 2.49× faster |
| signbit | 3 elements | 232.1 | 93.3 | 2.49× faster |
| square | 3 elements | 235.0 | 94.4 | 2.49× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 102.1 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| transpose | 1 × 3 | 240.0 | 96.0 | 2.50× faster |
| round.decimals | 1,024 elements | 1,970.4 | 787.9 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| isinf | 3 elements | 238.3 | 95.2 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 834.0 | 333.0 | 2.50× faster |
| arccos | 3 elements | 234.5 | 93.6 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 269.3 | 107.3 | 2.51× faster |
| 2D vector component-wise division | pre-existing rows | 264.8 | 105.5 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 166.0 | 2.51× faster |
| sign | 3 elements | 233.6 | 92.9 | 2.51× faster |
| hypot | 3 elements | 258.0 | 102.6 | 2.51× faster |
| column stack | 1,024 elements | 1,885.2 | 747.5 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,554.2 | 3,787.5 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 958.0 | 2.52× faster |
| around.decimals | 1,024 elements | 1,962.3 | 777.5 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 273.5 | 108.3 | 2.53× faster |
| tan | 3 elements | 233.1 | 92.3 | 2.53× faster |
| logical and | 3 elements | 259.3 | 102.6 | 2.53× faster |
| atleast 2d | 1,024 elements | 309.2 | 122.3 | 2.53× faster |
| isscalar | 1,024 elements | 470.4 | 186.0 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 264.4 | 104.5 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| unique: return counts | 512 elements | 7,562.6 | 2,979.2 | 2.54× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 108.3 | 2.54× faster |
| integer negative | 3 elements, int64 | 229.2 | 90.2 | 2.54× faster |
| cos | 3 elements | 234.4 | 92.2 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 257.6 | 101.3 | 2.54× faster |
| isscalar | 3 elements | 471.2 | 185.2 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.0 | 4,479.5 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,231.2 | 875.0 | 2.55× faster |
| sin | 3 elements | 232.2 | 91.0 | 2.55× faster |
| squared distance | 1,024 elements | 979.5 | 383.8 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,062.5 | 2,375.0 | 2.55× faster |
| atleast 2d | 3 elements | 310.2 | 121.5 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 4,479.0 | 2.55× faster |
| positive | 3 elements | 230.9 | 90.4 | 2.55× faster |
| integer positive | 3 elements, int64 | 231.1 | 90.4 | 2.56× faster |
| nonzero | 3 elements | 335.0 | 131.0 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 254.1 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 667.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,468.7 | 573.0 | 2.56× faster |
| bitwise xor | 3 elements | 254.8 | 99.4 | 2.56× faster |
| integer abs | 3 elements, int64 | 229.8 | 89.6 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.4 | 266.7 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.5 | 4,458.0 | 2.58× faster |
| bitwise and | 3 elements | 253.7 | 98.5 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 252.1 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,459.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.6 | 229.1 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 656.2 | 254.1 | 2.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 250.0 | 2.58× faster |
| bitwise invert | 3 elements | 232.3 | 89.9 | 2.58× faster |
| bitwise or | 3 elements | 255.7 | 98.9 | 2.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 141.6 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 420.9 | 2.59× faster |
| sign | 1,024 elements | 979.1 | 376.8 | 2.60× faster |
| integer mod | 3 elements, int64 | 257.1 | 98.9 | 2.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| isfinite | 3 elements | 241.7 | 92.9 | 2.60× faster |
| integer remainder | 3 elements, int64 | 257.1 | 98.8 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 5,166.5 | 2.60× faster |
| integer absolute | 3 elements, int64 | 233.1 | 89.3 | 2.61× faster |
| invert | 3 elements | 231.7 | 88.6 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 916.0 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| operator.right shift | 3 elements | 266.3 | 101.7 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| bitwise not | 3 elements | 231.9 | 88.4 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,812.5 | 4,500.0 | 2.62× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.2 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.5 | 4,500.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 792.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 4,000.0 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 406.2 | 154.1 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 916.5 | 2.64× faster |
| result type | 3 elements | 135.0 | 51.2 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,458.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,882.7 | 709.0 | 2.66× faster |
| arcsin | 1,024 elements | 4,507.1 | 1,692.7 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| operator.left shift | 3 elements | 268.7 | 100.8 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| linalg.norm | 1,024 elements | 831.2 | 310.2 | 2.68× faster |
| searchsorted | 1,024 elements | 8,125.2 | 3,030.6 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 3,792.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 792.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 791.0 | 2.69× faster |
| integer less | 3 elements, int64 | 256.7 | 95.4 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,541.5 | 3,916.0 | 2.69× faster |
| diag | 32 elements | 890.0 | 330.4 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,104.5 | 3,375.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,917.0 | 4,416.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 3,750.0 | 2.70× faster |
| integer equal | 3 elements, int64 | 257.8 | 95.4 | 2.70× faster |
| integer power | 1,024 elements, int64 | 1,817.6 | 672.0 | 2.70× faster |
| integer greater equal | 3 elements, int64 | 258.4 | 95.5 | 2.71× faster |
| integer less equal | 3 elements, int64 | 258.2 | 95.4 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,834.0 | 677.1 | 2.71× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 150.0 | 2.71× faster |
| integer not equal | 3 elements, int64 | 257.6 | 95.1 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| flip | 3 elements | 269.4 | 99.4 | 2.71× faster |
| Arguments: astype dtype | 8 × 3, float64 | 254.1 | 93.7 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| Array method: sum | 1,024 elements | 568.2 | 209.2 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,583.5 | 5,000.0 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,831.1 | 673.6 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 4,812.5 | 2.72× faster |
| Output reuse: mean | 512 × 3, float64 | 5,370.8 | 1,975.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,764.6 | 2,487.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| integer greater | 3 elements, int64 | 258.1 | 94.8 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 750.0 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 229.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 5,000.0 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,817.8 | 666.9 | 2.73× faster |
| sqrt | 3 elements | 224.4 | 82.2 | 2.73× faster |
| operator.floordiv | 3 elements | 268.4 | 98.3 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 792.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 792.0 | 2.73× faster |
| less | 3 elements | 262.5 | 95.9 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.5 | 666.9 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 354.2 | 2.74× faster |
| less equal | 3 elements | 263.0 | 95.9 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.5 | 334.0 | 2.74× faster |
| greater equal | 3 elements | 262.4 | 95.6 | 2.74× faster |
| bool | scalar 3 | 161.2 | 58.7 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,041.0 | 3,291.0 | 2.75× faster |
| negative | 3 elements | 231.9 | 84.4 | 2.75× faster |
| equal | 3 elements | 262.8 | 95.6 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 750.0 | 2.75× faster |
| abs | 3 elements | 233.5 | 84.8 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.0 | 4,792.0 | 2.76× faster |
| flip | 1,024 elements | 267.9 | 97.1 | 2.76× faster |
| greater | 3 elements | 262.5 | 95.1 | 2.76× faster |
| not equal | 3 elements | 263.1 | 95.3 | 2.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.1 | 354.2 | 2.76× faster |
| power | 3 elements | 273.5 | 98.9 | 2.77× faster |
| absolute | 3 elements | 234.0 | 84.6 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,250.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| bool | scalar 1,024 | 162.3 | 58.5 | 2.77× faster |
| pow | 3 elements | 273.7 | 98.6 | 2.78× faster |
| around.decimals | 3 elements | 1,435.8 | 516.5 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,666.5 | 959.0 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.7 | 663.8 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 958.0 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 263.8 | 94.7 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 3,125.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.4 | 612.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.5 | 3,125.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 235.2 | 84.1 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 616.7 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 312.5 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 312.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 833.0 | 2.80× faster |
| column stack | 3 elements | 1,093.5 | 388.8 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.4 | 83.1 | 2.82× faster |
| diagonal | 1 × 3 | 402.7 | 142.7 | 2.82× faster |
| arange | 3 elements | 258.7 | 91.6 | 2.82× faster |
| diagonal | 32 × 32 | 402.5 | 142.5 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 708.0 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| ix  | 1,024 elements | 1,289.9 | 456.0 | 2.83× faster |
| stack | 1,024 elements | 1,570.3 | 555.1 | 2.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,087.5 | 737.5 | 2.83× faster |
| operator.xor | 3 elements | 271.2 | 95.8 | 2.83× faster |
| Array method: astype | 1,024 elements | 648.8 | 229.1 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 525.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.7 | 543.7 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| vstack | 3 elements | 1,176.9 | 414.4 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 572.9 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 271.8 | 95.7 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 272.2 | 95.8 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,437.5 | 1,209.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.3 | 95.3 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 271.6 | 95.4 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 270.5 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 271.8 | 95.4 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.1 | 141.7 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 244.7 | 85.8 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.4 | 95.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 272.3 | 95.4 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 241.6 | 84.6 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,208.0 | 2.86× faster |
| round.decimals | 3 elements | 1,439.4 | 502.7 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 273.0 | 95.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| logical not | 3 elements | 232.6 | 80.7 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 708.0 | 2.88× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,035.5 | 358.4 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 812.5 | 2.90× faster |
| floor divide | 1,024 elements | 5,201.3 | 1,793.1 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| squeeze | 1 × 3 | 193.1 | 66.5 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 229.5 | 2.90× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 604.5 | 208.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,333.0 | 4,583.0 | 2.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 325.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 429.1 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,416.5 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 227.1 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 4,583.0 | 2.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,100.0 | 2,775.0 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 483.4 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 245.2 | 83.6 | 2.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 979.5 | 333.0 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.6 | 616.6 | 2.94× faster |
| random.uniform | 1,024 elements | 5,080.4 | 1,725.4 | 2.94× faster |
| fliplr | 1,024 elements | 229.4 | 77.9 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 791.0 | 2.95× faster |
| matmul | 1,024 elements | 655.4 | 222.2 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 245.7 | 83.2 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 244.6 | 82.8 | 2.95× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.2 | 137.5 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.5 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 242.9 | 82.2 | 2.95× faster |
| Array method: min | 3 elements | 369.1 | 124.9 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,958.5 | 4,375.0 | 2.96× faster |
| Array method: max | 3 elements | 368.4 | 124.2 | 2.97× faster |
| dot | 1,024 elements | 503.0 | 169.4 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,583.0 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 770.5 | 2.97× faster |
| in-place power | 3 elements | 250.0 | 84.0 | 2.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,979.5 | 1,000.0 | 2.98× faster |
| fliplr | 3 elements | 229.2 | 76.9 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 4,541.0 | 2.98× faster |
| diag | 3 elements | 645.4 | 216.3 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 245.6 | 82.3 | 2.98× faster |
| array equiv | 3 elements | 913.1 | 305.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| floor | 3 elements | 232.4 | 77.6 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| ix  | 3 elements | 1,306.7 | 435.1 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| ceil | 3 elements | 232.9 | 77.4 | 3.01× faster |
| array | 1,024 elements | 20,039.2 | 6,656.2 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,800.8 | 1,593.1 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 4,375.0 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 245.8 | 3.02× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 1,812.5 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| linalg.det | 32 × 32 | 4,823.5 | 1,593.8 | 3.03× faster |
| Output reuse: round | 512 × 3, float64 | 808.4 | 266.7 | 3.03× faster |
| inner | 1,024 elements | 612.1 | 201.9 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.3 | 1,558.3 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.0 | 4,375.0 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,645.8 | 541.6 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 792.0 | 3.05× faster |
| eye | 32 × 32 | 971.0 | 317.9 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 993.7 | 325.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,937.5 | 3,250.0 | 3.06× faster |
| diff | 1,024 elements | 1,330.4 | 434.8 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,662.5 | 541.7 | 3.07× faster |
| Arguments: full like shape | 512 × 3, float64 | 973.0 | 316.6 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| hstack | 1,024 elements | 1,129.4 | 366.5 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,500.0 | 3.08× faster |
| add | 3 elements | 259.1 | 84.0 | 3.08× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 229.5 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| random.rand | 3 elements | 343.7 | 111.0 | 3.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.3 | 3.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 943.7 | 304.2 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 958.0 | 3.11× faster |
| broadcast arrays | 3 elements | 750.4 | 240.4 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 479.5 | 3.13× faster |
| Array method: prod | 3 elements | 438.1 | 139.8 | 3.13× faster |
| Arguments: take clip | 8 × 3, float64 | 731.3 | 233.3 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 3,625.0 | 3.14× faster |
| broadcast arrays | 1,024 elements | 750.8 | 239.2 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 708.3 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,458.5 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 687.5 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 583.0 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 3,625.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 519.2 | 164.6 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.0 | 3,625.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 792.0 | 3.16× faster |
| hypot | 1,024 elements | 2,274.8 | 719.7 | 3.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.1 | 1,091.7 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,477.0 | 2,362.5 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.9 | 306.3 | 3.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 3,625.0 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.5 | 917.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 250.0 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 209.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 322.5 | 101.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 323.7 | 101.3 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,302.1 | 1,970.9 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,479.5 | 1,709.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| positive | 1,024 elements | 629.7 | 196.3 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,137.5 | 354.1 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,395.5 | 4,166.5 | 3.22× faster |
| not equal | 1,024 elements | 671.9 | 208.9 | 3.22× faster |
| distance | 1,024 elements | 1,325.6 | 412.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 958.0 | 3.22× faster |
| less equal | 1,024 elements | 672.6 | 209.0 | 3.22× faster |
| less | 1,024 elements | 671.8 | 208.7 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 479.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| subtract | 3 elements | 255.6 | 79.3 | 3.22× faster |
| equal | 1,024 elements | 672.8 | 208.7 | 3.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,020.8 | 3.22× faster |
| greater equal | 1,024 elements | 672.9 | 208.6 | 3.23× faster |
| greater | 1,024 elements | 673.0 | 208.6 | 3.23× faster |
| flatnonzero | 3 elements | 579.0 | 179.2 | 3.23× faster |
| logical xor | 1,024 elements | 973.9 | 301.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,187.5 | 2,834.0 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,189.5 | 675.0 | 3.24× faster |
| 3D vector negation | pre-existing rows | 245.6 | 75.7 | 3.24× faster |
| multiply | 3 elements | 258.0 | 79.3 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.5 | 3.26× faster |
| 2D vector negation | pre-existing rows | 245.4 | 75.3 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.0 | 166.0 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,312.5 | 4,084.0 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 625.0 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,771.0 | 3,604.5 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 229.5 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 370.8 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 13,970.0 | 4,265.1 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 3,625.0 | 3.28× faster |
| squared length | 1,024 elements | 524.3 | 160.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 750.0 | 3.28× faster |
| array equiv | 1,024 elements | 1,380.0 | 420.8 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,958.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,485.5 | 1,365.5 | 3.28× faster |
| moveaxis | 16 × 64 | 1,558.8 | 474.2 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 583.0 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,854.5 | 3,604.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,292.0 | 1,000.0 | 3.29× faster |
| moveaxis | 1 × 3 | 1,561.2 | 474.2 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 708.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,175.0 | 1,566.7 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,708.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,104.0 | 3,959.0 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 354.2 | 3.32× faster |
| count nonzero | 1,024 elements | 512.3 | 154.4 | 3.32× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,668.8 | 804.2 | 3.32× faster |
| array equal | 3 elements | 776.7 | 234.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,895.5 | 3,583.0 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,771.0 | 834.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,708.5 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.0 | 125.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 125.0 | 3.33× faster |
| eye | 2 × 2 | 671.2 | 201.5 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 2,708.0 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 917.0 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 666.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 542.0 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| trace | 32 × 32 | 692.5 | 204.0 | 3.39× faster |
| all | 1,024 elements | 1,479.1 | 435.3 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 833.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,733.3 | 1,391.7 | 3.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,277.1 | 375.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.5 | 1,792.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,687.5 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 562.5 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,137.5 | 333.4 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 708.0 | 3.41× faster |
| rollaxis | 16 × 64 | 389.2 | 114.0 | 3.41× faster |
| rollaxis | 1 × 3 | 388.3 | 113.7 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,791.0 | 3.42× faster |
| 3D vector addition | pre-existing rows | 275.7 | 80.6 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,504.2 | 439.6 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| vecdot | 1,024 elements | 624.4 | 181.9 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 666.5 | 3.44× faster |
| int64 | scalar 1,024 | 188.5 | 54.8 | 3.44× faster |
| full | 1,024 elements | 632.1 | 183.7 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,792.0 | 3.44× faster |
| intp | scalar 3 | 190.0 | 55.2 | 3.44× faster |
| int64 | scalar 3 | 188.7 | 54.8 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.1 | 2,541.7 | 3.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,521.0 | 1,312.5 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 459.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,666.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,312.5 | 958.0 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,312.5 | 958.0 | 3.46× faster |
| intp | scalar 1,024 | 190.2 | 55.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,749.2 | 505.6 | 3.46× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 216.7 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| 2D vector addition | pre-existing rows | 274.6 | 79.3 | 3.46× faster |
| operator.matmul | 1,024 elements | 670.2 | 193.1 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,333.0 | 959.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,750.0 | 3.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.9 | 645.8 | 3.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,041.0 | 3.48× faster |
| logical or | 1,024 elements | 1,060.6 | 304.1 | 3.49× faster |
| diff | 3 elements | 1,133.5 | 324.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,834.0 | 3.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 437.5 | 125.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,416.5 | 1,833.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 208.0 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 208.0 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 422.9 | 120.4 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.0 | 1,625.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,709.0 | 1,625.0 | 3.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,250.0 | 3.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 125.0 | 3.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,333.5 | 1,792.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 618.7 | 175.0 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.5 | 3.54× faster |
| full like | 1,024 elements | 731.9 | 206.5 | 3.54× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.9 | 266.6 | 3.55× faster |
| divmod | 3 elements | 610.6 | 172.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,334.8 | 1,781.7 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 250.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,229.5 | 625.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,062.5 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 583.5 | 3.57× faster |
| array equal | 1,024 elements | 1,251.2 | 350.4 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 583.0 | 3.57× faster |
| 3D vector subtraction | pre-existing rows | 271.3 | 75.9 | 3.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,625.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,558.3 | 433.3 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,604.5 | 3.61× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.2 | 76.5 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,500.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.0 | 1,792.0 | 3.62× faster |
| 2D vector subtraction | pre-existing rows | 269.6 | 74.4 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| where | 1,024 elements | 1,043.8 | 287.6 | 3.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 112.5 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,625.0 | 2,375.0 | 3.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.2 | 262.5 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,158.4 | 1,968.7 | 3.64× faster |
| trace | 1 × 3 | 686.9 | 188.8 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,745.8 | 1,304.2 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,041.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 834.0 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 833.5 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,666.5 | 2,375.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 959.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 959.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 833.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,604.5 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,239.6 | 1,975.0 | 3.67× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.0 | 74.7 | 3.67× faster |
| Array method: any | 3 elements | 745.0 | 203.1 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,850.0 | 504.2 | 3.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,191.7 | 6,583.3 | 3.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 833.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.5 | 1,584.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,652.1 | 1,804.2 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,604.5 | 2,875.0 | 3.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,235.4 | 6,568.7 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.0 | 1,750.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 110.4 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.0 | 1,750.0 | 3.70× faster |
| isneginf | 1,024 elements | 1,151.5 | 310.6 | 3.71× faster |
| identity | 32 × 32 | 1,218.3 | 328.5 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,000.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,459.0 | 3.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,167.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,458.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.8 | 452.1 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 520.5 | 3.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 916.5 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,775.0 | 6,562.5 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 750.0 | 3.78× faster |
| take | 3 elements | 590.8 | 156.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 583.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 583.0 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,858.3 | 6,558.4 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 208.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| ones | 1,024 elements | 703.0 | 185.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 833.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,104.5 | 1,604.5 | 3.80× faster |
| repeat | 1,024 elements | 1,281.0 | 336.5 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,625.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,188.0 | 1,625.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 917.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,500.0 | 3.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,375.0 | 6,616.7 | 3.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.6 | 108.4 | 3.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 584.0 | 3.85× faster |
| stack | 3 elements | 1,222.6 | 317.3 | 3.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,541.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,479.2 | 1,420.8 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 416.0 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,500.0 | 6,608.3 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 917.0 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.2 | 1,418.7 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 916.5 | 3.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 167.0 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.1 | 130.6 | 3.87× faster |
| around | 1,024 elements | 787.9 | 203.5 | 3.87× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 825.0 | 212.5 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.4 | 991.7 | 3.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,660.4 | 6,587.5 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.4 | 132.8 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.6 | 208.4 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.4 | 133.8 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,837.5 | 6,570.9 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,584.0 | 3.93× faster |
| expand dims | 3 elements | 911.0 | 231.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.0 | 3.94× faster |
| expand dims | 1,024 elements | 914.0 | 231.7 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.1 | 133.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| ravel multi index | 3 elements | 598.5 | 151.0 | 3.96× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 245.8 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,106.3 | 1,537.5 | 3.97× faster |
| round | 1,024 elements | 772.5 | 194.4 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,146.0 | 1,042.0 | 3.98× faster |
| broadcast shapes | 1,024 elements | 746.9 | 187.7 | 3.98× faster |
| integer true divide | 3 elements, int64 | 531.9 | 133.4 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 167.0 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.5 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.5 | 167.0 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| broadcast shapes | 3 elements | 747.3 | 187.1 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,666.0 | 417.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,166.0 | 1,042.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 791.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.9 | 134.8 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,608.3 | 400.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.0 | 112.5 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,333.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.2 | 135.4 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.5 | 131.2 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,374.5 | 834.0 | 4.05× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.9 | 410.4 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 158.3 | 4.08× faster |
| in-place mod | 1,024 elements | 2,041.0 | 500.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.7 | 134.4 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.9 | 127.2 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,395.5 | 2,541.5 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| integer divide | 3 elements, int64 | 547.2 | 133.6 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.0 | 127.9 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.3 | 127.9 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.9 | 124.6 | 4.12× faster |
| argmax | 1,024 elements | 1,299.2 | 314.6 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 2,520.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| fromiter | 1,024 elements | 11,788.5 | 2,836.7 | 4.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 400.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 250.0 | 4.16× faster |
| in-place floor divide | 3 elements | 520.5 | 125.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 468.7 | 112.5 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 750.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 750.0 | 4.17× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 231.3 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,395.5 | 1,291.0 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| cumsum | 1,024 elements | 4,462.9 | 1,066.3 | 4.19× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,020.5 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 209.0 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,666.5 | 875.0 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,202.1 | 760.4 | 4.21× faster |
| identity | 2 × 2 | 902.1 | 214.2 | 4.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 875.0 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.7 | 129.0 | 4.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,688.0 | 875.0 | 4.21× faster |
| Array method: sum | 3 elements | 373.6 | 88.6 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| interp.unordered | 3 elements | 507.1 | 120.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 542.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,867.1 | 4,697.4 | 4.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 458.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.1 | 129.7 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.5 | 129.5 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 777.1 | 183.4 | 4.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 708.0 | 4.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 495.8 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 795.8 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.9 | 126.3 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,137.5 | 266.7 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,666.0 | 625.0 | 4.27× faster |
| ptp | 1,024 elements | 1,507.3 | 353.3 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 166.0 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,254.1 | 758.3 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 483.3 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.2 | 327.0 | 4.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 834.0 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,164.6 | 270.8 | 4.30× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,437.5 | 333.0 | 4.32× faster |
| interp | 3 elements | 496.7 | 115.0 | 4.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 791.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,390.2 | 321.5 | 4.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,312.5 | 1,458.5 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 875.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| bincount | 1,024 elements | 1,547.5 | 356.3 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,107.3 | 4,620.2 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 584.0 | 4.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,729.5 | 625.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 183.4 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 583.5 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 312.5 | 4.40× faster |
| array split | 1,024 elements | 3,517.9 | 799.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 2,167.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 208.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 208.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 916.5 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 556.4 | 126.1 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 792.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,146.0 | 708.0 | 4.44× faster |
| meshgrid | two 3-element vectors | 5,822.9 | 1,306.5 | 4.46× faster |
| Arguments: full like shape | 8 × 3, float64 | 837.5 | 187.5 | 4.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.5 | 583.0 | 4.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,256.2 | 952.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,042.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,666.0 | 1,041.0 | 4.48× faster |
| split | 1,024 elements | 3,845.8 | 856.3 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 291.5 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 291.0 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.9 | 462.5 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,006.2 | 1,100.0 | 4.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,106.3 | 462.5 | 4.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 1,041.0 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 583.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 291.5 | 4.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,771.0 | 1,042.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 500.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| array split | 3 elements | 3,047.9 | 662.9 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 520.5 | 4.60× faster |
| prod | 1,024 elements | 2,167.7 | 470.2 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.9 | 97.2 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,048.3 | 442.1 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,709.0 | 584.0 | 4.64× faster |
| broadcast to | 1,024 elements | 1,400.0 | 301.3 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 291.5 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,354.5 | 291.5 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.1 | 97.3 | 4.66× faster |
| broadcast to | 3 elements | 1,402.3 | 301.0 | 4.66× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,104.5 | 2,167.0 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| split | 3 elements | 3,370.2 | 721.5 | 4.67× faster |
| ones like | 1,024 elements | 860.8 | 183.7 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,843.8 | 1,458.3 | 4.69× faster |
| 2D vector addition | existing row, tuple as left operand | 454.2 | 96.6 | 4.70× faster |
| zeros like | 1,024 elements | 793.7 | 168.8 | 4.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 916.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 584.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 416.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| full | 3 elements | 474.0 | 100.4 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,583.4 | 545.8 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.7 | 94.9 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D vector addition | existing row, tuple as right operand | 451.8 | 95.0 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,264.6 | 475.0 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.3 | 92.1 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.0 | 93.3 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,792.0 | 583.0 | 4.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 604.5 | 4.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 917.0 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,358.3 | 283.3 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.8 | 441.7 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.9 | 98.4 | 4.82× faster |
| matmul | 3 elements | 516.6 | 107.2 | 4.82× faster |
| where | 3 elements | 520.4 | 107.9 | 4.82× faster |
| full like | 3 elements | 575.6 | 119.2 | 4.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 625.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,877.1 | 1,008.4 | 4.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,079.1 | 6,837.5 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.0 | 91.0 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 808.4 | 166.7 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 166.7 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.2 | 98.3 | 4.85× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,608.3 | 331.2 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,917.0 | 2,041.0 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 583.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,229.0 | 458.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 709.0 | 4.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.5 | 917.0 | 4.88× faster |
| vecdot | 3 elements | 469.8 | 96.0 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 395.5 | 4.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 708.5 | 4.91× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 2,000.0 | 4.92× faster |
| 3D vector addition | existing row, tuple as right operand | 475.4 | 96.6 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.2 | 93.8 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 708.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 581.3 | 4.95× faster |
| sum | 1,024 elements | 1,047.0 | 211.2 | 4.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.0 | 916.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.8 | 95.7 | 4.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 604.5 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 477.0 | 95.9 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.4 | 94.6 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 916.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| mod | 1,024 elements | 5,205.7 | 1,038.4 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.6 | 92.7 | 5.02× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 542.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 479.5 | 5.04× faster |
| repeat | 3 elements | 563.5 | 111.7 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,841.7 | 5,900.0 | 5.06× faster |
| remainder | 1,024 elements | 5,256.9 | 1,038.5 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,831.3 | 558.4 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 583.5 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.5 | 5.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.3 | 154.2 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,771.0 | 541.0 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 441.7 | 5.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,837.5 | 358.3 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 583.5 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.5 | 895.5 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 417.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.0 | 500.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,687.5 | 325.0 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 494.6 | 95.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 120.8 | 5.21× faster |
| amax | 1,024 elements | 922.2 | 176.8 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 291.5 | 5.22× faster |
| amin | 1,024 elements | 916.4 | 175.5 | 5.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,114.6 | 1,170.9 | 5.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 854.2 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 458.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,602.1 | 5,835.4 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,291.0 | 625.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,885.0 | 356.3 | 5.29× faster |
| flatnonzero | 1,024 elements | 2,629.6 | 496.7 | 5.29× faster |
| nonzero | 1,024 elements | 2,381.0 | 449.6 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.9 | 57.1 | 5.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,402.1 | 450.0 | 5.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.0 | 1,792.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.5 | 854.5 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 270.5 | 5.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 279.2 | 5.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 542.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,000.0 | 5.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 500.0 | 5.46× faster |
| Array method: all | 3 elements | 645.5 | 118.1 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 708.4 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| random.randint | 1,024 elements | 8,452.3 | 1,539.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.1 | 5.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 520.5 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 791.5 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 791.0 | 5.53× faster |
| Array method: any | 1,024 elements | 1,123.8 | 202.9 | 5.54× faster |
| ravel multi index | 1,024 elements | 3,610.6 | 649.4 | 5.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,800.0 | 502.0 | 5.58× faster |
| interp.unordered | 1,024 elements | 51,996.0 | 9,314.4 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,002.1 | 537.5 | 5.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,514.5 | 270.9 | 5.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,537.5 | 275.0 | 5.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 625.0 | 5.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,521.0 | 270.5 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 135.4 | 5.63× faster |
| deg2rad | 1,024 elements | 1,271.0 | 225.2 | 5.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,422.9 | 779.1 | 5.68× faster |
| argmax | 3 elements | 607.5 | 106.7 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| argmin | 3 elements | 610.8 | 107.1 | 5.70× faster |
| radians | 1,024 elements | 1,269.0 | 222.3 | 5.71× faster |
| tile | 1,024 elements | 1,880.8 | 327.7 | 5.74× faster |
| degrees | 1,024 elements | 1,271.0 | 221.4 | 5.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,722.9 | 648.0 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,833.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,150.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,079.2 | 1,220.8 | 5.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,146.0 | 541.5 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 500.0 | 5.83× faster |
| rad2deg | 1,024 elements | 1,269.6 | 217.2 | 5.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,208.4 | 377.1 | 5.86× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,150.0 | 366.7 | 5.86× faster |
| fabs | 1,024 elements | 1,286.5 | 217.5 | 5.91× faster |
| inner | 3 elements | 467.7 | 79.0 | 5.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,185.5 | 200.0 | 5.93× faster |
| Array method: mean | 3 elements | 1,189.2 | 200.6 | 5.93× faster |
| argwhere | 1,024 elements | 3,767.3 | 635.4 | 5.93× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 500.0 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,385.4 | 400.0 | 5.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 667.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| searchsorted | 3 elements | 570.2 | 95.0 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,202.0 | 200.0 | 6.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,771.0 | 792.0 | 6.02× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,520.5 | 583.0 | 6.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,270.5 | 541.0 | 6.05× faster |
| unique: return index | 512 elements | 13,745.8 | 2,260.4 | 6.08× faster |
| operator.matmul | 3 elements | 515.0 | 84.6 | 6.09× faster |
| hstack | 3 elements | 821.6 | 134.7 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 287.5 | 6.13× faster |
| argsort | 3 elements, non-monotonic | 707.5 | 115.2 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| around | 3 elements | 617.9 | 100.2 | 6.17× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.5 | 283.3 | 6.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,589.6 | 414.5 | 6.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 416.0 | 6.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,348.0 | 531.3 | 6.30× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,106.3 | 175.0 | 6.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 459.0 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 542.0 | 6.38× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,083.4 | 1,579.1 | 6.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,358.3 | 6.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 625.0 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 416.5 | 6.40× faster |
| mean | 1,024 elements | 1,577.9 | 245.2 | 6.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.2 | 179.2 | 6.44× faster |
| linspace: dtype=int64 | 512 samples | 3,733.3 | 579.2 | 6.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 542.0 | 6.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 791.5 | 6.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 542.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,245.8 | 191.7 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 416.5 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.5 | 416.0 | 6.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.1 | 854.1 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 364.0 | 55.3 | 6.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 365.2 | 55.2 | 6.62× faster |
| diagflat | 32 elements | 2,464.8 | 372.3 | 6.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,839.6 | 1,179.2 | 6.65× faster |
| unique: return index | 8 elements | 2,637.5 | 395.8 | 6.66× faster |
| 2D vector dot product | pre-existing rows | 363.5 | 54.5 | 6.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 779.2 | 6.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 137.5 | 6.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 229.5 | 6.72× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.3 | 183.3 | 6.73× faster |
| ones | 3 elements | 538.7 | 79.9 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| round | 3 elements | 589.3 | 86.9 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 137.5 | 6.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,164.6 | 170.8 | 6.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 150.0 | 6.83× faster |
| Arguments: unique options | 512 elements | 20,218.7 | 2,945.9 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Output reuse: all | 512 × 3, float64 | 4,525.0 | 658.3 | 6.87× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,145.9 | 166.6 | 6.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 500.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 292.0 | 6.92× faster |
| ones like | 3 elements | 691.0 | 99.6 | 6.94× faster |
| take | 1,024 elements | 2,903.3 | 417.3 | 6.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.5 | 458.0 | 6.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,620.8 | 1,808.4 | 6.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,193.8 | 170.8 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 292.0 | 6.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,495.8 | 356.3 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,585.8 | 1,363.3 | 7.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,937.5 | 417.0 | 7.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 667.0 | 7.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,327.1 | 1,745.8 | 7.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,275.0 | 1,737.5 | 7.06× faster |
| 3D vector squared length | pre-existing rows | 381.3 | 53.9 | 7.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,160.5 | 304.2 | 7.10× faster |
| squared length | 3 elements | 382.5 | 53.8 | 7.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 133.3 | 7.13× faster |
| argmin | 1,024 elements | 1,298.1 | 182.1 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,395.8 | 475.0 | 7.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 250.0 | 7.17× faster |
| 2D vector squared length | pre-existing rows | 381.5 | 53.1 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 417.0 | 7.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,333.0 | 458.0 | 7.28× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,472.9 | 339.6 | 7.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,625.0 | 1,583.0 | 7.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 458.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| linspace: dtype=float64 | 8 samples | 2,583.3 | 350.0 | 7.38× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,837.5 | 383.4 | 7.40× faster |
| allclose | 1,024 elements | 10,589.2 | 1,427.9 | 7.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 237.5 | 7.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 375.0 | 7.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,562.5 | 6,787.5 | 7.45× faster |
| linspace: dtype=int64 | 8 samples | 2,991.7 | 400.0 | 7.48× faster |
| outer | 3 elements | 1,081.3 | 143.5 | 7.54× faster |
| ptp | 3 elements | 1,311.7 | 174.0 | 7.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 458.0 | 7.55× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 125.0 | 7.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.0 | 417.0 | 7.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,047.9 | 1,579.2 | 7.63× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 195.9 | 7.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 500.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| cumsum | 3 elements | 855.0 | 111.5 | 7.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 195.9 | 7.70× faster |
| isposinf | 1,024 elements | 1,471.2 | 190.2 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.8 | 149.0 | 7.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,112.5 | 2,708.3 | 7.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 104.1 | 7.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 458.0 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,173.5 | 532.1 | 7.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 416.5 | 7.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 167.0 | 7.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 291.5 | 7.86× faster |
| random.uniform | 3 elements | 1,054.8 | 133.3 | 7.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 416.0 | 7.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 667.0 | 8.00× faster |
| squared distance | 3 elements | 625.4 | 77.5 | 8.07× faster |
| Arguments: interp period | 8 elements | 5,527.1 | 683.4 | 8.09× faster |
| outer | 1,024 elements | 8,668.1 | 1,070.6 | 8.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,627.1 | 200.0 | 8.14× faster |
| linspace: retstep=True | 512 samples | 2,814.6 | 345.8 | 8.14× faster |
| prod | 3 elements | 849.8 | 104.0 | 8.17× faster |
| var | 1,024 elements | 5,133.5 | 627.1 | 8.19× faster |
| zeros like | 3 elements | 634.3 | 77.3 | 8.21× faster |
| 3D vector squared distance | pre-existing rows | 636.0 | 77.4 | 8.22× faster |
| linspace: endpoint=False | 512 samples | 2,637.5 | 320.8 | 8.22× faster |
| std | 1,024 elements | 5,415.8 | 657.1 | 8.24× faster |
| diagflat | 3 elements | 2,183.1 | 263.8 | 8.28× faster |
| cross | 1,024 × 3 | 14,867.1 | 1,795.8 | 8.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.0 | 208.5 | 8.29× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,625.0 | 195.8 | 8.30× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 116.7 | 8.32× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,521.0 | 1,375.0 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 631.1 | 75.2 | 8.39× faster |
| Output reuse: any | 512 × 3, float64 | 4,200.0 | 500.0 | 8.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 145.8 | 8.40× faster |
| isneginf | 3 elements | 782.7 | 93.1 | 8.41× faster |
| linspace: dtype=bool | 8 samples | 2,768.7 | 329.2 | 8.41× faster |
| indices | 2 × 2 | 1,488.5 | 176.5 | 8.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,518.7 | 645.9 | 8.54× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,175.0 | 137.5 | 8.55× faster |
| linspace: retstep=True | 8 samples | 2,404.2 | 279.2 | 8.61× faster |
| Output reuse: take | 512 × 3, float64 | 3,889.6 | 447.9 | 8.68× faster |
| cumprod | 3 elements | 815.7 | 93.9 | 8.69× faster |
| any | 3 elements | 1,112.5 | 127.9 | 8.70× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,097.9 | 125.0 | 8.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 208.0 | 8.81× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.0 | 8.81× faster |
| linspace: endpoint=False | 8 samples | 2,231.2 | 250.0 | 8.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,158.3 | 2,225.0 | 9.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 458.0 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| distance | 3 elements | 957.5 | 104.4 | 9.17× faster |
| interp.periodic | 3 elements | 5,160.0 | 561.7 | 9.19× faster |
| 3D vector distance | pre-existing rows | 963.8 | 104.5 | 9.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,193.7 | 129.2 | 9.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.4 | 362.5 | 9.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 458.0 | 9.28× faster |
| amax | 3 elements | 821.3 | 88.0 | 9.33× faster |
| 2D vector distance | pre-existing rows | 950.8 | 101.5 | 9.37× faster |
| sum | 3 elements | 849.2 | 90.5 | 9.38× faster |
| linspace | 1,024 elements | 2,954.2 | 313.2 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.5 | 645.5 | 9.55× faster |
| amin | 3 elements | 821.5 | 85.5 | 9.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,183.3 | 225.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 625.0 | 9.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,645.8 | 166.7 | 9.87× faster |
| clip | 3 elements | 1,153.5 | 116.8 | 9.88× faster |
| roll | 1,024 elements | 3,477.3 | 349.0 | 9.96× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.7 | 104.1 | 10.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.5 | 604.5 | 10.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 625.0 | 10.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,416.5 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,479.5 | 625.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,479.5 | 625.0 | 10.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,806.2 | 170.9 | 10.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,116.7 | 200.0 | 10.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,254.2 | 677.1 | 10.71× faster |
| isposinf | 3 elements | 1,012.7 | 93.1 | 10.88× faster |
| mean | 3 elements | 1,366.5 | 124.8 | 10.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,689.6 | 154.2 | 10.96× faster |
| 3D vector length (norm) | pre-existing rows | 680.6 | 61.7 | 11.03× faster |
| linalg.norm | 3 elements | 688.9 | 61.7 | 11.17× faster |
| 2D vector length (norm) | pre-existing rows | 678.1 | 60.7 | 11.17× faster |
| random.randint | 3 elements | 2,153.7 | 190.8 | 11.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| interp | 1,024 elements | 4,857.3 | 417.7 | 11.63× faster |
| nansum | 3 elements, finite/NaN | 2,132.3 | 181.9 | 11.72× faster |
| any | 1,024 elements | 1,503.5 | 127.5 | 11.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,993.8 | 1,266.7 | 11.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 479.5 | 12.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 250.0 | 12.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| all | 3 elements | 1,055.7 | 85.3 | 12.38× faster |
| Output reuse: var | 8 × 3, float64 | 5,145.8 | 412.5 | 12.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 459.0 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,791.5 | 458.5 | 12.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.5 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,435.4 | 350.0 | 12.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,541.6 | 200.0 | 12.71× faster |
| determinant | 3 × 3 | 1,427.1 | 110.6 | 12.90× faster |
| linalg.det | 3 × 3 | 1,429.7 | 110.6 | 12.93× faster |
| roll | 3 elements | 3,288.1 | 250.6 | 13.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,812.5 | 2,325.0 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.5 | 13.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,146.0 | 458.0 | 13.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,425.0 | 404.2 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.5 | 13.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 458.0 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,645.8 | 566.7 | 13.49× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,468.7 | 2,304.1 | 13.66× faster |
| argwhere | 3 elements | 1,254.6 | 91.2 | 13.76× faster |
| tile | 3 elements | 1,621.5 | 116.5 | 13.92× faster |
| linspace | 3 elements | 2,254.7 | 160.6 | 14.04× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,881.2 | 133.3 | 14.11× faster |
| Arguments: unique equal nan | 8 elements | 4,360.4 | 308.3 | 14.14× faster |
| normalize | 3 elements | 1,080.7 | 76.0 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.0 | 14.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.5 | 375.0 | 14.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,375.0 | 375.0 | 14.33× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,945.8 | 2,329.2 | 14.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 208.5 | 14.59× faster |
| 3D vector normalization | pre-existing rows | 1,112.7 | 76.2 | 14.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,795.8 | 1,883.3 | 14.76× faster |
| 2D vector normalization | pre-existing rows | 1,111.6 | 74.9 | 14.84× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,047.9 | 1,879.2 | 14.93× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,772.9 | 450.0 | 15.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,295.8 | 350.0 | 15.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,075.0 | 1,852.1 | 15.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.5 | 333.0 | 15.27× faster |
| Arguments: unique options | 8 elements | 7,641.7 | 500.0 | 15.28× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,304.2 | 1,850.0 | 15.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 375.0 | 15.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,804.1 | 814.6 | 15.72× faster |
| Arguments: var correction | 8 × 3, float64 | 5,175.0 | 329.1 | 15.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,908.3 | 437.5 | 15.79× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,308.4 | 145.9 | 15.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,635.4 | 1,604.2 | 15.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 333.0 | 16.02× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,947.9 | 1,610.4 | 16.11× faster |
| nanmax | 3 elements, finite/NaN | 1,512.7 | 93.7 | 16.14× faster |
| nanmin | 3 elements, finite/NaN | 1,512.5 | 92.9 | 16.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 208.0 | 16.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,520.5 | 334.0 | 16.53× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,240.8 | 1,637.7 | 16.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,562.5 | 1,587.5 | 16.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,645.5 | 333.0 | 16.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,854.1 | 1,583.3 | 16.96× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,104.2 | 300.0 | 17.01× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.5 | 292.0 | 17.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 334.0 | 17.09× faster |
| random.seed | seed value | 1,513.7 | 87.9 | 17.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,587.5 | 316.6 | 17.65× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,404.2 | 297.9 | 18.14× faster |
| Arguments: std correction | 8 × 3, float64 | 5,472.9 | 300.0 | 18.24× faster |
| Array protocol: contains | 3 int64 elements | 959.7 | 50.5 | 19.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,447.9 | 700.0 | 19.21× faster |
| unique | 3 elements | 3,708.0 | 182.6 | 20.31× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,960.4 | 2,300.0 | 22.59× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,877.1 | 608.4 | 26.10× faster |
| unique | 1,024 elements | 13,632.9 | 522.3 | 26.10× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,171.7 | 1,303.5 | 28.52× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,929.1 | 612.5 | 29.27× faster |
| unique: axis=0, return index | 8 × 2 | 13,050.0 | 437.5 | 29.83× faster |
| unique: axis=0, return counts | 512 × 2 | 125,602.0 | 3,954.2 | 31.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,714.6 | 5,400.0 | 31.80× faster |
| unique: axis=0, return counts | 8 × 2 | 14,700.0 | 441.7 | 33.28× faster |
| isclose | 3 elements | 7,370.6 | 216.0 | 34.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,254.2 | 4,006.2 | 35.26× faster |
| std | 3 elements | 4,716.5 | 125.2 | 37.67× faster |
| unique: axis=0, return index | 512 × 2 | 134,308.3 | 3,389.6 | 39.62× faster |
| var | 3 elements | 4,391.0 | 95.0 | 46.22× faster |
| allclose | 3 elements | 8,249.2 | 124.0 | 66.53× faster |
| 3D vector cross product | pre-existing rows | 9,518.5 | 80.8 | 117.80× faster |
| cross | 3 elements | 9,542.3 | 80.7 | 118.24× faster |
| Array protocol: repr | 3 int64 elements | 10,005.2 | 81.5 | 122.76× faster |
| coplanar | 4 points | 11,705.2 | 51.7 | 226.41× faster |
| coplanar | 1,024 points | 693,755.6 | 1,084.0 | 640.00× faster |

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

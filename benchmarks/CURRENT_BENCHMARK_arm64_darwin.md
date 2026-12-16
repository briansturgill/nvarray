# nvarray full benchmark (arm64, darwin)

**2026-12-16 08:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.32× faster** · Average nvarray vs NumPy: **4.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,750.4 | 2,806.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,983.4 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.1 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.1 | 38.1 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| Array method: reshape | 1,024 elements | 140.5 | 140.4 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,925.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.5 | 208.8 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.9 | 11,837.5 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.1 | 195.4 | 1.03× faster |
| ascontiguousarray | 1,024 elements | 61.5 | 59.2 | 1.04× faster |
| ascontiguousarray | 3 elements | 61.9 | 59.4 | 1.04× faster |
| asarray | 3 elements | 61.5 | 58.5 | 1.05× faster |
| asarray | 1,024 elements | 61.7 | 58.1 | 1.06× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,834.6 | 10,652.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,294.6 | 46,544.6 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 91.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,516.5 | 51,215.8 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,697.9 | 58,202.3 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.1 | 1,075.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,638.3 | 38,321.0 | 1.16× faster |
| Array method: transpose | 3 elements | 152.5 | 129.4 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 154.0 | 129.2 | 1.19× faster |
| Array method: reshape | 3 elements | 140.8 | 117.5 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 106.3 | 87.5 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.0 | 137.5 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,306.3 | 5,016.6 | 1.26× faster |
| arcsinh | 1,024 elements | 7,268.5 | 5,681.9 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,316.7 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,789.6 | 5,250.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 104.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 708.0 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 17,020.5 | 1.30× faster |
| Array method: ravel | 3 elements | 96.2 | 74.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 96.2 | 74.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 577.1 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,770.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 237.5 | 176.5 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.2 | 1,078.8 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,564.6 | 11,304.2 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,595.8 | 11,295.9 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,812.5 | 11,370.9 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,292.0 | 1.40× faster |
| float64 | scalar 1,024 | 87.3 | 61.9 | 1.41× faster |
| float64 | scalar 3 | 87.1 | 61.7 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 220.8 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,063.8 | 1,407.4 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,167.0 | 1.48× faster |
| nvarray | 1,024 elements | 236.8 | 160.4 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 320.8 | 216.7 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.8 | 216.7 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 331.2 | 220.8 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 5,000.0 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.8 | 212.5 | 1.51× faster |
| sqrt | 1,024 elements | 596.2 | 393.3 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 225.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.5 | 204.2 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| log | 1,024 elements | 3,248.5 | 2,105.4 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 6,166.5 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 667.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 870.9 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| empty | 1,024 elements | 141.8 | 90.1 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,875.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.2 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,939.6 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| maximum | 1,024 elements | 496.7 | 309.3 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.2 | 733.4 | 1.61× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.5 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,750.0 | 1.63× faster |
| zeros | 3 elements | 122.4 | 75.0 | 1.63× faster |
| minimum | 1,024 elements | 496.9 | 304.3 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.6 | 1.64× faster |
| empty | 3 elements | 115.9 | 70.6 | 1.64× faster |
| nvarray | 3 elements | 122.5 | 74.6 | 1.64× faster |
| array | 3 elements | 220.6 | 134.2 | 1.64× faster |
| iterable | 3 elements | 99.0 | 60.0 | 1.65× faster |
| sqrt out | 512 elements | 427.0 | 258.4 | 1.65× faster |
| Array method: copy | 1,024 elements | 333.9 | 201.5 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,843.7 | 1.67× faster |
| Array method: flatten | 1,024 elements | 342.1 | 203.9 | 1.68× faster |
| iterable | 1,024 elements | 100.4 | 59.8 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,918.0 | 1,136.3 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 254.2 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.3 | 1.69× faster |
| log2 | 1,024 elements | 3,276.0 | 1,937.7 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.9 | 158.3 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| ndim | 3 elements | 121.5 | 70.2 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 250.0 | 1.73× faster |
| ndim | 1,024 elements | 121.5 | 70.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 141.0 | 81.0 | 1.74× faster |
| trunc | 3 elements | 236.5 | 135.8 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 268.7 | 154.2 | 1.74× faster |
| Array method: flatten | 3 elements | 169.4 | 97.2 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,012.7 | 1,728.6 | 1.74× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 212.5 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 5,250.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,625.0 | 1.75× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 250.0 | 1.77× faster |
| isfinite | 1,024 elements | 376.9 | 213.1 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,939.6 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 325.0 | 1.77× faster |
| frombuffer.writable | 3 elements | 144.0 | 81.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 245.8 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 245.8 | 1.78× faster |
| Array method: copy | 3 elements | 167.4 | 93.8 | 1.78× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,666.0 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,791.0 | 1.79× faster |
| cos | 1,024 elements | 2,850.2 | 1,589.9 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,208.0 | 1.79× faster |
| add | 1,024 elements | 454.6 | 252.9 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| multiply | 1,024 elements | 450.9 | 250.5 | 1.80× faster |
| subtract | 1,024 elements | 452.9 | 251.4 | 1.80× faster |
| isnan | 1,024 elements | 391.5 | 217.1 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 443.8 | 245.8 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| isinf | 1,024 elements | 389.8 | 215.8 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 333.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 449.9 | 247.7 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 683.4 | 375.0 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,125.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,769.9 | 1,509.0 | 1.84× faster |
| concatenate | 1,024 elements | 702.9 | 382.9 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,125.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| logical not | 1,024 elements | 638.6 | 347.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 241.7 | 1.84× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,583.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 347.9 | 187.5 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 325.0 | 1.86× faster |
| sinh | 1,024 elements | 3,431.5 | 1,840.2 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 458.0 | 1.87× faster |
| log10 | 1,024 elements | 3,671.9 | 1,966.0 | 1.87× faster |
| remainder | 3 elements | 268.0 | 143.4 | 1.87× faster |
| fmin | 1,024 elements | 510.2 | 272.5 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.5 | 1.87× faster |
| mod | 3 elements | 268.9 | 143.4 | 1.88× faster |
| trunc | 1,024 elements | 411.3 | 219.2 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| fmax | 1,024 elements | 510.2 | 271.7 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,354.5 | 6,541.0 | 1.89× faster |
| fromiter | 3 elements | 346.5 | 183.1 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| sin out | 8 elements | 268.7 | 141.7 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,416.0 | 1.90× faster |
| right shift | 1,024 elements | 488.6 | 257.5 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 431.3 | 1.90× faster |
| divide | 1,024 elements | 482.7 | 253.3 | 1.91× faster |
| true divide | 1,024 elements | 484.0 | 253.7 | 1.91× faster |
| fmin.different | 1,024 elements | 484.8 | 254.0 | 1.91× faster |
| rint | 1,024 elements | 400.6 | 209.6 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 429.2 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,354.2 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 429.2 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,000.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,125.0 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 537.5 | 1.93× faster |
| left shift | 1,024 elements | 458.5 | 237.5 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.9 | 240.2 | 1.93× faster |
| bincount | 3 elements | 238.1 | 123.1 | 1.93× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.8 | 433.2 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,187.5 | 1,125.0 | 1.94× faster |
| bitwise or | 1,024 elements | 447.9 | 230.3 | 1.94× faster |
| bitwise xor | 1,024 elements | 447.9 | 230.2 | 1.95× faster |
| bitwise and | 1,024 elements | 449.1 | 230.7 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 2,408.3 | 1.95× faster |
| size | 3 elements | 144.8 | 74.0 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 725.8 | 370.5 | 1.96× faster |
| arcsinh | 3 elements | 250.2 | 127.3 | 1.97× faster |
| expm1 | 1,024 elements | 3,234.0 | 1,645.4 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 287.5 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 154.2 | 1.97× faster |
| operator.right shift | 1,024 elements | 505.0 | 255.8 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,937.5 | 6,041.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 1,750.0 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 6,416.0 | 1.98× faster |
| size | 1,024 elements | 148.8 | 75.0 | 1.98× faster |
| arccos | 1,024 elements | 4,173.1 | 2,096.7 | 1.99× faster |
| Arguments: fromiter count | 8 Python integers | 447.9 | 225.0 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,222.9 | 3,116.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.5 | 459.0 | 2.00× faster |
| fabs | 3 elements | 234.8 | 117.5 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 158.3 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,204.1 | 2.01× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 260.5 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 266.7 | 2.02× faster |
| empty like | 3 elements | 180.0 | 89.2 | 2.02× faster |
| operator.left shift | 1,024 elements | 476.1 | 235.7 | 2.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 6,000.0 | 2.02× faster |
| copy | 1,024 elements | 453.5 | 224.4 | 2.02× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 204.1 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.5 | 1,750.0 | 2.02× faster |
| sqrt out | 8 elements | 245.8 | 120.8 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.2 | 364.4 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.8 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 279.2 | 2.04× faster |
| square | 1,024 elements | 407.5 | 199.2 | 2.05× faster |
| fmin | 3 elements | 267.5 | 130.6 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 162.5 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,626.0 | 792.3 | 2.05× faster |
| operator.xor | 1,024 elements | 466.4 | 226.9 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,620.2 | 787.9 | 2.06× faster |
| reshape | 1,024 elements | 404.6 | 196.7 | 2.06× faster |
| fmax | 3 elements | 267.1 | 129.8 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.7 | 227.6 | 2.06× faster |
| sin out | 512 elements | 1,770.8 | 858.3 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.5 | 226.9 | 2.06× faster |
| floor divide | 3 elements | 266.6 | 129.0 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 411.0 | 198.5 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 2,825.0 | 2.07× faster |
| arcsin | 3 elements | 239.2 | 115.4 | 2.07× faster |
| arctan | 1,024 elements | 3,917.7 | 1,889.8 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 2,641.7 | 2.08× faster |
| pow | 1,024 elements | 7,679.7 | 3,699.7 | 2.08× faster |
| power | 1,024 elements | 7,680.0 | 3,697.7 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 404.3 | 194.6 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| integer less | 1,024 elements, int64 | 434.0 | 208.1 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 434.5 | 208.1 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 434.3 | 208.0 | 2.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,312.5 | 6,375.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,856.6 | 1,366.2 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| divmod | 1,024 elements | 5,294.4 | 2,523.4 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| arctan2 | 1,024 elements | 6,831.6 | 3,254.7 | 2.10× faster |
| abs | 1,024 elements | 397.2 | 189.0 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 902.1 | 429.2 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| Array method: astype | 3 elements | 210.8 | 100.2 | 2.10× faster |
| arange | 1,024 elements | 428.8 | 203.8 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 438.0 | 208.1 | 2.10× faster |
| frombuffer | 1,024 elements | 160.0 | 76.0 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 439.9 | 208.9 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 226.2 | 107.3 | 2.11× faster |
| integer add | 1,024 elements, int64 | 452.6 | 214.4 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 405.6 | 191.8 | 2.11× faster |
| logical xor | 3 elements | 257.3 | 121.5 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 410.4 | 193.7 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 334.0 | 2.12× faster |
| negative | 1,024 elements | 402.2 | 189.6 | 2.12× faster |
| deg2rad | 3 elements | 228.7 | 107.7 | 2.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,375.0 | 2.12× faster |
| radians | 3 elements | 228.9 | 107.7 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,191.7 | 1,970.8 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 444.4 | 208.7 | 2.13× faster |
| frombuffer | 3 elements | 161.9 | 76.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,854.2 | 7,908.4 | 2.13× faster |
| true divide | 3 elements | 249.2 | 116.9 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 283.4 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 2,208.0 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 508.9 | 238.5 | 2.13× faster |
| log1p | 3 elements | 243.5 | 114.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 154.1 | 2.14× faster |
| divide | 3 elements | 250.6 | 116.8 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 510.7 | 237.9 | 2.15× faster |
| bitwise not | 1,024 elements | 403.1 | 187.7 | 2.15× faster |
| bitwise invert | 1,024 elements | 401.5 | 186.9 | 2.15× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 279.1 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 245.9 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,687.5 | 4,500.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.7 | 208.4 | 2.15× faster |
| ceil | 1,024 elements | 411.9 | 191.3 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| absolute | 1,024 elements | 405.0 | 187.9 | 2.16× faster |
| Array method: max | 1,024 elements | 461.5 | 214.0 | 2.16× faster |
| invert | 1,024 elements | 403.3 | 186.8 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 450.0 | 208.4 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 449.8 | 208.3 | 2.16× faster |
| rint | 3 elements | 231.0 | 106.9 | 2.16× faster |
| integer add | 3 elements, int64 | 255.9 | 118.4 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 4,333.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 451.6 | 208.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 250.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,831.3 | 845.8 | 2.17× faster |
| Array method: min | 1,024 elements | 462.7 | 213.7 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.4 | 208.4 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,500.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,375.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,395.5 | 4,334.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| logical or | 3 elements | 260.3 | 120.0 | 2.17× faster |
| floor | 1,024 elements | 407.5 | 187.8 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,334.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.2 | 279.2 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,056.2 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 183.3 | 2.18× faster |
| sinh | 3 elements | 234.6 | 107.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 791.0 | 2.19× faster |
| log2 | 3 elements | 235.0 | 107.1 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| signbit | 1,024 elements | 374.6 | 170.6 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 278.8 | 126.9 | 2.20× faster |
| expm1 | 3 elements | 237.1 | 107.9 | 2.20× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 741.7 | 337.5 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.1 | 208.9 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 417.8 | 189.8 | 2.20× faster |
| arctan | 3 elements | 236.7 | 107.5 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,110.5 | 958.3 | 2.20× faster |
| concatenate | 3 elements | 394.6 | 178.5 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 195.8 | 2.21× faster |
| exp | 3 elements | 231.3 | 104.4 | 2.22× faster |
| operator.divmod | 3 elements | 613.1 | 276.3 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 917.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 458.0 | 2.23× faster |
| fmin.different | 3 elements | 242.9 | 109.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 916.0 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 604.2 | 270.9 | 2.23× faster |
| log | 3 elements | 240.2 | 107.5 | 2.23× faster |
| random.rand | 1,024 elements | 3,767.7 | 1,686.0 | 2.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 366.7 | 2.24× faster |
| tan | 1,024 elements | 3,560.4 | 1,590.4 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 470.0 | 209.6 | 2.24× faster |
| integer operator.positive | 1,024 elements, int64 | 420.9 | 187.7 | 2.24× faster |
| log10 | 3 elements | 249.0 | 111.0 | 2.24× faster |
| log1p | 1,024 elements | 4,663.1 | 2,078.1 | 2.24× faster |
| integer multiply | 3 elements, int64 | 255.9 | 114.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| copysign | 3 elements | 266.0 | 118.3 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,054.7 | 467.9 | 2.25× faster |
| integer subtract | 3 elements, int64 | 254.8 | 113.0 | 2.25× faster |
| Output reuse: var | 512 × 3, float64 | 12,977.0 | 5,754.1 | 2.26× faster |
| Output reuse: square | 8 × 3, float64 | 254.1 | 112.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 1,291.0 | 2.26× faster |
| shape | 3 elements | 134.0 | 59.2 | 2.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 441.7 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,292.0 | 2.27× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.6 | 703.1 | 2.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.2 | 408.3 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| logical and | 1,024 elements | 1,061.5 | 464.5 | 2.29× faster |
| shape | 1,024 elements | 135.0 | 59.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| squeeze | 1 × 16 × 64 | 206.0 | 90.0 | 2.29× faster |
| rad2deg | 3 elements | 228.2 | 99.6 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,833.0 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| degrees | 3 elements | 228.6 | 99.5 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,104.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 334.0 | 2.31× faster |
| vstack | 1,024 elements | 1,501.9 | 651.0 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,580.8 | 684.5 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,243.1 | 970.5 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,583.3 | 684.5 | 2.31× faster |
| operator.floordiv | 1,024 elements | 1,595.4 | 686.5 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,792.0 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,091.6 | 5,629.2 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,014.6 | 5,595.8 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| empty like | 1,024 elements | 211.5 | 90.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 424.5 | 182.0 | 2.33× faster |
| integer divmod | 3 elements, int64 | 598.2 | 256.4 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,241.7 | 531.3 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 422.4 | 180.7 | 2.34× faster |
| arccos | 3 elements | 233.3 | 99.8 | 2.34× faster |
| integer divmod | 1,024 elements, int64 | 2,229.4 | 952.5 | 2.34× faster |
| integer power | 3 elements, int64 | 256.4 | 109.5 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 354.5 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 354.5 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 354.5 | 2.35× faster |
| arctan2 | 3 elements | 264.0 | 112.3 | 2.35× faster |
| integer pow | 3 elements, int64 | 256.5 | 109.1 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,533.3 | 5,743.8 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 541.5 | 229.5 | 2.36× faster |
| atleast 1d | 1,024 elements | 166.2 | 70.4 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,596.5 | 676.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,993.7 | 5,495.8 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.0 | 3,792.0 | 2.37× faster |
| atleast 1d | 3 elements | 166.7 | 70.4 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 280.2 | 117.9 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,979.5 | 3,770.5 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 895.5 | 375.0 | 2.39× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,393.8 | 583.3 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,563.0 | 3,583.0 | 2.39× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,127.3 | 9,210.8 | 2.40× faster |
| normalize | 1,024 elements | 1,453.2 | 604.9 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 1,958.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,583.0 | 2.41× faster |
| right shift | 3 elements | 252.0 | 104.6 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 1,917.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 708.0 | 2.41× faster |
| transpose | 1 × 3 | 245.8 | 101.7 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| integer maximum | 3 elements, int64 | 255.0 | 105.0 | 2.43× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 106.3 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.4 | 425.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 334.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,597.9 | 5,587.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,237.5 | 918.7 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| integer operator.add | 3 elements, int64 | 273.5 | 112.2 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,547.9 | 5,554.1 | 2.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 375.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 417.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,481.2 | 5,508.4 | 2.45× faster |
| reshape | 3 elements | 428.7 | 175.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| left shift | 3 elements | 255.0 | 104.0 | 2.45× faster |
| integer minimum | 3 elements, int64 | 256.9 | 104.5 | 2.46× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.2 | 104.2 | 2.46× faster |
| count nonzero | 3 elements | 170.4 | 69.2 | 2.46× faster |
| 3D vector component-wise division | pre-existing rows | 265.3 | 107.6 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 263.7 | 106.7 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| square | 3 elements | 234.8 | 94.8 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| copysign | 1,024 elements | 723.7 | 291.7 | 2.48× faster |
| maximum | 3 elements | 260.2 | 104.7 | 2.49× faster |
| isfinite | 3 elements | 238.3 | 95.8 | 2.49× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 102.1 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 334.0 | 2.49× faster |
| transpose | 16 × 64 | 241.7 | 96.9 | 2.49× faster |
| minimum | 3 elements | 259.6 | 104.0 | 2.50× faster |
| column stack | 1,024 elements | 1,876.5 | 751.3 | 2.50× faster |
| squared distance | 1,024 elements | 965.4 | 386.3 | 2.50× faster |
| unravel index | 3 elements | 469.6 | 187.9 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| signbit | 3 elements | 229.8 | 91.9 | 2.50× faster |
| round.decimals | 1,024 elements | 1,970.0 | 787.7 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| isnan | 3 elements | 238.5 | 95.2 | 2.51× faster |
| around.decimals | 1,024 elements | 1,960.8 | 782.1 | 2.51× faster |
| hypot | 3 elements | 257.2 | 102.4 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,537.5 | 3,795.8 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,312.5 | 5,291.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 272.7 | 108.2 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 958.0 | 2.52× faster |
| integer operator.subtract | 3 elements, int64 | 269.6 | 106.9 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,220.8 | 879.2 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,104.5 | 833.0 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 256.3 | 101.4 | 2.53× faster |
| isinf | 3 elements | 237.5 | 93.8 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,020.5 | 2,375.0 | 2.53× faster |
| cos | 3 elements | 234.1 | 92.3 | 2.54× faster |
| tan | 3 elements | 234.8 | 92.5 | 2.54× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 108.3 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 265.6 | 104.4 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,354.0 | 4,458.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,229.5 | 875.0 | 2.55× faster |
| sin | 3 elements | 234.0 | 91.8 | 2.55× faster |
| Output reuse: right shift | 512 × 3, int64 | 648.0 | 254.2 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 833.5 | 2.55× faster |
| unique: return counts | 512 elements | 7,606.3 | 2,983.3 | 2.55× faster |
| logical and | 3 elements | 259.5 | 101.7 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,229.5 | 2.56× faster |
| atleast 2d | 3 elements | 309.6 | 121.0 | 2.56× faster |
| integer mod | 3 elements, int64 | 255.9 | 99.9 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 667.0 | 2.56× faster |
| integer remainder | 3 elements, int64 | 256.6 | 100.1 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,089.6 | 425.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 575.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,333.0 | 4,417.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.5 | 1,250.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| sign | 3 elements | 235.2 | 91.4 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,416.0 | 4,041.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 141.6 | 2.59× faster |
| atleast 2d | 1,024 elements | 314.4 | 121.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,375.0 | 4,000.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| sign | 1,024 elements | 977.7 | 376.6 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,062.5 | 3,875.0 | 2.60× faster |
| bitwise xor | 3 elements | 254.4 | 97.9 | 2.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| bitwise and | 3 elements | 254.8 | 97.9 | 2.60× faster |
| bitwise or | 3 elements | 255.2 | 98.0 | 2.60× faster |
| linalg.norm | 1,024 elements | 808.8 | 310.2 | 2.61× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 916.5 | 2.61× faster |
| integer negative | 3 elements, int64 | 229.8 | 87.9 | 2.61× faster |
| diag | 32 elements | 882.5 | 337.5 | 2.61× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 5,145.5 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 697.9 | 266.6 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| result type | 3 elements | 134.1 | 51.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,750.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 270.5 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,209.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,354.0 | 4,334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.5 | 3,416.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,854.5 | 3,375.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,375.0 | 4,333.5 | 2.62× faster |
| result type | 1,024 elements | 134.4 | 51.2 | 2.62× faster |
| invert | 3 elements | 231.8 | 88.3 | 2.63× faster |
| nonzero | 3 elements | 352.3 | 134.2 | 2.63× faster |
| searchsorted | 1,024 elements | 8,117.1 | 3,090.8 | 2.63× faster |
| integer positive | 3 elements, int64 | 231.9 | 88.2 | 2.63× faster |
| positive | 3 elements | 232.3 | 88.3 | 2.63× faster |
| bitwise not | 3 elements | 232.4 | 88.3 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,042.0 | 3,812.5 | 2.63× faster |
| integer abs | 3 elements, int64 | 230.5 | 87.5 | 2.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 91.7 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 770.5 | 292.0 | 2.64× faster |
| operator.right shift | 3 elements | 266.0 | 100.8 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 225.0 | 2.65× faster |
| bitwise invert | 3 elements | 232.2 | 87.6 | 2.65× faster |
| unravel index | 1,024 elements | 1,889.4 | 712.1 | 2.65× faster |
| integer absolute | 3 elements, int64 | 232.2 | 87.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,396.0 | 5,042.0 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,416.5 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,646.0 | 4,375.0 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,512.5 | 1,691.9 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 96.6 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,458.0 | 5,041.0 | 2.67× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.3 | 152.1 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,917.0 | 4,833.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,291.0 | 2.68× faster |
| operator.left shift | 3 elements | 267.5 | 99.8 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,083.5 | 4,875.0 | 2.68× faster |
| isscalar | 1,024 elements | 471.9 | 175.8 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,293.8 | 1,970.9 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 959.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,187.5 | 2.70× faster |
| integer pow | 1,024 elements, int64 | 1,818.0 | 672.4 | 2.70× faster |
| integer equal | 3 elements, int64 | 256.9 | 95.0 | 2.70× faster |
| integer less | 3 elements, int64 | 258.3 | 95.5 | 2.70× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.2 | 150.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,167.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,583.5 | 3,166.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 4,333.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 4,333.0 | 2.71× faster |
| integer not equal | 3 elements, int64 | 258.2 | 95.2 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,835.6 | 676.1 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| greater equal | 3 elements | 262.8 | 96.6 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,479.2 | 2.72× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.8 | 670.4 | 2.72× faster |
| integer power | 1,024 elements, int64 | 1,817.5 | 666.9 | 2.73× faster |
| integer less equal | 3 elements, int64 | 259.0 | 95.0 | 2.73× faster |
| integer greater | 3 elements, int64 | 258.8 | 94.7 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.9 | 209.2 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,830.6 | 668.4 | 2.74× faster |
| vstack | 3 elements | 1,161.7 | 424.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| operator.floordiv | 3 elements | 268.6 | 98.0 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 354.1 | 2.74× faster |
| ix  | 1,024 elements | 1,293.6 | 471.7 | 2.74× faster |
| around.decimals | 3 elements | 1,435.4 | 523.1 | 2.74× faster |
| round.decimals | 3 elements | 1,446.0 | 526.9 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 167.0 | 2.75× faster |
| equal | 3 elements | 260.9 | 95.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| pow | 3 elements | 271.8 | 98.8 | 2.75× faster |
| column stack | 3 elements | 1,081.5 | 393.1 | 2.75× faster |
| less | 3 elements | 262.3 | 95.3 | 2.75× faster |
| power | 3 elements | 271.9 | 98.7 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.5 | 670.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,187.5 | 792.0 | 2.76× faster |
| sqrt | 3 elements | 226.1 | 81.8 | 2.76× faster |
| less equal | 3 elements | 262.7 | 95.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 620.8 | 2.77× faster |
| not equal | 3 elements | 263.4 | 95.2 | 2.77× faster |
| isscalar | 3 elements | 484.8 | 175.0 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 264.9 | 95.6 | 2.77× faster |
| greater | 3 elements | 262.5 | 94.7 | 2.77× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,470.8 | 529.2 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 868.8 | 312.5 | 2.78× faster |
| arange | 3 elements | 260.6 | 93.7 | 2.78× faster |
| flip | 1,024 elements | 268.5 | 96.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 209.0 | 2.79× faster |
| absolute | 3 elements | 233.1 | 83.2 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,741.7 | 620.8 | 2.81× faster |
| flip | 3 elements | 272.1 | 96.7 | 2.81× faster |
| abs | 3 elements | 233.5 | 82.9 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| negative | 3 elements | 233.0 | 82.7 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 812.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 812.5 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 235.7 | 83.2 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 271.9 | 95.8 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 271.3 | 95.5 | 2.84× faster |
| Array method: astype | 1,024 elements | 649.9 | 228.7 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 272.3 | 95.8 | 2.84× faster |
| diagonal | 32 × 32 | 404.4 | 142.1 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 272.0 | 95.5 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 572.9 | 2.85× faster |
| operator.xor | 3 elements | 270.6 | 94.9 | 2.85× faster |
| Output reuse: add | 8 × 3, float64 | 404.1 | 141.7 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 733.4 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 273.0 | 95.7 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 272.5 | 95.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.0 | 145.5 | 2.86× faster |
| matmul | 1,024 elements | 652.2 | 228.0 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 235.5 | 82.3 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,562.5 | 545.8 | 2.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.8 | 2.87× faster |
| diagonal | 1 × 3 | 407.1 | 141.9 | 2.87× faster |
| stack | 1,024 elements | 1,561.0 | 543.7 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,166.5 | 4,584.0 | 2.87× faster |
| bool | scalar 3 | 162.3 | 56.5 | 2.87× faster |
| bool | scalar 1,024 | 162.3 | 56.5 | 2.87× faster |
| Arguments: searchsorted right | 512 elements | 658.4 | 229.2 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.7 | 94.9 | 2.87× faster |
| floor divide | 1,024 elements | 5,156.0 | 1,793.2 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.0 | 1,209.0 | 2.88× faster |
| ix  | 3 elements | 1,288.6 | 447.5 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.5 | 4,583.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 708.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.3 | 94.3 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 750.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.0 | 4,437.5 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 487.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 791.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,812.5 | 4,416.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 244.6 | 84.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 241.3 | 83.1 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,291.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 84.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 352.1 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 708.0 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 245.7 | 84.3 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| diag | 3 elements | 640.4 | 219.4 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.8 | 82.1 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 270.5 | 2.93× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.4 | 429.2 | 2.93× faster |
| logical not | 3 elements | 234.6 | 80.0 | 2.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 320.9 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,762.5 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,937.5 | 1,000.0 | 2.94× faster |
| squeeze | 1 × 3 | 193.3 | 65.8 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,479.0 | 4,583.5 | 2.94× faster |
| random.uniform | 1,024 elements | 5,078.3 | 1,726.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 875.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 1,000.0 | 2.96× faster |
| broadcast arrays | 3 elements | 740.0 | 249.8 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,458.0 | 4,541.0 | 2.96× faster |
| dot | 1,024 elements | 505.7 | 170.4 | 2.97× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 812.5 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,354.5 | 791.0 | 2.98× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,458.5 | 1,833.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 244.8 | 82.2 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,041.5 | 4,375.0 | 2.98× faster |
| fliplr | 3 elements | 229.4 | 76.9 | 2.98× faster |
| ceil | 3 elements | 231.5 | 77.6 | 2.98× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 241.6 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,125.0 | 4,395.5 | 2.99× faster |
| floor | 3 elements | 231.9 | 77.6 | 2.99× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 608.3 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| fliplr | 1,024 elements | 229.4 | 76.5 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,833.5 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 737.5 | 245.8 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| array | 1,024 elements | 20,035.8 | 6,661.1 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 243.0 | 80.7 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Array method: max | 3 elements | 367.3 | 121.7 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 545.8 | 3.02× faster |
| add | 3 elements | 253.7 | 83.9 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,167.0 | 3.03× faster |
| determinant | 32 × 32 | 4,827.5 | 1,593.0 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,654.2 | 545.8 | 3.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 985.4 | 325.0 | 3.03× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 262.5 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| broadcast arrays | 1,024 elements | 737.7 | 242.5 | 3.04× faster |
| linalg.det | 32 × 32 | 4,849.8 | 1,593.3 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,743.8 | 1,558.3 | 3.04× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 266.7 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 406.3 | 133.3 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,500.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 667.0 | 3.06× faster |
| Array method: min | 3 elements | 368.8 | 120.4 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 8 elements, int64, reversed | 895.5 | 292.0 | 3.07× faster |
| diff | 1,024 elements | 1,335.2 | 434.2 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,458.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| eye | 32 × 32 | 975.0 | 315.2 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| random.rand | 3 elements | 341.7 | 110.4 | 3.10× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 187.5 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 945.9 | 304.1 | 3.11× faster |
| distance | 1,024 elements | 1,295.4 | 416.2 | 3.11× faster |
| array equiv | 3 elements | 921.5 | 295.8 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,604.5 | 834.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 317.3 | 101.0 | 3.14× faster |
| Array method: prod | 3 elements | 446.0 | 141.9 | 3.14× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,102.1 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 958.0 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,312.5 | 3,583.0 | 3.16× faster |
| flatnonzero | 3 elements | 582.9 | 184.6 | 3.16× faster |
| frombuffer.offset | 3 elements | 319.2 | 101.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,206.3 | 697.9 | 3.16× faster |
| hypot | 1,024 elements | 2,274.6 | 719.2 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,002.0 | 316.7 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.5 | 4,166.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.4 | 704.2 | 3.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 3,583.0 | 3.17× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.7 | 233.3 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 583.0 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,268.8 | 1,970.8 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 250.0 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 679.2 | 3.18× faster |
| moveaxis | 16 × 64 | 1,555.0 | 488.1 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,291.5 | 3,542.0 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.7 | 350.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 4,125.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,541.7 | 2,362.5 | 3.19× faster |
| sort | 3 elements, non-monotonic | 528.1 | 165.4 | 3.19× faster |
| inner | 1,024 elements | 614.0 | 192.3 | 3.19× faster |
| greater equal | 1,024 elements | 668.7 | 209.1 | 3.20× faster |
| not equal | 1,024 elements | 667.8 | 208.6 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| subtract | 3 elements | 254.3 | 79.4 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,354.5 | 3,542.0 | 3.21× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 3D vector negation | pre-existing rows | 245.8 | 76.5 | 3.21× faster |
| less | 1,024 elements | 668.8 | 208.1 | 3.21× faster |
| equal | 1,024 elements | 669.2 | 208.2 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 479.5 | 3.21× faster |
| less equal | 1,024 elements | 669.1 | 208.1 | 3.22× faster |
| greater | 1,024 elements | 668.8 | 208.0 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 4,000.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 750.0 | 3.22× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,675.0 | 829.1 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 917.0 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,020.8 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 983.3 | 304.1 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,833.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| logical xor | 1,024 elements | 977.3 | 301.4 | 3.24× faster |
| 2D vector negation | pre-existing rows | 245.5 | 75.7 | 3.24× faster |
| multiply | 3 elements | 257.6 | 79.4 | 3.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,204.2 | 370.8 | 3.25× faster |
| in-place power | 1,024 elements | 812.5 | 250.0 | 3.25× faster |
| moveaxis | 1 × 3 | 1,564.8 | 481.0 | 3.25× faster |
| squared length | 1,024 elements | 521.3 | 160.2 | 3.25× faster |
| positive | 1,024 elements | 632.8 | 194.0 | 3.26× faster |
| hstack | 1,024 elements | 1,150.6 | 352.6 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 625.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 625.0 | 3.27× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 959.0 | 292.0 | 3.28× faster |
| eye | 2 × 2 | 671.7 | 204.2 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,917.0 | 3,917.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,937.5 | 2,709.0 | 3.30× faster |
| count nonzero | 1,024 elements | 517.1 | 156.5 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,709.0 | 3,541.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,708.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,558.4 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 3,542.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.0 | 3,542.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 3,542.0 | 3.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.4 | 379.2 | 3.32× faster |
| cumprod | 1,024 elements | 4,533.3 | 1,365.6 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,177.9 | 4,266.3 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.5 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,020.5 | 2,708.5 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 416.5 | 125.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 1,250.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 250.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| all | 1,024 elements | 1,463.3 | 438.5 | 3.34× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,168.8 | 350.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 959.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,687.5 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 708.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 583.0 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.5 | 658.3 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,167.0 | 1,833.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.0 | 1,833.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,127.1 | 333.4 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.9 | 1,395.9 | 3.38× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 293.8 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| array equiv | 1,024 elements | 1,383.3 | 406.9 | 3.40× faster |
| trace | 32 × 32 | 712.9 | 209.0 | 3.41× faster |
| intp | scalar 3 | 188.5 | 55.2 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,708.0 | 3.42× faster |
| rollaxis | 1 × 3 | 392.7 | 114.8 | 3.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,854.5 | 542.0 | 3.42× faster |
| operator.matmul | 1,024 elements | 661.5 | 192.9 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| rollaxis | 16 × 64 | 392.5 | 114.4 | 3.43× faster |
| 3D vector addition | pre-existing rows | 274.6 | 80.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 958.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,541.6 | 3.44× faster |
| intp | scalar 1,024 | 189.4 | 55.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 459.0 | 3.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 875.0 | 3.45× faster |
| vecdot | 1,024 elements | 625.2 | 180.6 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,754.2 | 506.7 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| int64 | scalar 3 | 191.5 | 55.2 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,145.5 | 1,770.5 | 3.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,812.5 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 708.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,750.0 | 3.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 254.1 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,508.3 | 433.3 | 3.48× faster |
| array equal | 3 elements | 790.6 | 227.1 | 3.48× faster |
| 2D vector addition | pre-existing rows | 273.9 | 78.6 | 3.48× faster |
| int64 | scalar 1,024 | 191.7 | 55.0 | 3.49× faster |
| logical or | 1,024 elements | 1,059.3 | 303.6 | 3.49× faster |
| full | 1,024 elements | 649.4 | 186.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 2,834.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,187.5 | 625.0 | 3.50× faster |
| diff | 3 elements | 1,134.0 | 323.5 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 422.3 | 120.4 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,625.0 | 3.51× faster |
| meshgrid | two 32-element vectors | 6,401.7 | 1,820.0 | 3.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 562.5 | 3.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 708.5 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,479.0 | 1,833.0 | 3.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 583.5 | 3.53× faster |
| 3D vector subtraction | pre-existing rows | 269.0 | 76.1 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,833.0 | 3.53× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,270.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 833.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 270.9 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 187.5 | 3.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 187.5 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 187.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,791.5 | 1,625.0 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 125.0 | 3.57× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.9 | 76.5 | 3.58× faster |
| 2D vector subtraction | pre-existing rows | 267.6 | 74.7 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,500.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,209.0 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,834.0 | 1,625.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,741.7 | 1,316.7 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,104.5 | 584.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,459.0 | 1,792.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 962.5 | 266.7 | 3.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 917.0 | 3.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 917.0 | 3.61× faster |
| divmod | 3 elements | 614.9 | 170.2 | 3.61× faster |
| where | 1,024 elements | 1,049.7 | 290.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.5 | 1,583.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,145.8 | 1,970.8 | 3.63× faster |
| Array method: any | 3 elements | 746.2 | 205.6 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,158.3 | 1,970.8 | 3.63× faster |
| trace | 1 × 3 | 693.3 | 190.8 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.9 | 170.8 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,947.9 | 6,587.5 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,995.8 | 6,595.8 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,520.5 | 1,791.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| full like | 1,024 elements | 754.6 | 207.1 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 834.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 833.5 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,667.0 | 2,375.0 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,841.7 | 504.2 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,209.0 | 3.65× faster |
| take | 3 elements | 609.0 | 166.7 | 3.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.9 | 74.7 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.5 | 1,458.0 | 3.66× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 170.8 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| identity | 32 × 32 | 1,225.6 | 334.2 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,584.0 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,637.5 | 1,800.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| array equal | 1,024 elements | 1,256.0 | 339.2 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 208.0 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 771.0 | 208.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,875.0 | 1,584.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.5 | 1,458.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| isneginf | 1,024 elements | 1,154.2 | 309.8 | 3.73× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 110.4 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,508.4 | 6,550.0 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,693.8 | 452.1 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| repeat | 1,024 elements | 1,305.0 | 347.3 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,566.6 | 6,533.3 | 3.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 792.0 | 3.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 708.0 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.6 | 216.6 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| stack | 3 elements | 1,219.7 | 322.4 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 958.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 583.5 | 3.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.5 | 108.4 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 583.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,579.2 | 416.7 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| ones | 1,024 elements | 696.5 | 183.1 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 416.0 | 3.81× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 825.0 | 216.7 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,188.0 | 1,625.0 | 3.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,083.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,166.7 | 6,602.1 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 917.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.5 | 1,500.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,473.0 | 1,429.1 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,481.2 | 1,427.0 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,770.5 | 1,500.0 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 417.0 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,356.2 | 6,583.4 | 3.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 584.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.0 | 1,416.0 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.5 | 875.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,541.5 | 917.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.2 | 130.8 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,387.5 | 6,570.9 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,833.4 | 987.5 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,062.5 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.5 | 133.2 | 3.89× faster |
| expand dims | 1,024 elements | 907.7 | 233.5 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,584.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,604.5 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.7 | 134.4 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 458.5 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 479.5 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,618.7 | 6,539.5 | 3.92× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 245.9 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.4 | 133.9 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,583.0 | 3.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 791.0 | 3.95× faster |
| round | 1,024 elements | 780.0 | 197.4 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.4 | 1,541.6 | 3.96× faster |
| expand dims | 3 elements | 924.2 | 233.1 | 3.96× faster |
| broadcast shapes | 1,024 elements | 750.8 | 188.7 | 3.98× faster |
| broadcast shapes | 3 elements | 752.9 | 188.7 | 3.99× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,312.5 | 2,834.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 792.0 | 4.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.5 | 833.5 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.1 | 113.2 | 4.00× faster |
| ravel multi index | 3 elements | 597.9 | 149.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.5 | 134.9 | 4.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 834.0 | 4.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 875.0 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.8 | 135.8 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.6 | 131.6 | 4.03× faster |
| around | 1,024 elements | 814.6 | 201.9 | 4.03× faster |
| integer divide | 3 elements, int64 | 537.9 | 133.2 | 4.04× faster |
| in-place mod | 1,024 elements | 2,020.5 | 500.0 | 4.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 402.0 | 4.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 834.0 | 4.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 412.5 | 4.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 792.0 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 750.0 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.5 | 1,333.0 | 4.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.5 | 408.3 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.4 | 127.5 | 4.08× faster |
| integer true divide | 3 elements, int64 | 544.1 | 133.2 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.5 | 134.2 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.4 | 128.3 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.1 | 127.9 | 4.11× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 156.2 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.0 | 124.9 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,041.0 | 4.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 500.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 495.8 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,291.0 | 4.15× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| fromiter | 1,024 elements | 11,790.8 | 2,841.9 | 4.15× faster |
| argmax | 1,024 elements | 1,294.4 | 311.5 | 4.16× faster |
| identity | 2 × 2 | 904.8 | 217.7 | 4.16× faster |
| interp.unordered | 3 elements | 502.3 | 120.4 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 504.2 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,669.2 | 4,697.8 | 4.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,958.5 | 4.19× faster |
| Array method: sum | 3 elements | 371.7 | 88.6 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.5 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 833.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,480.6 | 1,065.2 | 4.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 667.0 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 750.0 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 968.7 | 229.2 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.9 | 128.9 | 4.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 709.0 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.6 | 129.4 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.8 | 129.2 | 4.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,398.0 | 329.1 | 4.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,239.5 | 762.5 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.2 | 126.6 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.8 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,135.4 | 266.6 | 4.26× faster |
| ptp | 1,024 elements | 1,500.4 | 351.5 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,237.5 | 758.4 | 4.27× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 183.4 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,148.0 | 268.7 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,459.0 | 4.28× faster |
| Array protocol: iter | 1,024 int64 elements | 19,880.4 | 4,623.4 | 4.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 139.5 | 4.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,770.5 | 2,500.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,458.0 | 2,187.5 | 4.32× faster |
| bincount | 1,024 elements | 1,553.7 | 359.2 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.0 | 250.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,158.3 | 958.3 | 4.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 729.5 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 816.7 | 187.5 | 4.36× faster |
| Array method: mean | 1,024 elements | 1,391.3 | 319.4 | 4.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 475.0 | 4.36× faster |
| array split | 1,024 elements | 3,563.1 | 817.3 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| meshgrid | two 3-element vectors | 5,856.9 | 1,341.9 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 208.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.0 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 554.2 | 125.6 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 708.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 500.0 | 4.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 187.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 917.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.0 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,125.0 | 2,500.0 | 4.45× faster |
| interp | 3 elements | 507.1 | 113.8 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 541.5 | 4.46× faster |
| split | 1,024 elements | 3,897.5 | 873.3 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.5 | 4.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,062.5 | 4.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 791.0 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 604.5 | 4.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 520.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| array split | 3 elements | 3,022.5 | 671.7 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 562.5 | 125.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,962.5 | 1,100.0 | 4.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 708.0 | 4.53× faster |
| where | 3 elements | 519.1 | 113.9 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,041.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.5 | 292.0 | 4.57× faster |
| indices | 32 × 32 | 2,035.6 | 445.4 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| broadcast to | 1,024 elements | 1,398.5 | 305.0 | 4.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,209.0 | 917.0 | 4.59× faster |
| prod | 1,024 elements | 2,151.0 | 467.9 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,104.1 | 456.2 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 167.0 | 4.61× faster |
| broadcast to | 3 elements | 1,404.8 | 304.4 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.9 | 452.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.0 | 875.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,292.0 | 709.0 | 4.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,818.7 | 1,466.6 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| split | 3 elements | 3,396.9 | 728.3 | 4.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 500.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 645.5 | 4.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 917.0 | 4.68× faster |
| matmul | 3 elements | 515.5 | 110.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 451.7 | 96.1 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.2 | 479.1 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 416.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.0 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,337.5 | 283.4 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 541.0 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.9 | 92.4 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.8 | 94.4 | 4.74× faster |
| ones like | 1,024 elements | 863.1 | 181.9 | 4.74× faster |
| full | 3 elements | 474.8 | 100.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.4 | 95.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,595.8 | 545.8 | 4.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 875.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 541.5 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.9 | 93.4 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.5 | 270.5 | 4.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,702.1 | 6,835.5 | 4.78× faster |
| in-place mod | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 583.0 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.6 | 93.9 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,396.0 | 291.0 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 452.4 | 94.3 | 4.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,600.0 | 333.3 | 4.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 2,167.0 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.0 | 91.3 | 4.82× faster |
| zeros like | 1,024 elements | 805.0 | 166.8 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.5 | 500.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 168.8 | 4.84× faster |
| full like | 3 elements | 588.8 | 121.7 | 4.84× faster |
| zeros like: dtype=int | 512 elements | 827.1 | 170.8 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,885.4 | 1,008.3 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 474.5 | 97.9 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,645.5 | 750.0 | 4.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 583.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.9 | 97.0 | 4.88× faster |
| vecdot | 3 elements | 473.5 | 96.7 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.1 | 94.3 | 4.90× faster |
| repeat | 3 elements | 568.5 | 115.8 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.2 | 95.8 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 270.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| sum | 1,024 elements | 1,043.6 | 211.2 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.1 | 581.3 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.7 | 96.0 | 4.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 916.0 | 4.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 584.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.0 | 95.6 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.5 | 93.2 | 4.98× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,887.5 | 579.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,584.0 | 917.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 583.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 458.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as left operand | 475.0 | 94.6 | 5.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 875.0 | 5.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 154.2 | 5.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,600.0 | 5,887.5 | 5.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,808.4 | 558.3 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,875.0 | 1,958.0 | 5.04× faster |
| mod | 1,024 elements | 5,243.0 | 1,037.4 | 5.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 584.0 | 5.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 875.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| remainder | 1,024 elements | 5,273.0 | 1,037.3 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 495.4 | 97.4 | 5.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 583.0 | 5.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,814.5 | 354.2 | 5.12× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,666.7 | 325.0 | 5.13× faster |
| Arguments: take clip | 512 × 3, float64 | 4,445.8 | 866.6 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 458.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.5 | 895.5 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.5 | 917.0 | 5.16× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,895.5 | 1,917.0 | 5.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.0 | 916.0 | 5.16× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 120.9 | 5.17× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,218.8 | 5,820.8 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| amin | 1,024 elements | 913.1 | 175.7 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| amax | 1,024 elements | 914.6 | 175.0 | 5.23× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,289.5 | 437.5 | 5.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| clip | 1,024 elements | 1,877.3 | 356.9 | 5.26× faster |
| flatnonzero | 1,024 elements | 2,630.8 | 499.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 302.1 | 57.2 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| zeros like: dtype=bool | 512 elements | 754.1 | 141.6 | 5.33× faster |
| Output reuse: stack | 512 × 3, float64 | 6,147.9 | 1,154.2 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 125.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 666.5 | 125.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 584.0 | 5.35× faster |
| Array method: all | 3 elements | 639.5 | 119.5 | 5.35× faster |
| nonzero | 1,024 elements | 2,398.8 | 448.1 | 5.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.6 | 283.3 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.5 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 604.5 | 5.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 562.5 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 250.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.0 | 708.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,385.4 | 437.5 | 5.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 792.0 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=int | 8 elements | 708.4 | 129.2 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.4 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| random.randint | 1,024 elements | 8,433.7 | 1,536.9 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.8 | 275.0 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| linspace: dtype=float64 | 512 samples | 3,020.9 | 545.8 | 5.53× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,527.1 | 275.0 | 5.55× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,787.5 | 500.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| ravel multi index | 1,024 elements | 3,618.1 | 647.7 | 5.59× faster |
| interp.unordered | 1,024 elements | 52,464.0 | 9,388.8 | 5.59× faster |
| Array method: any | 1,024 elements | 1,142.5 | 203.5 | 5.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,393.7 | 779.1 | 5.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 709.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| tile | 1,024 elements | 1,859.2 | 328.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 520.5 | 5.68× faster |
| rad2deg | 1,024 elements | 1,271.8 | 222.6 | 5.71× faster |
| radians | 1,024 elements | 1,271.0 | 222.0 | 5.73× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,039.6 | 1,229.1 | 5.73× faster |
| deg2rad | 1,024 elements | 1,270.6 | 221.8 | 5.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,735.4 | 650.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| argmax | 3 elements | 607.5 | 105.6 | 5.75× faster |
| degrees | 1,024 elements | 1,271.7 | 220.7 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 6,635.4 | 1,150.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,834.0 | 5.77× faster |
| searchsorted | 3 elements | 568.5 | 98.5 | 5.77× faster |
| argmin | 3 elements | 618.5 | 107.1 | 5.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 304.2 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 416.5 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,170.8 | 370.9 | 5.85× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 300.0 | 5.88× faster |
| argwhere | 1,024 elements | 3,752.2 | 637.3 | 5.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 583.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.5 | 666.5 | 5.94× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.2 | 198.0 | 5.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 500.0 | 5.96× faster |
| Array method: mean | 3 elements | 1,197.3 | 200.4 | 5.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.8 | 200.0 | 5.98× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,391.7 | 400.0 | 5.98× faster |
| unique: return index | 512 elements | 13,612.5 | 2,275.0 | 5.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,202.1 | 366.7 | 6.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 583.0 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| fabs | 1,024 elements | 1,286.9 | 211.5 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,416.5 | 395.5 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 943.7 | 154.2 | 6.12× faster |
| hstack | 3 elements | 823.7 | 134.0 | 6.15× faster |
| around | 3 elements | 619.0 | 100.6 | 6.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,581.2 | 418.8 | 6.16× faster |
| inner | 3 elements | 471.5 | 76.5 | 6.16× faster |
| operator.matmul | 3 elements | 522.3 | 84.6 | 6.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,345.8 | 541.7 | 6.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 416.5 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.6 | 175.0 | 6.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 500.0 | 6.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,395.5 | 542.0 | 6.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 416.5 | 6.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,166.5 | 500.0 | 6.33× faster |
| argsort | 3 elements, non-monotonic | 734.0 | 115.8 | 6.34× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| linspace: dtype=int64 | 512 samples | 3,754.1 | 587.5 | 6.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.9 | 179.2 | 6.39× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,075.0 | 1,575.0 | 6.40× faster |
| mean | 1,024 elements | 1,575.4 | 245.8 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.5 | 792.0 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 416.5 | 6.45× faster |
| diagflat | 32 elements | 2,429.6 | 376.2 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,337.5 | 6.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,587.5 | 856.2 | 6.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,542.0 | 541.5 | 6.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,229.1 | 187.5 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 363.4 | 55.2 | 6.58× faster |
| dot | 3 elements | 363.7 | 55.2 | 6.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| unique: return index | 8 elements | 2,620.9 | 395.8 | 6.62× faster |
| ones | 3 elements | 537.2 | 80.9 | 6.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 363.0 | 54.6 | 6.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.9 | 779.2 | 6.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.0 | 625.0 | 6.77× faster |
| Output reuse: logical xor | 8 × 3, float64 | 931.3 | 137.5 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 137.5 | 6.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,023.0 | 150.0 | 6.82× faster |
| round | 3 elements | 583.4 | 85.5 | 6.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 179.1 | 6.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 8,008.3 | 1,170.8 | 6.84× faster |
| Arguments: unique options | 512 elements | 20,300.0 | 2,966.6 | 6.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.9 | 6.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 437.5 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| Output reuse: all | 512 × 3, float64 | 4,520.9 | 654.2 | 6.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,479.0 | 791.0 | 6.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,733.4 | 1,829.1 | 6.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,162.5 | 166.7 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,521.0 | 791.0 | 6.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 459.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 416.0 | 7.01× faster |
| take | 1,024 elements | 2,924.2 | 416.5 | 7.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.5 | 458.0 | 7.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| ones like | 3 elements | 695.2 | 98.1 | 7.09× faster |
| squared length | 3 elements | 382.1 | 53.9 | 7.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 417.0 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 382.8 | 53.9 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.0 | 7.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,483.4 | 1,752.0 | 7.13× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,168.7 | 304.2 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.0 | 292.0 | 7.13× faster |
| isclose | 1,024 elements | 9,709.4 | 1,360.8 | 7.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,504.2 | 1,750.0 | 7.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 381.3 | 53.1 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.5 | 458.0 | 7.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 708.0 | 7.21× faster |
| linspace: dtype=bool | 512 samples | 3,429.1 | 475.0 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 941.7 | 129.2 | 7.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,520.9 | 345.8 | 7.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,042.0 | 417.0 | 7.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,462.5 | 337.5 | 7.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 241.6 | 7.31× faster |
| argmin | 1,024 elements | 1,328.8 | 181.0 | 7.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 49,954.1 | 6,787.5 | 7.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,795.9 | 379.2 | 7.37× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 350.0 | 7.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 1,583.0 | 7.42× faster |
| linspace: dtype=int64 | 8 samples | 2,970.8 | 400.0 | 7.43× faster |
| allclose | 1,024 elements | 10,698.1 | 1,427.1 | 7.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 200.0 | 7.54× faster |
| ptp | 3 elements | 1,305.0 | 172.7 | 7.56× faster |
| outer | 3 elements | 1,082.5 | 143.1 | 7.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 417.0 | 7.64× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,048.0 | 1,575.0 | 7.65× faster |
| squared distance | 3 elements | 621.7 | 80.8 | 7.69× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 122.9 | 7.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,954.2 | 2,718.8 | 7.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 458.0 | 7.73× faster |
| cumsum | 3 elements | 852.5 | 110.2 | 7.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,518.8 | 195.9 | 7.75× faster |
| 3D vector squared distance | pre-existing rows | 629.5 | 80.8 | 7.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 417.0 | 7.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,163.0 | 149.1 | 7.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 458.5 | 7.81× faster |
| isposinf | 1,024 elements | 1,480.6 | 189.4 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 104.1 | 7.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 417.0 | 7.84× faster |
| random.uniform | 3 elements | 1,053.1 | 133.5 | 7.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 417.0 | 7.89× faster |
| nansum | 1,024 elements, finite/NaN | 4,203.7 | 532.3 | 7.90× faster |
| Arguments: interp period | 8 elements | 5,545.8 | 697.9 | 7.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 167.0 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D vector squared distance | pre-existing rows | 627.3 | 78.1 | 8.03× faster |
| linspace: retstep=True | 512 samples | 2,820.9 | 350.0 | 8.06× faster |
| zeros like | 3 elements | 634.5 | 78.5 | 8.08× faster |
| diagflat | 3 elements | 2,154.4 | 265.6 | 8.11× faster |
| prod | 3 elements | 835.0 | 102.9 | 8.11× faster |
| outer | 1,024 elements | 8,719.2 | 1,070.8 | 8.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 987.5 | 120.8 | 8.17× faster |
| linspace: endpoint=False | 512 samples | 2,629.2 | 320.8 | 8.20× faster |
| linspace: dtype=bool | 8 samples | 2,745.8 | 333.4 | 8.24× faster |
| std | 1,024 elements | 5,410.2 | 656.7 | 8.24× faster |
| cross | 1,024 × 3 | 14,905.2 | 1,795.4 | 8.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,627.1 | 195.9 | 8.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,212.5 | 145.9 | 8.31× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,629.1 | 195.8 | 8.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,441.6 | 650.0 | 8.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 209.0 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.6 | 500.0 | 8.38× faster |
| indices | 2 × 2 | 1,486.0 | 176.7 | 8.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.0 | 8.41× faster |
| var | 1,024 elements | 5,169.0 | 613.3 | 8.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,645.5 | 1,375.0 | 8.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,141.7 | 133.4 | 8.56× faster |
| cumprod | 3 elements | 819.1 | 95.1 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 667.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,420.8 | 279.2 | 8.67× faster |
| 3D vector distance | pre-existing rows | 952.4 | 109.8 | 8.67× faster |
| linspace: endpoint=False | 8 samples | 2,210.4 | 254.2 | 8.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| isneginf | 3 elements | 793.1 | 90.8 | 8.73× faster |
| distance | 3 elements | 953.7 | 109.0 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,883.4 | 441.7 | 8.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.1 | 125.0 | 8.83× faster |
| any | 3 elements | 1,111.5 | 125.6 | 8.85× faster |
| 2D vector distance | pre-existing rows | 949.1 | 106.3 | 8.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 458.0 | 9.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.0 | 458.5 | 9.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,220.8 | 2,225.0 | 9.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 187.5 | 9.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 250.0 | 9.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,366.7 | 362.5 | 9.29× faster |
| interp.periodic | 3 elements | 5,206.0 | 560.4 | 9.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,185.4 | 127.0 | 9.33× faster |
| sum | 3 elements | 846.0 | 90.5 | 9.35× faster |
| linspace | 1,024 elements | 2,949.3 | 314.0 | 9.39× faster |
| amax | 3 elements | 817.4 | 86.7 | 9.43× faster |
| clip | 3 elements | 1,147.0 | 121.3 | 9.46× faster |
| amin | 3 elements | 819.8 | 85.5 | 9.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,183.3 | 225.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.5 | 625.0 | 9.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,146.0 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 625.0 | 9.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.2 | 166.6 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,510.4 | 349.6 | 10.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.5 | 625.0 | 10.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,633.3 | 158.3 | 10.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,521.0 | 625.0 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 100.0 | 10.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,820.8 | 170.8 | 10.66× faster |
| Output reuse: mean | 8 × 3, float64 | 2,095.9 | 195.9 | 10.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,304.2 | 677.1 | 10.79× faster |
| mean | 3 elements | 1,360.0 | 125.4 | 10.85× faster |
| linalg.norm | 3 elements | 670.6 | 61.7 | 10.87× faster |
| 3D vector length (norm) | pre-existing rows | 678.1 | 61.7 | 10.99× faster |
| isposinf | 3 elements | 1,019.4 | 91.9 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 677.7 | 60.7 | 11.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| random.randint | 3 elements | 2,165.2 | 189.0 | 11.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.5 | 208.0 | 11.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,631.2 | 1,254.2 | 11.67× faster |
| nansum | 3 elements, finite/NaN | 2,159.8 | 183.8 | 11.75× faster |
| interp | 1,024 elements | 4,868.5 | 409.0 | 11.90× faster |
| any | 1,024 elements | 1,502.7 | 125.6 | 11.96× faster |
| all | 3 elements | 1,050.3 | 86.5 | 12.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 250.0 | 12.17× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.9 | 12.32× faster |
| Output reuse: var | 8 × 3, float64 | 5,095.8 | 412.5 | 12.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,770.5 | 458.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,812.0 | 458.0 | 12.69× faster |
| unique: return counts | 8 elements | 4,493.8 | 354.1 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,854.5 | 459.0 | 12.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 187.5 | 12.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,916.0 | 458.0 | 12.92× faster |
| roll | 3 elements | 3,286.7 | 253.3 | 12.98× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,547.9 | 195.9 | 13.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,650.0 | 2,320.9 | 13.21× faster |
| linalg.det | 3 × 3 | 1,460.2 | 110.5 | 13.21× faster |
| determinant | 3 × 3 | 1,464.7 | 110.5 | 13.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,697.9 | 570.8 | 13.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 458.5 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,187.5 | 458.0 | 13.51× faster |
| argwhere | 3 elements | 1,256.4 | 92.9 | 13.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,239.5 | 2,304.2 | 13.56× faster |
| Output reuse: std | 8 × 3, float64 | 5,406.3 | 398.0 | 13.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.5 | 13.63× faster |
| linspace | 3 elements | 2,258.6 | 161.5 | 13.99× faster |
| tile | 3 elements | 1,616.7 | 115.2 | 14.03× faster |
| normalize | 3 elements | 1,073.0 | 76.3 | 14.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.0 | 375.0 | 14.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,887.5 | 133.3 | 14.16× faster |
| Arguments: unique equal nan | 8 elements | 4,429.2 | 312.5 | 14.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 208.0 | 14.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,396.0 | 375.0 | 14.39× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,708.4 | 2,325.0 | 14.50× faster |
| 3D vector normalization | pre-existing rows | 1,112.2 | 76.4 | 14.56× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,491.7 | 1,875.0 | 14.66× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,681.3 | 1,873.0 | 14.78× faster |
| 2D vector normalization | pre-existing rows | 1,111.6 | 75.1 | 14.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.0 | 208.0 | 14.82× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,868.8 | 1,850.0 | 15.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,212.5 | 345.8 | 15.07× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,020.5 | 333.0 | 15.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,991.7 | 1,854.2 | 15.10× faster |
| Arguments: unique options | 8 elements | 7,775.0 | 512.5 | 15.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,062.5 | 333.0 | 15.20× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,860.4 | 437.5 | 15.68× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,779.2 | 808.4 | 15.81× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,306.3 | 145.8 | 15.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,193.8 | 327.0 | 15.88× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,512.5 | 1,604.2 | 15.90× faster |
| nanmin | 3 elements, finite/NaN | 1,515.8 | 95.0 | 15.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,973.0 | 1,616.6 | 16.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,972.9 | 433.3 | 16.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 333.5 | 16.24× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,520.5 | 333.5 | 16.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.5 | 187.5 | 16.56× faster |
| nanmax | 3 elements, finite/NaN | 1,521.0 | 91.7 | 16.59× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,712.7 | 1,660.4 | 16.69× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,672.9 | 1,581.3 | 16.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,945.9 | 1,587.5 | 16.97× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,110.4 | 300.0 | 17.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 334.0 | 17.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,709.0 | 334.0 | 17.09× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,708.0 | 333.0 | 17.14× faster |
| random.seed | seed value | 1,513.7 | 88.1 | 17.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,556.3 | 320.8 | 17.32× faster |
| Arguments: std correction | 8 × 3, float64 | 5,485.4 | 304.1 | 18.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,420.8 | 300.0 | 18.07× faster |
| Array protocol: contains | 3 int64 elements | 962.2 | 50.5 | 19.05× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,758.3 | 704.2 | 19.54× faster |
| unique | 3 elements | 3,959.0 | 187.0 | 21.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,539.6 | 2,300.0 | 22.41× faster |
| unique | 1,024 elements | 13,601.7 | 521.4 | 26.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,941.7 | 600.0 | 26.57× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,917.3 | 1,295.4 | 29.27× faster |
| unique: axis=0, return index | 8 × 2 | 13,014.6 | 437.5 | 29.75× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,125.0 | 606.2 | 29.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,870.8 | 5,425.0 | 31.68× faster |
| unique: axis=0, return counts | 512 × 2 | 126,597.9 | 3,977.1 | 31.83× faster |
| isclose | 3 elements | 7,349.4 | 218.3 | 33.67× faster |
| unique: axis=0, return counts | 8 × 2 | 14,733.3 | 437.5 | 33.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,079.1 | 4,058.3 | 34.76× faster |
| std | 3 elements | 4,562.3 | 121.5 | 37.55× faster |
| unique: axis=0, return index | 512 × 2 | 133,720.8 | 3,427.1 | 39.02× faster |
| var | 3 elements | 4,356.2 | 92.5 | 47.09× faster |
| allclose | 3 elements | 8,335.0 | 123.1 | 67.71× faster |
| 3D vector cross product | pre-existing rows | 9,505.0 | 80.8 | 117.64× faster |
| cross | 3 elements | 9,503.6 | 80.7 | 117.76× faster |
| Array protocol: repr | 3 int64 elements | 9,989.8 | 81.5 | 122.57× faster |
| coplanar | 4 points | 11,729.2 | 49.4 | 237.43× faster |
| coplanar | 1,024 points | 695,557.1 | 1,082.7 | 642.43× faster |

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

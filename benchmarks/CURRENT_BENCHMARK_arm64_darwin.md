# nvarray full benchmark (arm64, darwin)

**2026-12-16 12:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.09× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 58.8 | 61.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 60.6 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,752.3 | 2,800.8 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 59.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 58.8 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,983.4 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.1 | 38.1 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,027.1 | 9,933.4 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 38.1 | 37.4 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,112.5 | 11,845.9 | 1.02× faster |
| Array method: reshape | 1,024 elements | 140.4 | 136.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 220.1 | 212.4 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 203.7 | 192.9 | 1.06× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,180.0 | 11,010.8 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,329.4 | 46,594.4 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,890.0 | 58,086.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,510.0 | 51,206.7 | 1.14× faster |
| Array method: transpose | 1,024 elements | 151.9 | 130.8 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,666.0 | 38,370.0 | 1.16× faster |
| Array method: transpose | 3 elements | 152.5 | 130.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,260.2 | 1,071.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Array method: reshape | 3 elements | 139.9 | 115.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.0 | 138.7 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,310.4 | 5,016.7 | 1.26× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.8 | 8,316.7 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 135.4 | 105.4 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,797.9 | 5,247.9 | 1.30× faster |
| arcsinh | 1,024 elements | 7,268.5 | 5,586.2 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.0 | 16,917.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 764.5 | 579.2 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 95.9 | 71.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 95.9 | 71.5 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 708.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,400.0 | 11,329.1 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,470.9 | 11,333.3 | 1.37× faster |
| zeros | 1,024 elements | 243.2 | 177.7 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,597.9 | 11,372.9 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 333.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.6 | 1,074.6 | 1.38× faster |
| float64 | scalar 1,024 | 86.5 | 62.1 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,291.0 | 1.40× faster |
| float64 | scalar 3 | 86.9 | 61.7 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 220.8 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,052.7 | 1,429.3 | 1.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 220.9 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 5,167.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 322.9 | 216.7 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 5,000.0 | 1.51× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.4 | 220.8 | 1.51× faster |
| nvarray | 1,024 elements | 244.5 | 161.8 | 1.51× faster |
| sqrt | 1,024 elements | 603.9 | 393.6 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,125.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 204.2 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 750.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 225.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| iterable | 1,024 elements | 92.9 | 59.2 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.8 | 870.9 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 4,916.0 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 204.1 | 1.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 6,000.0 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.8 | 2,358.3 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 2,941.7 | 1.60× faster |
| iterable | 3 elements | 94.2 | 58.8 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.5 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.5 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.5 | 1.62× faster |
| log | 1,024 elements | 3,247.5 | 2,001.0 | 1.62× faster |
| sqrt out | 512 elements | 422.9 | 260.4 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 666.0 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| maximum | 1,024 elements | 504.3 | 309.5 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.9 | 733.4 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 435.4 | 266.7 | 1.63× faster |
| empty | 1,024 elements | 150.4 | 91.8 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 1,880.1 | 1,144.0 | 1.64× faster |
| minimum | 1,024 elements | 504.5 | 304.4 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.1 | 2,841.6 | 1.67× faster |
| Output reuse: sin | 512 × 3, float64 | 3,772.9 | 2,233.3 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.0 | 2,708.0 | 1.69× faster |
| ndim | 1,024 elements | 120.0 | 70.6 | 1.70× faster |
| log2 | 1,024 elements | 3,302.3 | 1,936.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,709.0 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.2 | 1.71× faster |
| array | 3 elements | 228.0 | 132.9 | 1.72× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 312.5 | 1.73× faster |
| zeros | 3 elements | 129.5 | 74.8 | 1.73× faster |
| Array method: flatten | 1,024 elements | 342.6 | 197.8 | 1.73× faster |
| frombuffer.writable | 3 elements | 141.5 | 81.5 | 1.74× faster |
| empty | 3 elements | 123.4 | 70.9 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 5,250.0 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.4 | 162.5 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 81.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 333.0 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| trunc | 3 elements | 237.3 | 135.0 | 1.76× faster |
| nvarray | 3 elements | 130.3 | 73.9 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,113.2 | 1,765.0 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 250.0 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,941.6 | 1.77× faster |
| Output reuse: radians | 8 × 3, float64 | 273.0 | 154.2 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,708.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,584.0 | 2,583.5 | 1.77× faster |
| Output reuse: ceil | 512 × 3, float64 | 443.7 | 250.0 | 1.77× faster |
| isinf | 1,024 elements | 380.4 | 214.2 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.5 | 375.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,625.0 | 1.78× faster |
| Array method: copy | 1,024 elements | 344.7 | 193.8 | 1.78× faster |
| isnan | 1,024 elements | 379.2 | 213.1 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 520.5 | 292.0 | 1.78× faster |
| log10 | 1,024 elements | 3,574.4 | 2,001.9 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,187.5 | 1.79× faster |
| cos | 1,024 elements | 2,855.4 | 1,590.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| concatenate | 1,024 elements | 691.7 | 383.8 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,750.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 325.0 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,166.5 | 1.81× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 237.5 | 1.82× faster |
| add | 1,024 elements | 463.8 | 253.7 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,125.0 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 233.3 | 1.84× faster |
| sin | 1,024 elements | 2,777.2 | 1,508.8 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,208.0 | 1.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,584.0 | 1.85× faster |
| subtract | 1,024 elements | 462.8 | 249.7 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,146.0 | 1.85× faster |
| multiply | 1,024 elements | 462.9 | 249.6 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,166.0 | 1.86× faster |
| Output reuse: divide | 512 × 3, float64 | 695.8 | 373.0 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 614.5 | 329.1 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 459.7 | 245.8 | 1.87× faster |
| logical not | 1,024 elements | 649.8 | 347.2 | 1.87× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 237.5 | 1.88× faster |
| trunc | 1,024 elements | 413.3 | 220.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,542.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 456.2 | 241.7 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.2 | 437.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 831.2 | 437.5 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 416.0 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 833.3 | 437.5 | 1.90× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,042.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 829.2 | 433.4 | 1.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,354.2 | 1.92× faster |
| Array method: copy | 3 elements | 174.3 | 90.6 | 1.92× faster |
| right shift | 1,024 elements | 496.4 | 258.0 | 1.92× faster |
| remainder | 3 elements | 275.6 | 142.9 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 295.8 | 1.93× faster |
| mod | 3 elements | 275.8 | 142.8 | 1.93× faster |
| true divide | 1,024 elements | 490.8 | 253.4 | 1.94× faster |
| divide | 1,024 elements | 490.7 | 253.3 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,502.1 | 1,803.8 | 1.94× faster |
| arcsinh | 3 elements | 251.5 | 129.2 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.4 | 158.4 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 2,408.4 | 1.95× faster |
| Array method: flatten | 3 elements | 178.4 | 91.4 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,792.0 | 1.95× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 529.2 | 1.96× faster |
| fromiter | 3 elements | 353.1 | 180.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,232.5 | 1,645.4 | 1.96× faster |
| left shift | 1,024 elements | 467.9 | 238.1 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 6,020.5 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 851.2 | 432.6 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 474.9 | 240.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,792.0 | 1.98× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 187.5 | 1.98× faster |
| size | 1,024 elements | 145.8 | 73.7 | 1.98× faster |
| bitwise or | 1,024 elements | 456.8 | 230.7 | 1.98× faster |
| bitwise and | 1,024 elements | 457.0 | 230.8 | 1.98× faster |
| empty like | 3 elements | 178.7 | 90.2 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 6,416.5 | 1.98× faster |
| bitwise xor | 1,024 elements | 457.3 | 230.4 | 1.98× faster |
| operator.right shift | 1,024 elements | 508.7 | 256.2 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 737.5 | 370.4 | 1.99× faster |
| arccos | 1,024 elements | 4,177.9 | 2,096.6 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.1 | 3,116.7 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.5 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 208.3 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 208.3 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| size | 3 elements | 148.3 | 74.0 | 2.00× faster |
| fabs | 3 elements | 235.2 | 117.1 | 2.01× faster |
| square | 1,024 elements | 404.4 | 200.8 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,445.9 | 2,206.3 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 2,801.4 | 1,386.9 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 341.6 | 168.7 | 2.02× faster |
| Arguments: fromiter count | 8 Python integers | 456.3 | 225.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 566.7 | 279.2 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 408.4 | 200.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.4 | 792.7 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,612.1 | 788.3 | 2.05× faster |
| operator.left shift | 1,024 elements | 483.1 | 236.0 | 2.05× faster |
| sqrt out | 8 elements | 239.6 | 116.7 | 2.05× faster |
| copy | 1,024 elements | 445.2 | 216.7 | 2.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.5 | 375.0 | 2.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.5 | 5,875.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 327.0 | 158.4 | 2.06× faster |
| reshape | 1,024 elements | 407.1 | 197.1 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.8 | 2,829.1 | 2.07× faster |
| integer operator.multiply | 1,024 elements, int64 | 754.1 | 364.7 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 2,650.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 923.0 | 445.8 | 2.07× faster |
| arctan | 1,024 elements | 3,984.6 | 1,921.9 | 2.07× faster |
| sin out | 512 elements | 1,770.8 | 854.1 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 1,375.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 156.3 | 2.08× faster |
| pow | 1,024 elements | 7,683.2 | 3,694.8 | 2.08× faster |
| power | 1,024 elements | 7,684.5 | 3,694.6 | 2.08× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 733.3 | 352.1 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 6,396.0 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 556.3 | 266.7 | 2.09× faster |
| arcsin | 3 elements | 240.0 | 115.0 | 2.09× faster |
| divmod | 1,024 elements | 5,253.7 | 2,513.9 | 2.09× faster |
| operator.xor | 1,024 elements | 474.8 | 226.7 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| frombuffer | 3 elements | 159.6 | 76.0 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 477.0 | 227.1 | 2.10× faster |
| arctan2 | 1,024 elements | 6,833.6 | 3,252.5 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 476.8 | 226.8 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| concatenate | 3 elements | 389.6 | 184.6 | 2.11× faster |
| integer less | 1,024 elements, int64 | 439.6 | 208.2 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 265.0 | 125.4 | 2.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 354.5 | 2.12× faster |
| frombuffer | 1,024 elements | 160.4 | 75.8 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 439.9 | 207.8 | 2.12× faster |
| integer less equal | 1,024 elements, int64 | 439.9 | 207.8 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 411.7 | 194.2 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,837.5 | 7,941.7 | 2.12× faster |
| integer negative | 1,024 elements, int64 | 410.6 | 193.6 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,375.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 258.3 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 612.5 | 287.5 | 2.13× faster |
| radians | 3 elements | 231.2 | 108.5 | 2.13× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 312.5 | 2.13× faster |
| integer greater | 1,024 elements, int64 | 443.3 | 208.0 | 2.13× faster |
| integer greater equal | 1,024 elements, int64 | 443.2 | 207.8 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 154.2 | 2.13× faster |
| arange | 1,024 elements | 435.0 | 203.7 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 4,604.5 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 4,584.0 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,229.2 | 1,979.2 | 2.14× faster |
| floor divide | 3 elements | 273.1 | 127.8 | 2.14× faster |
| integer add | 1,024 elements, int64 | 458.8 | 214.1 | 2.14× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 402.1 | 187.5 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.4 | 283.4 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 514.7 | 238.9 | 2.15× faster |
| true divide | 3 elements | 256.8 | 119.0 | 2.16× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,292.0 | 2.16× faster |
| logical or | 3 elements | 267.1 | 123.7 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,396.0 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.4 | 154.2 | 2.16× faster |
| log1p | 3 elements | 240.8 | 111.3 | 2.16× faster |
| integer positive | 1,024 elements, int64 | 416.5 | 192.4 | 2.16× faster |
| integer not equal | 1,024 elements, int64 | 450.1 | 207.9 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,520.5 | 4,396.0 | 2.17× faster |
| fmax | 1,024 elements | 504.4 | 232.9 | 2.17× faster |
| rint | 1,024 elements | 401.0 | 185.0 | 2.17× faster |
| bitwise invert | 1,024 elements | 412.6 | 190.3 | 2.17× faster |
| divide | 3 elements | 256.6 | 118.3 | 2.17× faster |
| integer minimum | 1,024 elements, int64 | 517.0 | 238.0 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 236.2 | 108.5 | 2.18× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Arguments: bincount weights | 8 elements | 354.2 | 162.5 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,056.2 | 2.18× faster |
| Array method: astype | 3 elements | 218.4 | 100.1 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer absolute | 1,024 elements, int64 | 415.3 | 189.9 | 2.19× faster |
| deg2rad | 3 elements | 234.4 | 107.0 | 2.19× faster |
| fmin | 1,024 elements | 506.2 | 230.8 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 1,292.0 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 612.5 | 279.2 | 2.19× faster |
| arctan | 3 elements | 240.6 | 109.6 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,850.0 | 841.7 | 2.20× faster |
| negative | 1,024 elements | 416.3 | 189.4 | 2.20× faster |
| log10 | 3 elements | 239.0 | 108.7 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 366.6 | 166.7 | 2.20× faster |
| integer operator.equal | 1,024 elements, int64 | 457.9 | 208.2 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 454.2 | 2.20× faster |
| integer operator.less | 1,024 elements, int64 | 458.5 | 208.2 | 2.20× faster |
| log2 | 3 elements | 238.1 | 108.1 | 2.20× faster |
| integer add | 3 elements, int64 | 261.9 | 118.9 | 2.20× faster |
| bitwise not | 1,024 elements | 412.8 | 187.4 | 2.20× faster |
| sinh | 3 elements | 241.5 | 109.6 | 2.20× faster |
| invert | 1,024 elements | 417.5 | 189.4 | 2.20× faster |
| log1p | 1,024 elements | 4,583.3 | 2,076.0 | 2.21× faster |
| where(condition): 1d | 8 elements | 266.7 | 120.8 | 2.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.6 | 208.1 | 2.21× faster |
| floor | 1,024 elements | 413.0 | 186.7 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,129.2 | 962.5 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 791.0 | 2.21× faster |
| Array method: max | 1,024 elements | 471.7 | 213.2 | 2.21× faster |
| expm1 | 3 elements | 238.3 | 107.7 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 187.5 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 430.7 | 194.0 | 2.22× faster |
| Array method: min | 1,024 elements | 472.4 | 212.7 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| integer operator.greater equal | 1,024 elements, int64 | 462.4 | 208.1 | 2.22× faster |
| integer operator.greater | 1,024 elements, int64 | 463.3 | 208.5 | 2.22× faster |
| exp | 3 elements | 235.6 | 106.0 | 2.22× faster |
| log | 3 elements | 238.1 | 107.1 | 2.22× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 241.7 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| absolute | 1,024 elements | 418.3 | 187.8 | 2.23× faster |
| random.rand | 1,024 elements | 3,757.5 | 1,683.3 | 2.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 375.0 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 266.7 | 2.23× faster |
| copysign | 3 elements | 256.9 | 114.8 | 2.24× faster |
| abs | 1,024 elements | 421.1 | 187.8 | 2.24× faster |
| tan | 1,024 elements | 3,566.7 | 1,590.3 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.3 | 127.9 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| integer operator.not equal | 1,024 elements, int64 | 469.7 | 208.4 | 2.25× faster |
| ceil | 1,024 elements | 411.8 | 182.6 | 2.26× faster |
| shape | 1,024 elements | 134.4 | 59.4 | 2.26× faster |
| squeeze | 1 × 16 × 64 | 203.8 | 90.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 459.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 937.5 | 412.5 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 13,089.6 | 5,758.4 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,292.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| Array method: all | 1,024 elements | 1,063.4 | 466.9 | 2.28× faster |
| integer operator.add | 1,024 elements, int64 | 479.1 | 210.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 425.6 | 186.4 | 2.28× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 1,833.0 | 2.28× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.3 | 188.2 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,146.0 | 1,812.5 | 2.29× faster |
| empty like | 1,024 elements | 206.2 | 90.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| fmin.different | 1,024 elements | 481.0 | 209.4 | 2.30× faster |
| logical and | 1,024 elements | 1,068.9 | 464.7 | 2.30× faster |
| vstack | 1,024 elements | 1,484.8 | 645.2 | 2.30× faster |
| rad2deg | 3 elements | 231.6 | 100.6 | 2.30× faster |
| integer multiply | 3 elements, int64 | 262.7 | 113.8 | 2.31× faster |
| shape | 3 elements | 136.2 | 59.0 | 2.31× faster |
| integer subtract | 3 elements, int64 | 260.4 | 112.8 | 2.31× faster |
| atleast 1d | 1,024 elements | 163.1 | 70.6 | 2.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,616.3 | 699.6 | 2.31× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 325.0 | 2.32× faster |
| atleast 1d | 3 elements | 163.3 | 70.2 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,141.7 | 5,647.9 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| operator.divmod | 1,024 elements | 2,261.0 | 970.4 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,097.9 | 5,616.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 729.5 | 312.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| signbit | 1,024 elements | 347.7 | 148.8 | 2.34× faster |
| where(condition): 2d | 8 × 2 | 458.4 | 195.8 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 431.3 | 184.1 | 2.34× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 108.4 | 2.34× faster |
| integer divmod | 1,024 elements, int64 | 2,247.1 | 958.4 | 2.34× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.1 | 108.3 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 354.5 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,545.9 | 5,752.0 | 2.35× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,266.7 | 537.5 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 875.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,104.0 | 3,854.5 | 2.36× faster |
| count nonzero | 3 elements | 167.7 | 71.0 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.0 | 3,834.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,089.5 | 5,527.1 | 2.37× faster |
| degrees | 3 elements | 234.8 | 98.9 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,709.0 | 3,667.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| operator.floordiv | 1,024 elements | 1,624.0 | 683.4 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,919.8 | 9,223.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,729.5 | 3,667.0 | 2.38× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| isfinite | 1,024 elements | 367.9 | 154.2 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 500.0 | 209.0 | 2.39× faster |
| copy | 3 elements | 280.2 | 117.1 | 2.39× faster |
| integer power | 3 elements, int64 | 262.4 | 109.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 312.5 | 2.40× faster |
| integer pow | 3 elements, int64 | 262.8 | 109.5 | 2.40× faster |
| arctan2 | 3 elements | 272.1 | 113.3 | 2.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.8 | 112.5 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 916.0 | 2.41× faster |
| copysign | 1,024 elements | 701.7 | 290.8 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.9 | 433.4 | 2.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,552.1 | 5,593.7 | 2.42× faster |
| reshape | 3 elements | 417.5 | 172.3 | 2.42× faster |
| operator.divmod | 3 elements | 635.9 | 262.4 | 2.42× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,589.5 | 5,595.8 | 2.43× faster |
| normalize | 1,024 elements | 1,477.5 | 608.2 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,664.6 | 5,612.5 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 104.2 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| transpose | 16 × 64 | 236.7 | 96.9 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,243.8 | 916.7 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 229.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| square | 3 elements | 236.7 | 96.5 | 2.45× faster |
| transpose | 1 × 3 | 237.3 | 96.7 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,402.1 | 570.8 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,709.0 | 1,917.0 | 2.46× faster |
| signbit | 3 elements | 226.9 | 92.3 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,729.5 | 1,916.0 | 2.47× faster |
| right shift | 3 elements | 259.0 | 104.9 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 281.3 | 113.9 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| integer divmod | 3 elements, int64 | 621.5 | 251.4 | 2.47× faster |
| integer maximum | 3 elements, int64 | 260.4 | 105.3 | 2.47× faster |
| isinf | 3 elements | 234.0 | 94.4 | 2.48× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| column stack | 1,024 elements | 1,866.0 | 752.3 | 2.48× faster |
| isnan | 3 elements | 233.8 | 94.2 | 2.48× faster |
| Output reuse: clip | 512 × 3, float64 | 2,245.9 | 902.0 | 2.49× faster |
| bincount | 3 elements | 234.4 | 94.0 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 334.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 334.0 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 334.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 834.0 | 334.0 | 2.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.4 | 104.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 5,291.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| integer minimum | 3 elements, int64 | 263.1 | 104.8 | 2.51× faster |
| rint | 3 elements | 230.6 | 91.5 | 2.52× faster |
| unravel index | 3 elements | 469.0 | 186.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| round.decimals | 1,024 elements | 1,999.4 | 791.9 | 2.52× faster |
| maximum | 3 elements | 265.4 | 105.1 | 2.53× faster |
| 3D vector component-wise division | pre-existing rows | 273.7 | 108.3 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,562.5 | 4,166.5 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 229.5 | 2.54× faster |
| minimum | 3 elements | 265.3 | 104.4 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 4,500.0 | 2.54× faster |
| isfinite | 3 elements | 234.2 | 91.9 | 2.55× faster |
| around.decimals | 1,024 elements | 1,995.8 | 782.9 | 2.55× faster |
| logical and | 3 elements | 267.6 | 104.9 | 2.55× faster |
| left shift | 3 elements | 261.0 | 102.2 | 2.55× faster |
| Arguments: interp period | 512 elements | 9,687.5 | 3,791.7 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,229.5 | 4,000.0 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 266.6 | 104.2 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 666.6 | 260.4 | 2.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 258.4 | 2.56× faster |
| hypot | 3 elements | 263.4 | 102.7 | 2.56× faster |
| unique: return counts | 512 elements | 7,641.7 | 2,977.1 | 2.57× faster |
| 2D vector component-wise division | pre-existing rows | 272.4 | 106.1 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 292.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,542.0 | 4,104.0 | 2.57× faster |
| nonzero | 3 elements | 339.0 | 131.9 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| atleast 2d | 1,024 elements | 309.6 | 120.4 | 2.57× faster |
| sin | 3 elements | 236.8 | 92.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,063.0 | 3,520.5 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.5 | 4,458.0 | 2.58× faster |
| squared distance | 1,024 elements | 988.9 | 384.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 277.1 | 107.6 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,145.5 | 833.0 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| atleast 2d | 3 elements | 309.8 | 120.2 | 2.58× faster |
| integer operator.multiply | 3 elements, int64 | 280.5 | 108.8 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,095.8 | 425.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,458.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,479.2 | 572.9 | 2.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 100.0 | 2.58× faster |
| integer floor divide | 3 elements, int64 | 262.7 | 101.7 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 106.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 209.0 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 604.1 | 233.3 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 5,187.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 833.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 270.8 | 2.60× faster |
| sign | 1,024 elements | 983.2 | 377.4 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 208.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| tan | 3 elements | 237.7 | 90.8 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| sign | 3 elements | 237.8 | 90.8 | 2.62× faster |
| arccos | 3 elements | 240.2 | 91.7 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| integer operator.power | 3 elements, int64 | 274.0 | 104.5 | 2.62× faster |
| isscalar | 1,024 elements | 469.0 | 178.7 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,291.5 | 3,917.0 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,833.0 | 4,500.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.0 | 4,500.0 | 2.63× faster |
| integer remainder | 3 elements, int64 | 262.7 | 99.9 | 2.63× faster |
| integer mod | 3 elements, int64 | 262.5 | 99.8 | 2.63× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 416.7 | 158.3 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.1 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 3,458.5 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 156.3 | 2.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.8 | 254.1 | 2.64× faster |
| isscalar | 3 elements | 473.1 | 179.2 | 2.64× faster |
| bitwise xor | 3 elements | 260.8 | 98.5 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 291.0 | 2.65× faster |
| integer negative | 3 elements, int64 | 237.4 | 89.6 | 2.65× faster |
| unravel index | 1,024 elements | 1,875.4 | 707.3 | 2.65× faster |
| linalg.norm | 1,024 elements | 822.7 | 310.2 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 3,291.0 | 2.66× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,437.5 | 916.5 | 2.66× faster |
| arcsin | 1,024 elements | 4,506.5 | 1,691.7 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| bitwise and | 3 elements | 260.4 | 97.7 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.5 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 312.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| cos | 3 elements | 241.1 | 90.3 | 2.67× faster |
| bitwise or | 3 elements | 261.2 | 97.8 | 2.67× faster |
| searchsorted | 1,024 elements | 8,114.2 | 3,033.3 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.5 | 3,250.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,520.5 | 5,041.5 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 792.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 792.0 | 2.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.8 | 250.0 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,302.1 | 1,975.0 | 2.68× faster |
| Output reuse: fmin | 8 × 3, float64 | 414.5 | 154.2 | 2.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 666.7 | 248.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,417.0 | 2.69× faster |
| fmax | 3 elements | 266.2 | 99.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,562.5 | 5,020.5 | 2.70× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 416.7 | 154.2 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,937.5 | 4,416.5 | 2.70× faster |
| integer pow | 1,024 elements, int64 | 1,825.2 | 674.4 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer abs | 3 elements, int64 | 236.1 | 87.1 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| operator.right shift | 3 elements | 274.5 | 101.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 812.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,146.0 | 4,833.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| integer absolute | 3 elements, int64 | 239.0 | 87.8 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 2,479.2 | 2.72× faster |
| integer power | 1,024 elements, int64 | 1,824.4 | 669.6 | 2.72× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| positive | 3 elements | 235.3 | 86.1 | 2.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 979.2 | 358.3 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.5 | 4,833.0 | 2.73× faster |
| column stack | 3 elements | 1,080.4 | 395.2 | 2.73× faster |
| invert | 3 elements | 239.0 | 87.3 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,845.8 | 674.1 | 2.74× faster |
| fmin | 3 elements | 266.2 | 97.1 | 2.74× faster |
| flip | 1,024 elements | 265.8 | 96.9 | 2.74× faster |
| bitwise invert | 3 elements | 239.8 | 87.3 | 2.75× faster |
| bitwise not | 3 elements | 239.8 | 87.3 | 2.75× faster |
| flip | 3 elements | 265.8 | 96.7 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,833.5 | 666.4 | 2.75× faster |
| diag | 32 elements | 908.1 | 330.0 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,845.7 | 670.6 | 2.75× faster |
| integer equal | 3 elements, int64 | 263.4 | 95.4 | 2.76× faster |
| integer less | 3 elements, int64 | 263.4 | 95.4 | 2.76× faster |
| operator.left shift | 3 elements | 276.5 | 100.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 577.7 | 208.9 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.2 | 625.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,250.0 | 2.77× faster |
| integer not equal | 3 elements, int64 | 263.1 | 95.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| integer greater equal | 3 elements, int64 | 264.3 | 95.3 | 2.77× faster |
| integer less equal | 3 elements, int64 | 263.6 | 95.0 | 2.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,491.6 | 537.5 | 2.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 983.3 | 354.2 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 750.0 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,856.6 | 668.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| vstack | 3 elements | 1,154.6 | 414.6 | 2.78× faster |
| integer greater | 3 elements, int64 | 264.1 | 94.8 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 209.0 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 812.5 | 291.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,250.0 | 2.80× faster |
| pow | 3 elements | 277.5 | 99.1 | 2.80× faster |
| power | 3 elements | 277.5 | 99.1 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.2 | 314.6 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,752.1 | 625.0 | 2.80× faster |
| less | 3 elements | 267.7 | 95.3 | 2.81× faster |
| diagonal | 1 × 3 | 401.2 | 142.7 | 2.81× faster |
| bool | scalar 3 | 159.0 | 56.5 | 2.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.4 | 145.8 | 2.81× faster |
| arange | 3 elements | 266.1 | 94.5 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| equal | 3 elements | 268.8 | 95.4 | 2.82× faster |
| bool | scalar 1,024 | 159.2 | 56.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 812.5 | 2.82× faster |
| not equal | 3 elements | 269.2 | 95.4 | 2.82× faster |
| less equal | 3 elements | 268.1 | 95.0 | 2.82× faster |
| greater equal | 3 elements | 268.7 | 95.0 | 2.83× faster |
| greater | 3 elements | 268.2 | 94.8 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,833.5 | 1,000.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| operator.floordiv | 3 elements | 277.5 | 97.9 | 2.83× faster |
| ix  | 1,024 elements | 1,293.6 | 456.3 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| integer positive | 3 elements, int64 | 240.3 | 84.7 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| diagonal | 32 × 32 | 407.1 | 142.9 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 272.7 | 95.7 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.5 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,209.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 834.0 | 291.5 | 2.86× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 362.5 | 2.86× faster |
| sqrt | 3 elements | 229.0 | 80.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,208.0 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.7 | 493.8 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,556.2 | 541.7 | 2.87× faster |
| floor divide | 1,024 elements | 5,162.4 | 1,795.4 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 833.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 708.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 895.5 | 2.89× faster |
| Array method: astype | 1,024 elements | 656.2 | 227.4 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,116.7 | 733.3 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,292.0 | 4,583.0 | 2.90× faster |
| stack | 1,024 elements | 1,588.9 | 547.7 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 229.5 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| negative | 3 elements | 236.6 | 81.4 | 2.91× faster |
| around.decimals | 3 elements | 1,462.5 | 502.9 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 916.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.5 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,208.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,312.5 | 792.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,583.0 | 4,645.5 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 242.4 | 82.9 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,292.0 | 4,542.0 | 2.93× faster |
| matmul | 1,024 elements | 661.0 | 225.8 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D vector absolute value | pre-existing rows | 242.8 | 82.9 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.6 | 2,770.8 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 281.0 | 95.9 | 2.93× faster |
| integer operator.less | 3 elements, int64 | 281.1 | 95.9 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 3,917.0 | 2.94× faster |
| operator.xor | 3 elements | 278.6 | 94.8 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,562.5 | 4,604.5 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 281.6 | 95.6 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.9 | 82.1 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,542.0 | 3,917.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.3 | 325.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,917.0 | 4,375.0 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 282.0 | 95.5 | 2.95× faster |
| random.uniform | 1,024 elements | 5,084.8 | 1,721.7 | 2.95× faster |
| squeeze | 1 × 3 | 194.4 | 65.8 | 2.95× faster |
| Output reuse: divide | 8 × 3, float64 | 406.3 | 137.5 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,822.9 | 616.7 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 283.1 | 95.7 | 2.96× faster |
| integer operator.bitwise and | 3 elements, int64 | 280.0 | 94.6 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.3 | 94.7 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 249.8 | 84.3 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 283.0 | 95.5 | 2.96× faster |
| abs | 3 elements | 239.4 | 80.7 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 645.5 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 708.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,375.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,542.0 | 3,875.0 | 2.98× faster |
| absolute | 3 elements | 240.3 | 80.6 | 2.98× faster |
| round.decimals | 3 elements | 1,460.6 | 489.6 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.9 | 425.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,209.0 | 4,417.0 | 2.99× faster |
| fliplr | 1,024 elements | 229.0 | 76.5 | 2.99× faster |
| fliplr | 3 elements | 229.6 | 76.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 167.0 | 2.99× faster |
| dot | 1,024 elements | 510.2 | 170.4 | 2.99× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 545.9 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| ix  | 3 elements | 1,297.5 | 432.9 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.5 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,542.0 | 3,833.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| array | 1,024 elements | 20,078.3 | 6,659.9 | 3.01× faster |
| array equiv | 3 elements | 916.5 | 303.8 | 3.02× faster |
| diag | 3 elements | 648.1 | 214.4 | 3.02× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 1,833.0 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,645.5 | 875.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,229.0 | 4,375.0 | 3.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,395.5 | 792.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.7 | 137.5 | 3.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 997.9 | 329.2 | 3.03× faster |
| diff | 1,024 elements | 1,328.1 | 438.1 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,741.6 | 1,562.5 | 3.03× faster |
| logical not | 3 elements | 244.2 | 80.4 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| Array method: max | 3 elements | 377.6 | 124.2 | 3.04× faster |
| integer operator.invert | 3 elements, int64 | 253.2 | 83.2 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 792.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 792.0 | 3.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,833.0 | 3,875.0 | 3.05× faster |
| determinant | 32 × 32 | 4,865.4 | 1,592.9 | 3.05× faster |
| Arguments: searchsorted right | 512 elements | 675.0 | 220.9 | 3.06× faster |
| Array method: prod | 3 elements | 435.4 | 142.3 | 3.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 804.1 | 262.5 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.5 | 3,250.0 | 3.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 584.0 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,895.5 | 3,875.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 583.0 | 3.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,012.5 | 329.2 | 3.08× faster |
| linalg.det | 32 × 32 | 4,902.7 | 1,592.8 | 3.08× faster |
| Array method: min | 3 elements | 378.3 | 122.9 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| ceil | 3 elements | 238.6 | 77.4 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 252.2 | 81.8 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 270.5 | 3.08× faster |
| floor | 3 elements | 238.7 | 77.4 | 3.08× faster |
| integer operator.positive | 3 elements, int64 | 252.3 | 81.8 | 3.08× faster |
| 3D vector unary plus | pre-existing rows | 253.4 | 82.1 | 3.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.0 | 3,833.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| add | 3 elements | 263.9 | 85.4 | 3.09× faster |
| broadcast arrays | 1,024 elements | 749.0 | 242.1 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,664.5 | 537.5 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,645.5 | 1,500.0 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 3,833.0 | 3.10× faster |
| broadcast arrays | 3 elements | 750.8 | 242.1 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 241.7 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,209.0 | 3.10× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,458.5 | 791.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,670.9 | 537.5 | 3.11× faster |
| integer operator.absolute | 3 elements, int64 | 250.5 | 80.5 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 317.1 | 101.7 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 708.0 | 3.12× faster |
| random.rand | 3 elements | 344.4 | 110.2 | 3.13× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,475.0 | 1,110.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.5 | 583.5 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.5 | 1,458.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 583.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,254.1 | 716.6 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 145.5 | 3.15× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 970.8 | 308.4 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.6 | 354.1 | 3.15× faster |
| fmin.different | 3 elements | 242.5 | 76.9 | 3.15× faster |
| Output reuse: round | 512 × 3, float64 | 814.6 | 258.3 | 3.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.8 | 133.4 | 3.15× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.9 | 385.5 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| inner | 1,024 elements | 611.5 | 192.7 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 991.7 | 312.5 | 3.17× faster |
| hypot | 1,024 elements | 2,281.9 | 718.8 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 229.5 | 3.18× faster |
| distance | 1,024 elements | 1,311.8 | 412.5 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 250.0 | 3.18× faster |
| eye | 32 × 32 | 958.7 | 300.8 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,875.0 | 3.19× faster |
| in-place bitwise xor | 1,024 elements | 666.5 | 209.0 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,566.6 | 2,370.8 | 3.19× faster |
| flatnonzero | 3 elements | 582.3 | 182.1 | 3.20× faster |
| sort | 3 elements, non-monotonic | 518.8 | 162.1 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,329.2 | 1,975.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,374.5 | 4,166.5 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.5 | 687.5 | 3.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,025.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| count nonzero | 1,024 elements | 513.1 | 159.2 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.1 | 683.4 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,008.3 | 312.5 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 709.0 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 364.6 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,416.5 | 4,145.5 | 3.24× faster |
| hstack | 1,024 elements | 1,172.7 | 361.7 | 3.24× faster |
| logical xor | 1,024 elements | 983.2 | 303.1 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.5 | 3.26× faster |
| less | 1,024 elements | 678.2 | 208.3 | 3.26× faster |
| not equal | 1,024 elements | 678.2 | 208.0 | 3.26× faster |
| greater | 1,024 elements | 678.4 | 208.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| less equal | 1,024 elements | 679.3 | 208.0 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 854.5 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| equal | 1,024 elements | 679.0 | 207.8 | 3.27× faster |
| moveaxis | 16 × 64 | 1,561.7 | 477.9 | 3.27× faster |
| greater equal | 1,024 elements | 679.1 | 207.8 | 3.27× faster |
| moveaxis | 1 × 3 | 1,561.2 | 477.5 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.8 | 816.7 | 3.27× faster |
| subtract | 3 elements | 262.0 | 79.9 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,958.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 583.5 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 14,062.1 | 4,280.9 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,570.8 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 583.0 | 3.29× faster |
| array equiv | 1,024 elements | 1,371.7 | 417.1 | 3.29× faster |
| multiply | 3 elements | 262.6 | 79.8 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,916.0 | 2,708.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 917.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 3D vector negation | pre-existing rows | 252.4 | 76.5 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,937.5 | 3,917.0 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.5 | 3.31× faster |
| int64 | scalar 1,024 | 182.3 | 55.0 | 3.31× faster |
| cumprod | 1,024 elements | 4,444.9 | 1,340.7 | 3.32× faster |
| positive | 1,024 elements | 637.7 | 192.2 | 3.32× faster |
| int64 | scalar 3 | 182.5 | 55.0 | 3.32× faster |
| intp | scalar 3 | 182.5 | 55.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| squared length | 1,024 elements | 532.1 | 160.1 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.5 | 125.0 | 3.33× faster |
| 2D vector negation | pre-existing rows | 252.6 | 75.8 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,333.0 | 1,000.0 | 3.33× faster |
| intp | scalar 1,024 | 182.7 | 54.8 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 2,708.0 | 3.34× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,272.9 | 381.2 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,646.0 | 791.5 | 3.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 666.0 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 583.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 917.0 | 3.36× faster |
| array equal | 3 elements | 780.8 | 231.3 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.5 | 542.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,737.5 | 1,400.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 750.0 | 3.39× faster |
| frombuffer.offset | 3 elements | 344.0 | 101.2 | 3.40× faster |
| all | 1,024 elements | 1,478.5 | 434.5 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.0 | 709.0 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.8 | 335.4 | 3.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 250.0 | 3.42× faster |
| eye | 2 × 2 | 660.8 | 193.3 | 3.42× faster |
| operator.matmul | 1,024 elements | 676.9 | 197.9 | 3.42× faster |
| rollaxis | 16 × 64 | 390.2 | 114.0 | 3.42× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 108.3 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 584.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,208.0 | 1,812.0 | 3.43× faster |
| rollaxis | 1 × 3 | 391.0 | 114.0 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,258.3 | 658.3 | 3.43× faster |
| diff | 3 elements | 1,119.6 | 326.3 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 1,502.1 | 437.5 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,292.0 | 958.0 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| full | 1,024 elements | 631.7 | 183.8 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,762.5 | 2,543.7 | 3.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 875.0 | 3.45× faster |
| trace | 32 × 32 | 692.9 | 200.4 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,751.2 | 505.6 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.5 | 1,791.5 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,854.5 | 3.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 875.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,334.0 | 959.0 | 3.48× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,000.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 3D vector addition | pre-existing rows | 281.8 | 80.6 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 709.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,834.0 | 1,667.0 | 3.50× faster |
| logical or | 1,024 elements | 1,069.9 | 305.7 | 3.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 250.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 421.7 | 120.2 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.1 | 179.1 | 3.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,542.0 | 1,292.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,937.5 | 1,687.5 | 3.52× faster |
| 2D vector addition | pre-existing rows | 281.7 | 79.8 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 179.2 | 3.53× faster |
| vecdot | 1,024 elements | 639.0 | 180.8 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,541.5 | 1,000.0 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,004.2 | 283.4 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,209.0 | 1,750.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 833.0 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 187.5 | 3.55× faster |
| Array method: any | 3 elements | 730.8 | 205.6 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 187.5 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,229.0 | 1,750.0 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.0 | 292.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 584.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,875.0 | 1,645.5 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 875.0 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 875.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 875.0 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 875.0 | 3.57× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 510.4 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.8 | 270.8 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.5 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,834.0 | 1,625.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 1,312.5 | 3.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 125.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| array equal | 1,024 elements | 1,244.2 | 345.4 | 3.60× faster |
| meshgrid | two 32-element vectors | 6,492.5 | 1,801.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.3 | 425.0 | 3.61× faster |
| 3D vector subtraction | pre-existing rows | 277.4 | 76.8 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,897.9 | 6,602.1 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 792.0 | 3.63× faster |
| divmod | 3 elements | 628.8 | 173.2 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 968.8 | 266.7 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,175.0 | 1,975.0 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,170.8 | 1,972.9 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,960.5 | 6,587.5 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,042.0 | 3.64× faster |
| Arguments: take clip | 8 × 3, float64 | 729.2 | 200.0 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 708.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,209.0 | 3.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 125.0 | 3.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 125.0 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 125.0 | 3.67× faster |
| isneginf | 1,024 elements | 1,137.9 | 309.6 | 3.68× faster |
| where | 1,024 elements | 1,058.5 | 287.9 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,979.5 | 1,625.0 | 3.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.3 | 76.7 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.9 | 1,804.2 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| 2D vector subtraction | pre-existing rows | 276.9 | 75.1 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,604.5 | 1,791.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,604.5 | 1,791.0 | 3.69× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 814.6 | 220.8 | 3.69× faster |
| trace | 1 × 3 | 684.6 | 185.2 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,645.5 | 2,875.0 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.5 | 1,000.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,583.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 583.5 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 583.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| full like | 1,024 elements | 751.5 | 202.1 | 3.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.5 | 834.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,104.5 | 833.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 792.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,916.5 | 1,583.0 | 3.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.1 | 75.2 | 3.74× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.9 | 112.5 | 3.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 167.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,459.0 | 1,458.5 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,531.2 | 6,550.0 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,512.5 | 6,533.3 | 3.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,187.5 | 583.0 | 3.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,708.4 | 454.2 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,584.0 | 1,750.0 | 3.76× faster |
| repeat | 1,024 elements | 1,272.5 | 338.1 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 708.0 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.6 | 216.7 | 3.77× faster |
| identity | 32 × 32 | 1,237.9 | 328.3 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,458.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 187.5 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,541.5 | 1,729.5 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 791.0 | 208.5 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 916.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 833.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,193.8 | 6,606.3 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 917.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,583.0 | 1,458.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,343.8 | 6,608.4 | 3.84× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,583.3 | 412.5 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 425.0 | 110.4 | 3.85× faster |
| take | 3 elements | 591.9 | 153.7 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,504.1 | 1,425.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 916.5 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,958.5 | 1,542.0 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,485.4 | 6,593.8 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 916.0 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,520.8 | 1,425.0 | 3.87× faster |
| Output reuse: equal | 8 × 3, float64 | 420.8 | 108.4 | 3.88× faster |
| stack | 3 elements | 1,244.5 | 320.5 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,520.5 | 3.88× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 209.0 | 3.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.8 | 191.7 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,858.3 | 991.6 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,629.2 | 6,568.7 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,854.5 | 1,500.0 | 3.90× faster |
| expand dims | 1,024 elements | 917.5 | 234.4 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 979.1 | 250.0 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 425.0 | 108.4 | 3.92× faster |
| ones | 1,024 elements | 725.4 | 184.1 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,583.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| expand dims | 3 elements | 925.6 | 234.2 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.6 | 131.3 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 1,541.7 | 3.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,145.5 | 1,042.0 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.5 | 133.4 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,333.5 | 1,584.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 375.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.5 | 1,458.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,354.5 | 1,584.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,691.7 | 420.8 | 4.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 750.0 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 540.1 | 134.1 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.0 | 708.0 | 4.03× faster |
| broadcast shapes | 3 elements | 753.7 | 186.9 | 4.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.5 | 542.0 | 4.04× faster |
| ravel multi index | 3 elements | 602.3 | 149.2 | 4.04× faster |
| broadcast shapes | 1,024 elements | 753.7 | 186.7 | 4.04× faster |
| in-place mod | 1,024 elements | 2,020.5 | 500.0 | 4.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,679.2 | 414.5 | 4.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 460.3 | 113.6 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 708.0 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 541.2 | 132.8 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 542.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,292.0 | 1,542.0 | 4.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,000.0 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 354.5 | 4.12× faster |
| integer true divide | 3 elements, int64 | 552.0 | 133.6 | 4.13× faster |
| Arguments: searchsorted right | 8 elements | 654.1 | 158.3 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 557.3 | 134.8 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,137.5 | 275.0 | 4.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,520.5 | 2,541.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 687.5 | 166.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| around | 1,024 elements | 796.0 | 192.1 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 545.7 | 131.5 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.9 | 191.7 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 562.1 | 135.3 | 4.15× faster |
| fromiter | 1,024 elements | 11,784.0 | 2,833.3 | 4.16× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,020.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 750.0 | 4.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 975.0 | 233.4 | 4.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,958.0 | 708.0 | 4.18× faster |
| argmax | 1,024 elements | 1,295.6 | 310.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,460.6 | 1,064.6 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,312.5 | 4.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.0 | 770.5 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 535.9 | 127.5 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 563.7 | 134.1 | 4.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,156.3 | 275.0 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 543.1 | 129.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 541.7 | 128.6 | 4.21× faster |
| round | 1,024 elements | 781.0 | 185.1 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.8 | 508.3 | 4.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,562.5 | 2,500.0 | 4.23× faster |
| integer divide | 3 elements, int64 | 564.7 | 133.5 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 354.5 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,855.4 | 4,686.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 167.0 | 4.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 529.3 | 124.7 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 831.2 | 195.8 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 333.5 | 4.25× faster |
| Output reuse: equal | 512 × 3, float64 | 972.9 | 229.1 | 4.25× faster |
| interp.unordered | 3 elements | 495.8 | 116.7 | 4.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,125.0 | 500.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.0 | 333.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,416.5 | 333.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,389.5 | 795.8 | 4.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 977.0 | 229.2 | 4.26× faster |
| Output reuse: less | 512 × 3, float64 | 977.1 | 229.2 | 4.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 835.4 | 195.8 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,098.0 | 491.6 | 4.27× faster |
| ptp | 1,024 elements | 1,501.3 | 351.7 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 166.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,245.8 | 758.3 | 4.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,542.0 | 1,292.0 | 4.29× faster |
| Output reuse: greater | 512 × 3, float64 | 983.3 | 229.2 | 4.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 483.3 | 112.5 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 334.0 | 4.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 542.0 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 542.0 | 4.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 875.0 | 4.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,771.0 | 875.0 | 4.31× faster |
| Array method: mean | 1,024 elements | 1,385.6 | 321.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,414.6 | 327.0 | 4.33× faster |
| array split | 1,024 elements | 3,508.1 | 810.6 | 4.33× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 559.4 | 129.2 | 4.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 565.0 | 130.4 | 4.33× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 487.5 | 112.5 | 4.33× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 487.5 | 112.5 | 4.33× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 487.5 | 112.5 | 4.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,792.0 | 875.0 | 4.33× faster |
| identity | 2 × 2 | 901.9 | 208.1 | 4.33× faster |
| in-place left shift | 3 elements | 542.0 | 125.0 | 4.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,289.6 | 758.3 | 4.34× faster |
| Array method: sum | 3 elements | 383.6 | 88.3 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,123.8 | 4,627.9 | 4.35× faster |
| Output reuse: left shift | 8 × 3, int64 | 489.5 | 112.5 | 4.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 565.0 | 129.8 | 4.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,062.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 354.0 | 4.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 475.0 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 916.5 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 554.1 | 126.9 | 4.37× faster |
| interp | 3 elements | 498.8 | 114.2 | 4.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 791.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,167.0 | 4.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,854.5 | 875.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 709.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 708.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 500.0 | 4.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 792.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 583.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 667.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.5 | 291.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,042.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.0 | 333.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,214.5 | 947.9 | 4.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 917.0 | 4.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,084.0 | 917.0 | 4.45× faster |
| split | 1,024 elements | 3,856.0 | 864.8 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 5,963.3 | 1,330.8 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 667.0 | 4.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 917.0 | 4.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 917.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,112.5 | 468.7 | 4.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,791.5 | 1,062.5 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,000.0 | 1,108.4 | 4.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 792.0 | 4.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 604.5 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,750.0 | 604.5 | 4.55× faster |
| broadcast to | 3 elements | 1,394.4 | 306.3 | 4.55× faster |
| integer operator.true divide | 3 elements, int64 | 572.7 | 125.7 | 4.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 667.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,666.0 | 584.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 584.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 583.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,396.3 | 305.2 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| array split | 3 elements | 3,047.5 | 662.7 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| prod | 1,024 elements | 2,150.6 | 467.1 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 208.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 416.0 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 583.0 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 604.5 | 4.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 750.0 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 458.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 583.5 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 417.0 | 4.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 583.0 | 4.65× faster |
| indices | 32 × 32 | 2,072.9 | 445.4 | 4.65× faster |
| bincount | 1,024 elements | 1,549.6 | 332.7 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 500.0 | 4.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 750.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 625.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,579.1 | 337.5 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,862.5 | 1,466.6 | 4.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 2,187.5 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,368.7 | 291.6 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| full | 3 elements | 473.1 | 100.2 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 450.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,354.0 | 709.0 | 4.73× faster |
| split | 3 elements | 3,398.5 | 718.1 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.5 | 167.0 | 4.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 958.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 792.0 | 167.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 468.6 | 98.6 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,771.0 | 583.0 | 4.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,620.8 | 550.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 584.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 583.0 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.5 | 4.79× faster |
| matmul | 3 elements | 518.0 | 108.2 | 4.79× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,750.0 | 6,827.1 | 4.80× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,881.3 | 1,016.7 | 4.80× faster |
| ones like | 1,024 elements | 875.8 | 182.3 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 822.9 | 170.9 | 4.82× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,297.9 | 477.1 | 4.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,625.0 | 959.0 | 4.82× faster |
| full like | 3 elements | 576.0 | 119.4 | 4.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 958.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 170.8 | 4.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 625.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 291.5 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,416.5 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 667.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,062.5 | 625.0 | 4.90× faster |
| zeros like | 1,024 elements | 806.7 | 164.4 | 4.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 709.0 | 4.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 585.5 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 454.9 | 92.5 | 4.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,666.5 | 542.0 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 583.5 | 4.93× faster |
| 2D vector subtraction | existing row, tuple as left operand | 465.0 | 94.3 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 467.5 | 94.8 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 312.5 | 4.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.6 | 93.9 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,291.5 | 666.0 | 4.94× faster |
| where | 3 elements | 532.5 | 107.7 | 4.94× faster |
| vecdot | 3 elements | 472.9 | 95.6 | 4.95× faster |
| sum | 1,024 elements | 1,052.5 | 212.7 | 4.95× faster |
| 3D vector addition | existing row, tuple as right operand | 491.9 | 99.3 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 467.3 | 94.3 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.7 | 583.4 | 4.96× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,812.5 | 566.7 | 4.96× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 833.5 | 167.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 458.0 | 91.7 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D vector addition | existing row, tuple as left operand | 469.6 | 93.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 541.5 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 208.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 329.1 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.4 | 450.0 | 5.02× faster |
| repeat | 3 elements | 566.0 | 112.5 | 5.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 917.0 | 5.04× faster |
| mod | 1,024 elements | 5,236.4 | 1,036.3 | 5.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,662.5 | 5,868.8 | 5.05× faster |
| remainder | 1,024 elements | 5,237.6 | 1,036.2 | 5.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 708.0 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 584.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 583.0 | 5.07× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.3 | 154.2 | 5.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,800.0 | 354.2 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 479.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 479.5 | 5.08× faster |
| 3D vector subtraction | existing row, tuple as left operand | 490.0 | 96.3 | 5.09× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 120.9 | 5.10× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 479.2 | 93.9 | 5.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.3 | 95.4 | 5.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 618.7 | 120.9 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 491.0 | 95.6 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 493.6 | 96.0 | 5.14× faster |
| amin | 1,024 elements | 918.9 | 178.6 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 481.6 | 93.4 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 270.5 | 5.16× faster |
| amax | 1,024 elements | 922.1 | 178.6 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 500.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| in-place floor divide | 3 elements | 541.0 | 104.5 | 5.18× faster |
| in-place bitwise or | 3 elements | 541.0 | 104.5 | 5.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 583.0 | 5.18× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 562.5 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,185.4 | 5,816.7 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 417.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,604.5 | 500.0 | 5.21× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 1,917.0 | 5.22× faster |
| 3D vector addition | existing row, tuple as left operand | 494.1 | 94.6 | 5.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| flatnonzero | 1,024 elements | 2,630.0 | 501.0 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 503.6 | 95.8 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.5 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 302.8 | 57.2 | 5.29× faster |
| nonzero | 1,024 elements | 2,387.5 | 451.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| clip | 1,024 elements | 1,908.2 | 358.5 | 5.32× faster |
| Output reuse: stack | 512 × 3, float64 | 6,127.1 | 1,150.0 | 5.33× faster |
| Arguments: take clip | 512 × 3, float64 | 4,475.0 | 839.6 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.5 | 500.0 | 5.33× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,229.0 | 1,917.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 458.0 | 5.37× faster |
| zeros like: dtype=bool | 512 elements | 760.4 | 141.6 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.9 | 450.0 | 5.38× faster |
| Array method: all | 3 elements | 655.4 | 121.6 | 5.39× faster |
| zeros like: dtype=int | 8 elements | 720.9 | 133.4 | 5.40× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 133.3 | 5.41× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,533.3 | 283.4 | 5.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,812.5 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| zeros like: dtype=float | 8 elements | 727.1 | 133.3 | 5.45× faster |
| integer true divide | 1,024 elements, int64 | 1,621.2 | 297.2 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 167.0 | 5.49× faster |
| integer divide | 1,024 elements, int64 | 1,616.0 | 294.4 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 167.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 687.5 | 125.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,139.2 | 207.1 | 5.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 541.0 | 5.51× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,541.7 | 279.1 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| random.randint | 1,024 elements | 8,484.8 | 1,535.2 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 791.0 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 625.0 | 5.53× faster |
| interp.unordered | 1,024 elements | 52,029.0 | 9,394.8 | 5.54× faster |
| ravel multi index | 1,024 elements | 3,610.0 | 650.8 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,550.0 | 279.1 | 5.55× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,404.2 | 787.5 | 5.59× faster |
| linspace: dtype=float64 | 512 samples | 3,054.2 | 545.8 | 5.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,854.2 | 508.3 | 5.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 270.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 459.0 | 5.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,631.8 | 287.5 | 5.68× faster |
| rad2deg | 1,024 elements | 1,276.6 | 223.7 | 5.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 708.0 | 5.71× faster |
| tile | 1,024 elements | 1,863.8 | 325.6 | 5.72× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,747.9 | 654.2 | 5.73× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 167.0 | 5.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 958.5 | 167.0 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,648.0 | 1,152.0 | 5.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 958.0 | 166.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 417.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,089.5 | 1,220.8 | 5.81× faster |
| deg2rad | 1,024 elements | 1,277.1 | 219.7 | 5.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,187.5 | 204.2 | 5.82× faster |
| degrees | 1,024 elements | 1,277.9 | 219.6 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,437.5 | 417.0 | 5.85× faster |
| argmin | 3 elements | 607.5 | 103.8 | 5.85× faster |
| radians | 1,024 elements | 1,276.5 | 218.1 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,414.6 | 412.5 | 5.85× faster |
| Array method: mean | 3 elements | 1,186.9 | 202.3 | 5.87× faster |
| argmax | 3 elements | 610.4 | 104.0 | 5.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 433.4 | 5.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 300.0 | 5.89× faster |
| operator.matmul | 3 elements | 516.0 | 87.5 | 5.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 375.0 | 5.90× faster |
| searchsorted | 3 elements | 570.8 | 96.7 | 5.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,166.6 | 366.7 | 5.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 500.0 | 5.92× faster |
| argwhere | 1,024 elements | 3,765.5 | 635.4 | 5.93× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.5 | 295.8 | 5.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.8 | 204.2 | 5.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,020.5 | 667.0 | 6.03× faster |
| fabs | 1,024 elements | 1,284.4 | 212.5 | 6.04× faster |
| inner | 3 elements | 468.8 | 77.1 | 6.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,118.8 | 183.3 | 6.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 416.0 | 6.11× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,339.6 | 545.8 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| unique: return index | 512 elements | 13,850.0 | 2,248.0 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| around | 3 elements | 619.4 | 100.4 | 6.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.5 | 458.0 | 6.19× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.0 | 208.5 | 6.19× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,291.5 | 208.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 958.3 | 154.2 | 6.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 416.5 | 6.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 195.8 | 6.26× faster |
| argsort | 3 elements, non-monotonic | 713.3 | 114.0 | 6.26× faster |
| hstack | 3 elements | 843.9 | 134.5 | 6.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,979.5 | 792.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 208.0 | 6.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 208.0 | 6.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 183.4 | 6.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| linspace: dtype=int64 | 512 samples | 3,783.3 | 595.9 | 6.35× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,100.0 | 1,583.3 | 6.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 542.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 417.0 | 6.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,691.7 | 1,350.0 | 6.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 229.5 | 6.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 542.0 | 6.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 542.0 | 6.46× faster |
| mean | 1,024 elements | 1,575.6 | 242.9 | 6.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.0 | 208.0 | 6.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 458.0 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 416.0 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 416.0 | 6.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.5 | 791.0 | 6.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 708.0 | 6.59× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.2 | 175.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 459.0 | 6.63× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,856.2 | 1,185.4 | 6.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 792.0 | 6.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,222.9 | 787.5 | 6.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 625.0 | 6.63× faster |
| diagflat | 32 elements | 2,483.5 | 374.2 | 6.64× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 183.4 | 6.68× faster |
| 3D vector dot product | pre-existing rows | 370.2 | 55.3 | 6.69× faster |
| dot | 3 elements | 369.7 | 55.2 | 6.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,396.0 | 208.0 | 6.71× faster |
| unique: return index | 8 elements | 2,662.5 | 395.9 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 458.0 | 6.73× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,614.6 | 829.2 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D vector dot product | pre-existing rows | 369.5 | 54.5 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,164.5 | 170.9 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 660.4 | 6.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 209.0 | 6.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 945.8 | 137.5 | 6.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.9 | 137.5 | 6.88× faster |
| ones | 3 elements | 558.7 | 81.2 | 6.88× faster |
| round | 3 elements | 594.3 | 86.3 | 6.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,177.0 | 170.9 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 417.0 | 6.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 20,431.2 | 2,956.2 | 6.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,729.5 | 250.0 | 6.92× faster |
| ones like | 3 elements | 692.3 | 99.6 | 6.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 416.0 | 6.96× faster |
| take | 1,024 elements | 2,898.3 | 415.0 | 6.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,729.2 | 1,820.8 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 292.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,470.8 | 350.0 | 7.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,385.4 | 1,754.2 | 7.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 292.0 | 7.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 500.0 | 7.08× faster |
| isclose | 1,024 elements | 9,696.9 | 1,363.5 | 7.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,456.3 | 1,750.0 | 7.12× faster |
| Output reuse: take | 8 × 3, float64 | 1,043.7 | 145.9 | 7.15× faster |
| Output reuse: logical or | 8 × 3, float64 | 954.2 | 133.3 | 7.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 250.0 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.5 | 709.0 | 7.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 341.7 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 708.0 | 7.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| argmin | 1,024 elements | 1,294.4 | 179.6 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,202.0 | 304.1 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 3,443.8 | 475.0 | 7.25× faster |
| squared length | 3 elements | 389.4 | 53.6 | 7.26× faster |
| 3D vector squared length | pre-existing rows | 390.8 | 53.6 | 7.29× faster |
| 2D vector squared length | pre-existing rows | 389.8 | 53.0 | 7.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 479.5 | 7.39× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,808.4 | 379.2 | 7.41× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 404.2 | 7.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,764.5 | 237.5 | 7.43× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 348.0 | 7.44× faster |
| allclose | 1,024 elements | 10,678.1 | 1,425.2 | 7.49× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,533.3 | 204.2 | 7.51× faster |
| outer | 3 elements | 1,084.8 | 144.0 | 7.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,459.0 | 459.0 | 7.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 51,260.4 | 6,781.2 | 7.56× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,135.5 | 150.0 | 7.57× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,584.0 | 7.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 250.0 | 7.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,812.5 | 500.0 | 7.62× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,087.5 | 1,583.4 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 250.0 | 7.67× faster |
| cumsum | 3 elements | 847.7 | 110.2 | 7.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,570.8 | 204.1 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,229.5 | 416.5 | 7.75× faster |
| ptp | 3 elements | 1,326.9 | 171.0 | 7.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 166.5 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,155.6 | 532.7 | 7.80× faster |
| isposinf | 1,024 elements | 1,483.3 | 188.1 | 7.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,320.8 | 2,691.7 | 7.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 829.2 | 104.1 | 7.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 209.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| random.uniform | 3 elements | 1,060.8 | 132.3 | 8.02× faster |
| Array protocol: contains | 1,024 int64 elements | 1,174.8 | 146.5 | 8.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,375.0 | 667.0 | 8.06× faster |
| outer | 1,024 elements | 8,643.7 | 1,070.0 | 8.08× faster |
| linspace: retstep=True | 512 samples | 2,864.6 | 354.1 | 8.09× faster |
| Arguments: interp period | 8 elements | 5,668.8 | 700.0 | 8.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.1 | 120.8 | 8.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,629.2 | 200.0 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,042.0 | 250.0 | 8.17× faster |
| zeros like | 3 elements | 642.6 | 78.3 | 8.21× faster |
| linspace: endpoint=False | 512 samples | 2,685.4 | 327.1 | 8.21× faster |
| linspace: dtype=bool | 8 samples | 2,793.8 | 339.6 | 8.23× faster |
| var | 1,024 elements | 5,188.5 | 627.7 | 8.27× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,654.1 | 200.0 | 8.27× faster |
| diagflat | 3 elements | 2,164.0 | 260.8 | 8.30× faster |
| prod | 3 elements | 842.3 | 101.5 | 8.30× faster |
| squared distance | 3 elements | 637.7 | 76.8 | 8.30× faster |
| 3D vector squared distance | pre-existing rows | 640.4 | 76.9 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.6 | 502.1 | 8.35× faster |
| std | 1,024 elements | 5,460.0 | 653.3 | 8.36× faster |
| cross | 1,024 × 3 | 14,988.1 | 1,791.6 | 8.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.5 | 458.0 | 8.37× faster |
| indices | 2 × 2 | 1,492.3 | 177.5 | 8.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 208.0 | 8.41× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.2 | 145.9 | 8.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,487.5 | 650.0 | 8.44× faster |
| linspace: retstep=True | 8 samples | 2,437.5 | 287.5 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 167.0 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| isneginf | 3 elements | 783.3 | 92.1 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,245.8 | 262.5 | 8.56× faster |
| 2D vector squared distance | pre-existing rows | 637.8 | 74.5 | 8.56× faster |
| any | 3 elements | 1,101.9 | 128.3 | 8.59× faster |
| cumprod | 3 elements | 815.9 | 94.8 | 8.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,791.0 | 208.0 | 8.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 208.0 | 8.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,792.0 | 208.0 | 8.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,854.5 | 1,375.0 | 8.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 375.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 209.0 | 8.78× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.0 | 8.81× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.1 | 125.0 | 8.83× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 441.7 | 8.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,104.5 | 458.0 | 8.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 459.0 | 9.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,179.2 | 2,220.8 | 9.09× faster |
| 3D vector distance | pre-existing rows | 963.5 | 105.3 | 9.15× faster |
| interp.periodic | 3 elements | 5,161.0 | 563.5 | 9.16× faster |
| distance | 3 elements | 962.8 | 105.1 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| amax | 3 elements | 831.0 | 90.2 | 9.21× faster |
| sum | 3 elements | 855.3 | 92.1 | 9.29× faster |
| amin | 3 elements | 827.7 | 88.9 | 9.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,373.0 | 358.4 | 9.41× faster |
| 2D vector distance | pre-existing rows | 965.1 | 102.4 | 9.42× faster |
| linspace | 1,024 elements | 2,988.5 | 313.9 | 9.52× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 209.0 | 9.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,208.3 | 125.0 | 9.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,208.3 | 225.0 | 9.81× faster |
| roll | 1,024 elements | 3,465.6 | 351.5 | 9.86× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,218.8 | 225.0 | 9.86× faster |
| clip | 3 elements | 1,169.9 | 118.3 | 9.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,208.5 | 625.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,209.0 | 625.0 | 9.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,702.1 | 170.8 | 9.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,229.0 | 625.0 | 9.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,666.0 | 167.0 | 9.98× faster |
| Output reuse: mean | 8 × 3, float64 | 2,091.6 | 204.2 | 10.24× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,660.4 | 160.5 | 10.35× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,318.7 | 702.0 | 10.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,827.0 | 175.0 | 10.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,542.0 | 625.0 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,583.0 | 625.0 | 10.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,583.5 | 625.0 | 10.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,584.0 | 625.0 | 10.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,208.0 | 208.0 | 10.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,066.7 | 100.0 | 10.67× faster |
| linalg.norm | 3 elements | 679.1 | 61.7 | 11.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 208.0 | 11.02× faster |
| 3D vector length (norm) | pre-existing rows | 680.5 | 61.7 | 11.03× faster |
| 2D vector length (norm) | pre-existing rows | 678.5 | 60.7 | 11.18× faster |
| mean | 3 elements | 1,366.7 | 122.1 | 11.19× faster |
| isposinf | 3 elements | 1,021.2 | 91.0 | 11.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,116.7 | 183.5 | 11.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,933.3 | 1,293.7 | 11.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,417.0 | 209.0 | 11.56× faster |
| interp | 1,024 elements | 4,855.2 | 416.5 | 11.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,437.5 | 208.5 | 11.69× faster |
| any | 1,024 elements | 1,492.7 | 127.1 | 11.74× faster |
| random.randint | 3 elements | 2,187.9 | 185.2 | 11.81× faster |
| all | 3 elements | 1,060.5 | 88.6 | 11.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 250.0 | 12.16× faster |
| Output reuse: var | 8 × 3, float64 | 5,177.1 | 422.9 | 12.24× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,510.4 | 120.8 | 12.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,577.1 | 204.2 | 12.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 250.0 | 12.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,875.0 | 459.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,895.5 | 459.0 | 12.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,937.5 | 459.0 | 12.94× faster |
| unique: return counts | 8 elements | 4,547.9 | 350.0 | 12.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 250.0 | 13.00× faster |
| roll | 3 elements | 3,257.5 | 247.5 | 13.16× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,727.1 | 2,333.3 | 13.17× faster |
| Output reuse: std | 8 × 3, float64 | 5,470.8 | 412.5 | 13.26× faster |
| linalg.det | 3 × 3 | 1,465.7 | 110.4 | 13.28× faster |
| determinant | 3 × 3 | 1,471.1 | 110.3 | 13.34× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,202.1 | 2,304.2 | 13.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,417.0 | 250.0 | 13.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,270.5 | 458.5 | 13.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,291.0 | 459.0 | 13.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,291.0 | 458.5 | 13.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,312.5 | 459.0 | 13.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,745.8 | 562.5 | 13.77× faster |
| argwhere | 3 elements | 1,266.7 | 91.3 | 13.87× faster |
| tile | 3 elements | 1,619.8 | 115.0 | 14.09× faster |
| Arguments: unique equal nan | 8 elements | 4,518.8 | 320.8 | 14.09× faster |
| normalize | 3 elements | 1,095.7 | 77.7 | 14.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.0 | 375.0 | 14.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,887.5 | 133.3 | 14.16× faster |
| linspace | 3 elements | 2,296.4 | 161.5 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,395.5 | 375.0 | 14.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 208.0 | 14.42× faster |
| 3D vector normalization | pre-existing rows | 1,122.6 | 77.6 | 14.47× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,204.2 | 1,879.1 | 14.48× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,762.5 | 2,329.2 | 14.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,431.2 | 1,883.3 | 14.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,479.5 | 375.0 | 14.61× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,860.4 | 466.7 | 14.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,629.2 | 1,860.4 | 14.85× faster |
| 2D vector normalization | pre-existing rows | 1,122.1 | 75.5 | 14.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,841.7 | 1,854.2 | 15.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,310.4 | 352.1 | 15.08× faster |
| Arguments: unique options | 8 elements | 7,827.1 | 514.6 | 15.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 208.0 | 15.22× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,006.2 | 458.3 | 15.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,104.0 | 333.0 | 15.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 208.0 | 15.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,791.0 | 375.0 | 15.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,166.5 | 333.0 | 15.52× faster |
| Arguments: var correction | 8 × 3, float64 | 5,241.7 | 337.5 | 15.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 209.0 | 15.55× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,800.0 | 816.7 | 15.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,325.0 | 145.9 | 15.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,798.0 | 1,612.5 | 16.00× faster |
| nanmin | 3 elements, finite/NaN | 1,518.1 | 94.8 | 16.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 209.0 | 16.15× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,216.7 | 1,612.5 | 16.26× faster |
| nanmax | 3 elements, finite/NaN | 1,519.0 | 91.2 | 16.66× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,462.5 | 1,587.5 | 16.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,212.5 | 1,631.5 | 16.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,583.5 | 333.0 | 16.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,593.8 | 1,583.4 | 16.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,227.1 | 308.3 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.0 | 16.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,652.1 | 329.2 | 17.17× faster |
| random.seed | seed value | 1,512.5 | 87.9 | 17.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,770.5 | 334.0 | 17.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,516.6 | 312.5 | 17.65× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,512.5 | 308.4 | 17.87× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,764.6 | 720.8 | 19.10× faster |
| Array protocol: contains | 3 int64 elements | 1,006.6 | 50.5 | 19.93× faster |
| unique | 3 elements | 3,916.0 | 183.0 | 21.40× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 52,458.4 | 2,304.2 | 22.77× faster |
| unique | 1,024 elements | 13,609.6 | 522.6 | 26.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,210.4 | 591.7 | 27.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,172.1 | 1,296.0 | 28.68× faster |
| unique: axis=0, return index | 8 × 2 | 13,116.7 | 435.5 | 30.12× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,233.3 | 595.8 | 30.60× faster |
| unique: axis=0, return counts | 8 × 2 | 14,860.4 | 441.7 | 33.64× faster |
| isclose | 3 elements | 7,433.3 | 215.4 | 34.51× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,741.7 | 5,450.0 | 35.55× faster |
| unique: axis=0, return counts | 512 × 2 | 144,272.9 | 4,008.3 | 35.99× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 159,752.1 | 4,097.9 | 38.98× faster |
| std | 3 elements | 4,732.1 | 120.8 | 39.17× faster |
| unique: axis=0, return index | 512 × 2 | 152,135.4 | 3,483.4 | 43.67× faster |
| var | 3 elements | 4,425.6 | 92.5 | 47.84× faster |
| allclose | 3 elements | 8,310.2 | 122.7 | 67.73× faster |
| 3D vector cross product | pre-existing rows | 9,519.8 | 81.3 | 117.09× faster |
| cross | 3 elements | 9,594.4 | 81.9 | 117.15× faster |
| Array protocol: repr | 3 int64 elements | 9,995.4 | 81.5 | 122.64× faster |
| coplanar | 4 points | 11,739.4 | 49.4 | 237.64× faster |
| coplanar | 1,024 points | 696,180.0 | 1,081.9 | 643.48× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:45 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.4 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,763.7 | 2,800.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 59.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 58.8 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,983.4 | 1.00× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 304.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.1 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,018.7 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,837.5 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.3 | 138.7 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 202.9 | 192.4 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 219.8 | 208.3 | 1.06× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,879.6 | 10,728.3 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,124.0 | 46,304.4 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,664.6 | 58,020.6 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,141.0 | 50,890.8 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.2 | 1,077.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,443.8 | 38,147.3 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: ravel | 3 elements | 97.2 | 80.6 | 1.21× faster |
| Array method: ravel | 1,024 elements | 97.2 | 80.6 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 339.6 | 1.21× faster |
| Array method: reshape | 3 elements | 143.3 | 117.1 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,304.2 | 5,137.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.0 | 137.3 | 1.24× faster |
| Array method: transpose | 1,024 elements | 159.2 | 128.1 | 1.24× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,320.8 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,779.1 | 5,277.1 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.3 | 103.3 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| Array method: transpose | 3 elements | 165.8 | 128.1 | 1.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 17,041.5 | 1.30× faster |
| arcsinh | 1,024 elements | 7,285.2 | 5,583.3 | 1.30× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 541.5 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 579.1 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 114.6 | 87.5 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.5 | 16,833.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,362.5 | 11,312.5 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,395.9 | 11,291.7 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.0 | 1,080.7 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,581.3 | 11,370.9 | 1.37× faster |
| zeros | 1,024 elements | 243.2 | 177.1 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 333.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,437.5 | 5,292.0 | 1.41× faster |
| float64 | scalar 1,024 | 88.3 | 61.9 | 1.43× faster |
| float64 | scalar 3 | 88.3 | 61.7 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,166.5 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| nvarray | 1,024 elements | 239.5 | 161.0 | 1.49× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 558.3 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 208.3 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 220.8 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.9 | 212.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,074.3 | 1,373.6 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,562.5 | 5,000.0 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,770.5 | 1,167.0 | 1.52× faster |
| sqrt | 1,024 elements | 596.5 | 392.7 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,777.1 | 2,483.3 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.7 | 889.5 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 225.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 216.6 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 202.1 | 1.55× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 220.9 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| repeat | 1,024 elements | 1,274.8 | 821.7 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 279.2 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 6,083.0 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,895.5 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,104.5 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 202.0 | 1.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 667.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,362.5 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 650.0 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,710.4 | 2,945.8 | 1.60× faster |
| iterable | 1,024 elements | 95.2 | 59.4 | 1.60× faster |
| maximum | 1,024 elements | 498.4 | 310.0 | 1.61× faster |
| iterable | 3 elements | 95.6 | 59.4 | 1.61× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| isnan | 1,024 elements | 380.8 | 236.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.3 | 733.3 | 1.61× faster |
| empty | 1,024 elements | 145.6 | 90.1 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,792.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| log | 1,024 elements | 3,259.4 | 2,000.6 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 554.2 | 1.63× faster |
| isinf | 1,024 elements | 380.6 | 232.9 | 1.63× faster |
| sqrt out | 512 elements | 429.2 | 262.5 | 1.64× faster |
| nvarray | 3 elements | 126.5 | 77.1 | 1.64× faster |
| minimum | 1,024 elements | 499.0 | 303.8 | 1.64× faster |
| var | 1,024 elements | 5,186.7 | 3,139.4 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,102.0 | 1,270.8 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,923.3 | 1,159.8 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,847.9 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 256.3 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.4 | 201.7 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 208.4 | 1.68× faster |
| zeros | 3 elements | 126.2 | 75.1 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,243.7 | 1.68× faster |
| array | 3 elements | 224.3 | 133.4 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Array method: copy | 1,024 elements | 336.3 | 199.4 | 1.69× faster |
| empty | 3 elements | 119.6 | 70.9 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| ndim | 1,024 elements | 120.0 | 70.4 | 1.70× faster |
| ndim | 3 elements | 120.0 | 70.2 | 1.71× faster |
| log2 | 1,024 elements | 3,315.0 | 1,936.9 | 1.71× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 154.2 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 312.5 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 5,292.0 | 1.73× faster |
| var | 3 elements | 4,419.0 | 2,542.7 | 1.74× faster |
| frombuffer.writable | 3 elements | 142.1 | 81.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,625.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.0 | 158.3 | 1.75× faster |
| round.decimals | 1,024 elements | 1,992.3 | 1,137.9 | 1.75× faster |
| around.decimals | 1,024 elements | 1,983.5 | 1,132.7 | 1.75× faster |
| trunc | 1,024 elements | 410.4 | 233.7 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 142.5 | 81.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,625.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,941.7 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 325.0 | 1.77× faster |
| trunc | 3 elements | 240.4 | 135.8 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,145.5 | 5,708.5 | 1.78× faster |
| logical not | 1,024 elements | 639.4 | 359.4 | 1.78× faster |
| cos | 1,024 elements | 2,850.4 | 1,593.7 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,791.0 | 1.79× faster |
| log10 | 1,024 elements | 3,587.1 | 2,000.0 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,066.7 | 5,612.5 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| add | 1,024 elements | 458.7 | 254.9 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| isfinite | 1,024 elements | 369.4 | 204.0 | 1.81× faster |
| Array method: flatten | 3 elements | 174.2 | 96.2 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 447.9 | 247.3 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 375.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.9 | 245.8 | 1.81× faster |
| Array method: copy | 3 elements | 168.9 | 93.1 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,058.5 | 1,682.0 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.1 | 400.0 | 1.82× faster |
| subtract | 1,024 elements | 457.2 | 250.5 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 204.2 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,437.5 | 5,166.0 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,125.0 | 1.83× faster |
| concatenate | 1,024 elements | 684.6 | 374.0 | 1.83× faster |
| sin | 1,024 elements | 2,772.8 | 1,512.3 | 1.83× faster |
| fmin | 1,024 elements | 506.5 | 276.2 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| multiply | 1,024 elements | 459.8 | 249.9 | 1.84× faster |
| fmax | 1,024 elements | 506.2 | 274.4 | 1.84× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,167.0 | 1.86× faster |
| sin out | 8 elements | 270.8 | 145.8 | 1.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 5,541.0 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.4 | 325.0 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,312.5 | 6,542.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.1 | 437.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 505.1 | 265.5 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 875.0 | 459.0 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 183.4 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| mod | 3 elements | 274.7 | 143.6 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,395.5 | 1.91× faster |
| right shift | 1,024 elements | 493.6 | 257.9 | 1.91× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,362.5 | 1.92× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.3 | 241.1 | 1.92× faster |
| square | 1,024 elements | 402.3 | 209.8 | 1.92× faster |
| remainder | 3 elements | 275.2 | 143.4 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 158.4 | 1.92× faster |
| divide | 1,024 elements | 487.6 | 253.7 | 1.92× faster |
| fmin.different | 1,024 elements | 482.1 | 250.8 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,000.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.9 | 166.7 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,125.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.1 | 300.0 | 1.93× faster |
| true divide | 1,024 elements | 489.5 | 253.3 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.3 | 158.4 | 1.93× faster |
| integer multiply | 1,024 elements, int64 | 720.9 | 371.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,479.5 | 1,792.0 | 1.94× faster |
| fromiter | 3 elements | 347.3 | 178.7 | 1.94× faster |
| rint | 1,024 elements | 397.7 | 204.6 | 1.94× faster |
| sinh | 1,024 elements | 3,509.4 | 1,802.1 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.3 | 2,412.5 | 1.95× faster |
| bitwise and | 1,024 elements | 452.5 | 231.9 | 1.95× faster |
| bitwise or | 1,024 elements | 452.9 | 232.1 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,562.5 | 800.0 | 1.95× faster |
| operator.left shift | 1,024 elements | 478.6 | 244.7 | 1.96× faster |
| bitwise xor | 1,024 elements | 453.1 | 231.6 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,042.0 | 1.96× faster |
| left shift | 1,024 elements | 465.4 | 237.3 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 225.0 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 847.3 | 431.3 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,791.5 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| size | 3 elements | 146.0 | 74.2 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 266.7 | 1.97× faster |
| size | 1,024 elements | 146.3 | 74.2 | 1.97× faster |
| expm1 | 1,024 elements | 3,246.9 | 1,644.4 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.0 | 6,000.0 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,417.0 | 1.99× faster |
| arccos | 1,024 elements | 4,175.4 | 2,099.5 | 1.99× faster |
| negative | 1,024 elements | 408.2 | 205.0 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,120.8 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 209.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| empty like | 3 elements | 178.3 | 89.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 208.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| fmin | 3 elements | 269.4 | 133.5 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.0 | 365.8 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 166.7 | 2.02× faster |
| arcsinh | 3 elements | 253.5 | 124.4 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 403.6 | 197.7 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer absolute | 1,024 elements, int64 | 405.9 | 198.7 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.8 | 2.04× faster |
| bincount | 3 elements | 241.7 | 118.3 | 2.04× faster |
| sin out | 512 elements | 1,770.8 | 866.6 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.6 | 227.8 | 2.04× faster |
| fmax | 3 elements | 269.2 | 131.7 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 266.7 | 2.05× faster |
| fabs | 3 elements | 233.5 | 114.0 | 2.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,500.0 | 2.05× faster |
| copy | 1,024 elements | 444.2 | 216.3 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.9 | 227.6 | 2.06× faster |
| operator.xor | 1,024 elements | 469.6 | 228.4 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,623.7 | 789.0 | 2.06× faster |
| integer less | 1,024 elements, int64 | 429.2 | 208.5 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.4 | 283.3 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 399.3 | 193.9 | 2.06× faster |
| signbit | 1,024 elements | 350.2 | 170.0 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 430.6 | 208.8 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| radians | 3 elements | 231.0 | 111.9 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.7 | 2,829.2 | 2.06× faster |
| absolute | 1,024 elements | 412.0 | 199.4 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,634.6 | 790.6 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,485.4 | 2,650.0 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.7 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 431.9 | 208.4 | 2.07× faster |
| abs | 1,024 elements | 407.8 | 196.5 | 2.08× faster |
| power | 1,024 elements | 7,684.8 | 3,702.2 | 2.08× faster |
| pow | 1,024 elements | 7,684.8 | 3,701.3 | 2.08× faster |
| arctan | 1,024 elements | 3,998.5 | 1,925.6 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.5 | 2.08× faster |
| reshape | 1,024 elements | 404.2 | 194.6 | 2.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 5,812.5 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,817.4 | 1,351.0 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 435.3 | 208.5 | 2.09× faster |
| integer positive | 1,024 elements, int64 | 406.1 | 194.4 | 2.09× faster |
| divmod | 1,024 elements | 5,246.2 | 2,510.2 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,375.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 436.2 | 208.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,208.0 | 2.09× faster |
| where(condition): 2d | 512 × 2 | 4,456.3 | 2,125.1 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 417.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| deg2rad | 3 elements | 231.0 | 110.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.5 | 2.10× faster |
| arctan2 | 1,024 elements | 6,852.9 | 3,256.0 | 2.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 395.5 | 2.11× faster |
| frombuffer | 1,024 elements | 160.4 | 76.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 441.4 | 208.9 | 2.11× faster |
| arcsin | 3 elements | 241.9 | 114.2 | 2.12× faster |
| Array method: astype | 3 elements | 212.7 | 100.4 | 2.12× faster |
| floor divide | 3 elements | 273.0 | 128.8 | 2.12× faster |
| arange | 1,024 elements | 424.2 | 200.1 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,191.7 | 1,975.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 334.0 | 2.12× faster |
| integer operator.positive | 1,024 elements, int64 | 409.4 | 192.8 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 602.1 | 283.3 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.1 | 166.6 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,850.0 | 7,925.0 | 2.13× faster |
| integer add | 3 elements, int64 | 254.6 | 119.7 | 2.13× faster |
| frombuffer | 3 elements | 160.4 | 75.4 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| bitwise invert | 1,024 elements | 405.1 | 190.2 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,229.5 | 2.13× faster |
| integer add | 1,024 elements, int64 | 448.3 | 210.4 | 2.13× faster |
| bitwise not | 1,024 elements | 407.1 | 190.8 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 281.2 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.1 | 107.7 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 120.8 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 120.8 | 2.14× faster |
| logical xor | 3 elements | 258.7 | 120.8 | 2.14× faster |
| invert | 1,024 elements | 408.8 | 190.8 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 447.0 | 208.6 | 2.14× faster |
| floor | 1,024 elements | 406.5 | 189.6 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 464.7 | 216.5 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 291.0 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 448.1 | 208.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 1,375.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.3 | 208.6 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| Output reuse: positive | 8 × 3, float64 | 260.5 | 120.8 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 792.0 | 2.16× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,584.0 | 6,292.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 125.0 | 2.16× faster |
| square | 3 elements | 234.0 | 108.1 | 2.16× faster |
| logical or | 3 elements | 262.1 | 121.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 375.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.2 | 208.6 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| divide | 3 elements | 255.9 | 117.9 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 479.5 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 453.8 | 208.6 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 841.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,058.3 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,542.0 | 5,291.0 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| integer maximum | 1,024 elements, int64 | 505.8 | 231.7 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,584.0 | 2.18× faster |
| integer minimum | 1,024 elements, int64 | 506.6 | 231.9 | 2.18× faster |
| ceil | 1,024 elements | 408.5 | 186.9 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 422.6 | 193.3 | 2.19× faster |
| Array method: max | 1,024 elements | 465.4 | 212.8 | 2.19× faster |
| true divide | 3 elements | 257.4 | 117.6 | 2.19× faster |
| sign | 1,024 elements | 979.8 | 447.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,333.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 1,292.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 4,458.5 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,583.0 | 2.20× faster |
| rint | 3 elements | 229.0 | 104.0 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 454.1 | 2.20× faster |
| log1p | 3 elements | 244.0 | 110.8 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.7 | 209.1 | 2.20× faster |
| arctan | 3 elements | 243.1 | 110.2 | 2.21× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.3 | 241.7 | 2.21× faster |
| integer operator.invert | 1,024 elements, int64 | 418.8 | 189.8 | 2.21× faster |
| Array method: min | 1,024 elements | 465.9 | 211.1 | 2.21× faster |
| integer multiply | 3 elements, int64 | 254.3 | 115.2 | 2.21× faster |
| log2 | 3 elements | 241.5 | 109.4 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 179.2 | 2.21× faster |
| concatenate | 3 elements | 384.4 | 174.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,854.5 | 4,458.0 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,624.5 | 5,250.0 | 2.21× faster |
| log1p | 1,024 elements | 4,597.7 | 2,075.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 201.0 | 90.6 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 253.7 | 114.2 | 2.22× faster |
| log | 3 elements | 239.8 | 107.9 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 375.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 459.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,270.5 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.3 | 126.5 | 2.23× faster |
| tan | 1,024 elements | 3,559.0 | 1,594.5 | 2.23× faster |
| random.rand | 1,024 elements | 3,767.5 | 1,687.1 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.7 | 410.4 | 2.23× faster |
| copysign | 3 elements | 260.4 | 116.3 | 2.24× faster |
| exp | 3 elements | 239.2 | 106.7 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| log10 | 3 elements | 241.0 | 107.3 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 937.5 | 417.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| sinh | 3 elements | 241.9 | 107.5 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.2 | 713.6 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,834.0 | 5,250.0 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.2 | 184.6 | 2.25× faster |
| expm1 | 3 elements | 241.5 | 107.1 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| shape | 1,024 elements | 134.8 | 59.6 | 2.26× faster |
| logical and | 1,024 elements | 1,055.1 | 466.3 | 2.26× faster |
| degrees | 3 elements | 230.0 | 101.6 | 2.26× faster |
| fmin.different | 3 elements | 245.8 | 108.5 | 2.27× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,520.5 | 5,083.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,834.0 | 5,209.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| rad2deg | 3 elements | 231.1 | 101.6 | 2.27× faster |
| Array method: all | 1,024 elements | 1,066.8 | 468.6 | 2.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.5 | 375.0 | 2.28× faster |
| operator.floordiv | 1,024 elements | 1,626.6 | 713.6 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 266.7 | 116.7 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.6 | 116.6 | 2.29× faster |
| integer power | 3 elements, int64 | 255.7 | 111.8 | 2.29× faster |
| shape | 3 elements | 135.4 | 59.2 | 2.29× faster |
| atleast 1d | 3 elements | 158.3 | 69.0 | 2.29× faster |
| operator.divmod | 3 elements | 610.8 | 266.2 | 2.29× faster |
| atleast 1d | 1,024 elements | 158.5 | 69.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.5 | 5,042.0 | 2.30× faster |
| Output reuse: var | 512 × 3, float64 | 13,004.1 | 5,641.7 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 258.3 | 2.31× faster |
| empty like | 1,024 elements | 209.6 | 90.8 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.0 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,235.5 | 966.1 | 2.31× faster |
| integer pow | 3 elements, int64 | 255.7 | 110.1 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,592.0 | 685.3 | 2.32× faster |
| vstack | 1,024 elements | 1,454.8 | 625.6 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,791.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,791.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,208.0 | 2.33× faster |
| isnan | 3 elements | 236.5 | 101.5 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,598.2 | 685.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| arctan2 | 3 elements | 269.2 | 115.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,979.0 | 5,125.0 | 2.34× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| integer divmod | 1,024 elements, int64 | 2,224.1 | 946.8 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,917.0 | 5,062.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| copy | 3 elements | 277.9 | 117.7 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,493.7 | 5,704.2 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,083.3 | 5,529.1 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,112.6 | 5,533.3 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,562.5 | 4,875.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.5 | 2.37× faster |
| signbit | 3 elements | 229.4 | 96.7 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,584.0 | 4,875.0 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,079.2 | 5,500.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 271.5 | 114.1 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 875.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| isfinite | 3 elements | 236.7 | 99.0 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,615.4 | 675.6 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,703.1 | 9,071.0 | 2.39× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| integer divmod | 3 elements, int64 | 598.9 | 249.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,458.0 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,264.6 | 525.0 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.8 | 433.3 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,231.2 | 920.8 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| isinf | 3 elements | 236.9 | 97.7 | 2.42× faster |
| integer negative | 3 elements, int64 | 228.2 | 94.1 | 2.43× faster |
| arccos | 3 elements | 236.7 | 97.6 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,834.0 | 4,875.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,709.0 | 1,937.5 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 334.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| cos | 3 elements | 234.6 | 96.4 | 2.43× faster |
| right shift | 3 elements | 256.8 | 105.5 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,400.0 | 575.0 | 2.43× faster |
| normalize | 1,024 elements | 1,473.7 | 604.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,145.5 | 3,750.0 | 2.44× faster |
| left shift | 3 elements | 257.6 | 105.6 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| reshape | 3 elements | 419.8 | 171.9 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,167.0 | 3,750.0 | 2.44× faster |
| copysign | 1,024 elements | 702.3 | 287.1 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.5 | 4,834.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,629.1 | 5,566.6 | 2.45× faster |
| tan | 3 elements | 237.6 | 96.9 | 2.45× faster |
| unravel index | 3 elements | 460.2 | 187.5 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,572.9 | 5,529.2 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,916.0 | 2.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,558.4 | 5,504.2 | 2.46× faster |
| integer positive | 3 elements, int64 | 230.9 | 93.7 | 2.46× faster |
| positive | 3 elements | 235.0 | 95.3 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 266.1 | 107.9 | 2.47× faster |
| transpose | 16 × 64 | 238.5 | 96.7 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 267.6 | 108.4 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,542.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 267.6 | 108.2 | 2.47× faster |
| sin | 3 elements | 235.9 | 95.3 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 4,645.5 | 2.48× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 5,333.0 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| transpose | 1 × 3 | 238.7 | 96.0 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 4,625.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,812.5 | 3,541.5 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 834.0 | 334.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 2,375.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| integer operator.multiply | 3 elements, int64 | 274.2 | 109.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 166.5 | 2.50× faster |
| column stack | 1,024 elements | 1,840.2 | 733.3 | 2.51× faster |
| bitwise not | 3 elements | 234.3 | 93.3 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,556.3 | 3,800.0 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 255.8 | 101.6 | 2.52× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| invert | 3 elements | 235.1 | 93.3 | 2.52× faster |
| integer remainder | 3 elements, int64 | 255.8 | 101.5 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 958.0 | 2.52× faster |
| bitwise invert | 3 elements | 234.4 | 92.9 | 2.52× faster |
| integer mod | 3 elements, int64 | 255.6 | 101.3 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 589.6 | 233.3 | 2.53× faster |
| unique: return counts | 512 elements | 7,552.1 | 2,983.3 | 2.53× faster |
| logical and | 3 elements | 260.7 | 102.7 | 2.54× faster |
| atleast 2d | 1,024 elements | 303.1 | 119.4 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.0 | 108.3 | 2.54× faster |
| hypot | 3 elements | 260.5 | 102.5 | 2.54× faster |
| nonzero | 3 elements | 335.4 | 131.9 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 239.3 | 94.0 | 2.55× faster |
| squared distance | 1,024 elements | 977.4 | 383.8 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,229.5 | 875.0 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 267.5 | 104.8 | 2.55× faster |
| count nonzero | 3 elements | 167.5 | 65.6 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 875.0 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| integer maximum | 3 elements, int64 | 254.1 | 99.2 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 812.5 | 2.56× faster |
| Output reuse: fabs | 8 × 3, float64 | 272.9 | 106.3 | 2.57× faster |
| sign | 3 elements | 236.8 | 92.2 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.5 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| atleast 2d | 3 elements | 307.3 | 119.2 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| integer minimum | 3 elements, int64 | 255.1 | 98.8 | 2.58× faster |
| Output reuse: invert | 8 × 3, int64 | 258.3 | 100.0 | 2.58× faster |
| bitwise xor | 3 elements | 258.1 | 99.9 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 570.8 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 241.5 | 93.4 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 652.1 | 252.1 | 2.59× faster |
| integer abs | 3 elements, int64 | 228.5 | 88.2 | 2.59× faster |
| bitwise and | 3 elements | 258.0 | 99.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| bitwise or | 3 elements | 257.9 | 99.4 | 2.59× faster |
| logical not | 3 elements | 240.3 | 92.6 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.5 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 833.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 230.0 | 88.2 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,770.5 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 270.5 | 2.62× faster |
| result type | 1,024 elements | 134.2 | 51.2 | 2.62× faster |
| result type | 3 elements | 134.3 | 51.2 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 5,125.0 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 241.6 | 91.9 | 2.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 658.3 | 250.0 | 2.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.3 | 250.0 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 916.0 | 2.64× faster |
| linalg.norm | 1,024 elements | 818.6 | 310.2 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,562.5 | 4,000.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 875.0 | 2.64× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 154.1 | 2.65× faster |
| operator.right shift | 3 elements | 270.3 | 101.8 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,252.1 | 1,975.0 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 916.0 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 154.2 | 2.66× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 245.8 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 3,834.0 | 2.66× faster |
| isscalar | 3 elements | 468.8 | 176.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,883.5 | 706.7 | 2.67× faster |
| integer not equal | 3 elements, int64 | 255.6 | 95.9 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| count nonzero | 1,024 elements | 514.4 | 192.9 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 1,000.0 | 2.67× faster |
| isscalar | 1,024 elements | 469.0 | 175.8 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer less | 3 elements, int64 | 255.9 | 95.8 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,583.0 | 3,959.0 | 2.67× faster |
| integer less equal | 3 elements, int64 | 256.7 | 95.8 | 2.68× faster |
| integer power | 1,024 elements, int64 | 1,814.9 | 677.2 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 256.8 | 95.8 | 2.68× faster |
| searchsorted | 1,024 elements | 8,140.2 | 3,033.3 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 791.0 | 2.69× faster |
| arcsin | 1,024 elements | 4,544.2 | 1,691.0 | 2.69× faster |
| integer equal | 3 elements, int64 | 256.9 | 95.5 | 2.69× faster |
| integer greater | 3 elements, int64 | 256.3 | 95.2 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,209.0 | 3,792.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 137.5 | 2.70× faster |
| operator.left shift | 3 elements | 271.9 | 100.7 | 2.70× faster |
| 2D vector unary plus | pre-existing rows | 245.1 | 90.7 | 2.70× faster |
| 3D vector unary plus | pre-existing rows | 246.0 | 91.0 | 2.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.9 | 91.7 | 2.70× faster |
| Arguments: reshape copy | 8 × 3, float64 | 710.4 | 262.5 | 2.71× faster |
| maximum | 3 elements | 262.9 | 97.1 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,815.1 | 669.5 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,836.2 | 676.8 | 2.71× faster |
| diag | 32 elements | 889.2 | 327.5 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,166.5 | 3,375.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.5 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,836.2 | 675.5 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,483.4 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| minimum | 3 elements | 263.0 | 96.6 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 150.0 | 2.72× faster |
| Array method: sum | 1,024 elements | 571.7 | 209.7 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 854.5 | 312.5 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 792.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 4,333.5 | 2.74× faster |
| column stack | 3 elements | 1,046.7 | 381.9 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 354.1 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,145.5 | 3,333.5 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 167.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,829.7 | 665.2 | 2.75× faster |
| greater equal | 3 elements | 263.6 | 95.8 | 2.75× faster |
| flip | 3 elements | 272.5 | 99.0 | 2.75× faster |
| Output reuse: copysign | 8 × 3, float64 | 402.1 | 145.8 | 2.76× faster |
| flip | 1,024 elements | 272.5 | 98.8 | 2.76× faster |
| sqrt | 3 elements | 228.4 | 82.7 | 2.76× faster |
| operator.floordiv | 3 elements | 272.2 | 98.5 | 2.76× faster |
| less equal | 3 elements | 264.8 | 95.8 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 267.4 | 96.7 | 2.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.8 | 668.9 | 2.77× faster |
| not equal | 3 elements | 264.4 | 95.6 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.0 | 1,250.0 | 2.77× faster |
| less | 3 elements | 265.1 | 95.8 | 2.77× faster |
| greater | 3 elements | 263.9 | 95.2 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| arange | 3 elements | 256.9 | 92.6 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,917.0 | 4,292.0 | 2.78× faster |
| equal | 3 elements | 265.3 | 95.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,895.5 | 1,041.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,729.5 | 4,937.5 | 2.78× faster |
| negative | 3 elements | 236.1 | 84.9 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,727.1 | 620.8 | 2.78× faster |
| bool | scalar 1,024 | 163.7 | 58.8 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 4,937.5 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,833.0 | 3,167.0 | 2.79× faster |
| diagonal | 1 × 3 | 399.8 | 143.3 | 2.79× faster |
| vstack | 3 elements | 1,138.5 | 407.1 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 833.0 | 2.80× faster |
| ix  | 1,024 elements | 1,300.2 | 463.9 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,395.5 | 4,770.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,750.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| pow | 3 elements | 279.0 | 99.0 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.1 | 612.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 235.0 | 83.2 | 2.82× faster |
| diagonal | 32 × 32 | 404.8 | 143.3 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 236.2 | 83.6 | 2.83× faster |
| bool | scalar 3 | 164.2 | 58.1 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 271.9 | 96.1 | 2.83× faster |
| power | 3 elements | 279.0 | 98.6 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,108.3 | 2,864.6 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,791.0 | 3,104.5 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 750.0 | 2.83× faster |
| abs | 3 elements | 236.3 | 83.4 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 271.6 | 95.8 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 273.3 | 96.3 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 271.9 | 95.8 | 2.84× faster |
| absolute | 3 elements | 236.5 | 83.3 | 2.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 900.0 | 316.6 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 273.3 | 96.1 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 270.5 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.5 | 95.6 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 833.0 | 291.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| Array method: astype | 1,024 elements | 647.4 | 226.4 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,097.9 | 733.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.9 | 2.87× faster |
| operator.xor | 3 elements | 274.6 | 95.7 | 2.87× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,016.6 | 354.2 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 812.5 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 274.7 | 95.5 | 2.88× faster |
| floor divide | 1,024 elements | 5,162.5 | 1,794.5 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| Arguments: bincount weights | 512 elements | 1,643.8 | 570.8 | 2.88× faster |
| around.decimals | 3 elements | 1,451.2 | 503.1 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.4 | 95.4 | 2.89× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.1 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,208.5 | 2.90× faster |
| round.decimals | 3 elements | 1,458.8 | 503.5 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 833.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 812.5 | 2.92× faster |
| Output reuse: multiply | 8 × 3, float64 | 402.0 | 137.5 | 2.92× faster |
| squeeze | 1 × 3 | 193.1 | 66.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 240.0 | 81.9 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 854.5 | 291.0 | 2.94× faster |
| stack | 1,024 elements | 1,588.9 | 541.0 | 2.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,433.3 | 487.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,472.9 | 1,179.2 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 320.8 | 2.95× faster |
| take | 1,024 elements | 2,899.8 | 983.1 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| ix  | 3 elements | 1,301.1 | 439.8 | 2.96× faster |
| random.uniform | 1,024 elements | 5,115.4 | 1,726.7 | 2.96× faster |
| fliplr | 1,024 elements | 228.7 | 77.1 | 2.97× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,645.5 | 3,250.0 | 2.97× faster |
| ceil | 3 elements | 233.5 | 78.6 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,833.4 | 616.6 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 770.5 | 2.97× faster |
| in-place power | 3 elements | 250.0 | 84.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,417.0 | 4,500.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,333.5 | 2.99× faster |
| fliplr | 3 elements | 229.8 | 76.9 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,458.0 | 4,500.0 | 2.99× faster |
| matmul | 1,024 elements | 664.3 | 222.1 | 2.99× faster |
| floor | 3 elements | 234.6 | 78.4 | 2.99× faster |
| Array method: max | 3 elements | 372.7 | 124.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| dot | 1,024 elements | 507.4 | 169.4 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,375.0 | 458.0 | 3.00× faster |
| diag | 3 elements | 639.8 | 213.1 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| array | 1,024 elements | 20,036.7 | 6,665.3 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 166.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,803.8 | 1,593.1 | 3.02× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 135.4 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,495.9 | 495.8 | 3.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 956.3 | 316.7 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 416.6 | 3.02× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 1,834.0 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 958.0 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 792.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,291.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 4,542.0 | 3.03× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 791.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,333.0 | 3.03× faster |
| linalg.det | 32 × 32 | 4,826.5 | 1,593.2 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.4 | 1,554.2 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 245.9 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,708.0 | 4,500.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| diff | 1,024 elements | 1,325.4 | 434.6 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,104.5 | 4,292.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,500.0 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,066.7 | 3,947.9 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 133.4 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 666.0 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 264.6 | 3.07× faster |
| Array method: min | 3 elements | 373.4 | 121.6 | 3.07× faster |
| add | 3 elements | 261.6 | 85.1 | 3.07× faster |
| Array method: prod | 3 elements | 442.5 | 143.8 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,354.5 | 4,333.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 959.0 | 3.09× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 252.1 | 81.7 | 3.09× faster |
| array equiv | 3 elements | 914.4 | 296.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| broadcast arrays | 1,024 elements | 744.6 | 240.6 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.4 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,417.0 | 4,333.0 | 3.10× faster |
| sort | 3 elements, non-monotonic | 514.2 | 166.0 | 3.10× faster |
| in-place bitwise and | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| broadcast arrays | 3 elements | 745.6 | 240.2 | 3.10× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,770.5 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 700.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.5 | 1,458.0 | 3.11× faster |
| flatnonzero | 3 elements | 587.5 | 188.5 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 500.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 531.3 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,668.7 | 533.3 | 3.13× faster |
| 3D vector negation | pre-existing rows | 246.2 | 78.4 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 318.7 | 101.3 | 3.15× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 983.3 | 312.5 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.0 | 541.0 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 708.4 | 3.16× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 352.1 | 3.16× faster |
| hypot | 1,024 elements | 2,277.3 | 720.2 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| distance | 1,024 elements | 1,307.4 | 413.1 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,258.3 | 1,970.8 | 3.18× faster |
| positive | 1,024 elements | 633.0 | 199.2 | 3.18× faster |
| 2D vector negation | pre-existing rows | 246.3 | 77.5 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 917.0 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| inner | 1,024 elements | 605.8 | 190.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,581.3 | 2,375.0 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.5 | 834.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 312.5 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 229.1 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 679.2 | 3.20× faster |
| not equal | 1,024 elements | 669.3 | 208.8 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| less | 1,024 elements | 669.4 | 208.7 | 3.21× faster |
| greater equal | 1,024 elements | 669.8 | 208.8 | 3.21× faster |
| less equal | 1,024 elements | 670.3 | 208.8 | 3.21× faster |
| eye | 32 × 32 | 965.2 | 300.6 | 3.21× faster |
| equal | 1,024 elements | 670.5 | 208.8 | 3.21× faster |
| greater | 1,024 elements | 669.9 | 208.5 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 479.5 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 958.0 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| random.rand | 3 elements | 354.4 | 110.0 | 3.22× faster |
| logical xor | 1,024 elements | 970.9 | 301.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 917.0 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 983.3 | 304.2 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,167.0 | 2,834.0 | 3.23× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 167.0 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 1,016.7 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.0 | 166.5 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,896.0 | 583.0 | 3.25× faster |
| frombuffer.offset | 3 elements | 328.1 | 100.8 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.5 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,214.6 | 372.9 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.5 | 166.0 | 3.26× faster |
| moveaxis | 1 × 3 | 1,536.5 | 470.6 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 854.5 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| subtract | 3 elements | 259.4 | 79.3 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,521.0 | 4,125.0 | 3.28× faster |
| moveaxis | 16 × 64 | 1,547.5 | 471.9 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,916.0 | 2,708.0 | 3.29× faster |
| squared length | 1,024 elements | 526.9 | 160.0 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,175.0 | 1,566.7 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,120.0 | 4,261.3 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 979.5 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,416.5 | 4,041.5 | 3.32× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,697.9 | 812.5 | 3.32× faster |
| multiply | 3 elements | 263.2 | 79.2 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.1 | 377.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,687.5 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 500.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,270.5 | 979.5 | 3.34× faster |
| hstack | 1,024 elements | 1,153.5 | 344.8 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 958.0 | 3.35× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.1 | 225.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,494.9 | 1,340.5 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 459.0 | 3.36× faster |
| rollaxis | 1 × 3 | 387.1 | 115.0 | 3.37× faster |
| rollaxis | 16 × 64 | 388.3 | 115.2 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,395.8 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,083.5 | 3,875.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.2 | 333.4 | 3.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 209.0 | 3.39× faster |
| array equiv | 1,024 elements | 1,386.5 | 409.2 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.5 | 541.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 345.9 | 3.41× faster |
| eye | 2 × 2 | 662.9 | 194.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,792.0 | 3.42× faster |
| all | 1,024 elements | 1,484.4 | 434.1 | 3.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 654.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,271.0 | 3,875.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 279.1 | 3.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,729.0 | 2,833.0 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,545.9 | 3.44× faster |
| diff | 3 elements | 1,121.7 | 326.3 | 3.44× faster |
| int64 | scalar 1,024 | 189.8 | 55.2 | 3.44× faster |
| trace | 32 × 32 | 694.4 | 201.9 | 3.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,834.0 | 3.44× faster |
| array equal | 3 elements | 777.7 | 226.0 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,744.4 | 506.9 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 520.5 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 750.0 | 3.44× faster |
| intp | scalar 1,024 | 189.8 | 55.0 | 3.45× faster |
| operator.matmul | 1,024 elements | 666.9 | 192.9 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,770.5 | 1,666.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,062.5 | 1,750.0 | 3.46× faster |
| logical or | 1,024 elements | 1,055.0 | 304.5 | 3.46× faster |
| vecdot | 1,024 elements | 625.8 | 180.2 | 3.47× faster |
| intp | scalar 3 | 189.8 | 54.6 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,084.0 | 1,750.0 | 3.48× faster |
| full | 1,024 elements | 639.8 | 184.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,645.5 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 208.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,083.0 | 3.50× faster |
| 3D vector addition | pre-existing rows | 279.8 | 79.9 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 541.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 208.0 | 3.51× faster |
| divmod | 3 elements | 605.9 | 172.6 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,792.0 | 3.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 937.5 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,958.0 | 2,834.0 | 3.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.5 | 1,292.0 | 3.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 997.9 | 283.3 | 3.52× faster |
| Output reuse: stack | 8 × 3, float64 | 1,541.7 | 437.5 | 3.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,250.0 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 428.7 | 121.1 | 3.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 833.5 | 3.55× faster |
| 2D vector addition | pre-existing rows | 278.7 | 78.4 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 750.0 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 187.5 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 854.5 | 3.56× faster |
| meshgrid | two 32-element vectors | 6,367.3 | 1,787.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 584.0 | 3.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 125.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.0 | 834.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 583.0 | 3.57× faster |
| Array method: any | 3 elements | 739.8 | 206.9 | 3.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.0 | 833.0 | 3.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.1 | 266.6 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,937.5 | 541.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.5 | 1,208.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.1 | 175.0 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,146.0 | 875.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 604.5 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.0 | 1,583.0 | 3.62× faster |
| 3D vector subtraction | pre-existing rows | 274.7 | 75.9 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 437.5 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 833.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,792.0 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,733.3 | 1,304.2 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 2,375.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 958.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 791.5 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.1 | 173.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,166.7 | 1,970.8 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,154.2 | 1,966.7 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,908.3 | 6,570.9 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,584.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.4 | 420.9 | 3.64× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.9 | 76.0 | 3.64× faster |
| int64 | scalar 3 | 200.4 | 55.0 | 3.64× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 112.5 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 959.0 | 3.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 833.5 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,025.0 | 6,581.3 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 833.0 | 3.65× faster |
| trace | 1 × 3 | 686.9 | 187.9 | 3.66× faster |
| where | 1,024 elements | 1,050.7 | 287.3 | 3.66× faster |
| 2D vector subtraction | pre-existing rows | 272.7 | 74.5 | 3.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.4 | 241.7 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,000.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.5 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,584.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.5 | 2,834.0 | 3.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,833.0 | 1,042.0 | 3.68× faster |
| array equal | 1,024 elements | 1,250.2 | 339.8 | 3.68× faster |
| take | 3 elements | 594.0 | 161.3 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,633.3 | 1,800.0 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 270.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.5 | 74.5 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 220.8 | 3.70× faster |
| full like | 1,024 elements | 748.5 | 202.3 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,396.0 | 1,458.0 | 3.70× faster |
| Output reuse: less | 8 × 3, float64 | 416.6 | 112.5 | 3.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,666.5 | 2,875.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,687.5 | 2,875.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,468.8 | 6,570.9 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,520.5 | 1,750.0 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,437.5 | 1,458.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.0 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,850.0 | 495.8 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,500.0 | 6,564.6 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 958.0 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 216.7 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 833.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,437.5 | 916.0 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,042.0 | 542.0 | 3.77× faster |
| identity | 32 × 32 | 1,206.9 | 320.2 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,459.0 | 916.5 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.5 | 916.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,542.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,542.0 | 3.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,687.5 | 445.8 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,043.8 | 6,614.6 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.0 | 1,709.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.0 | 1,459.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 791.0 | 208.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,709.0 | 3.80× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 416.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 917.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,667.0 | 1,479.5 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,272.9 | 6,568.8 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,417.0 | 3.85× faster |
| ones | 1,024 elements | 718.1 | 186.4 | 3.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 584.0 | 3.85× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 167.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,420.9 | 6,568.8 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.6 | 129.9 | 3.88× faster |
| isneginf | 1,024 elements | 1,131.5 | 291.5 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,504.2 | 1,414.6 | 3.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,118.7 | 287.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 792.0 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.9 | 987.5 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,520.8 | 1,416.7 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,622.9 | 6,572.9 | 3.90× faster |
| round | 1,024 elements | 771.6 | 197.8 | 3.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 458.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.7 | 133.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,583.0 | 3.92× faster |
| expand dims | 3 elements | 910.0 | 231.9 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.7 | 132.3 | 3.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| expand dims | 1,024 elements | 912.5 | 231.9 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,591.7 | 404.2 | 3.94× faster |
| around | 1,024 elements | 796.2 | 202.1 | 3.94× faster |
| stack | 3 elements | 1,266.7 | 320.9 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,583.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| in-place mod | 1,024 elements | 1,979.5 | 500.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| integer divide | 3 elements, int64 | 530.0 | 133.6 | 3.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 708.0 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.4 | 1,537.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.4 | 132.5 | 3.98× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,145.5 | 1,542.0 | 3.99× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.5 | 1,437.5 | 3.99× faster |
| broadcast shapes | 1,024 elements | 745.2 | 186.7 | 3.99× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,728.7 | 4,942.5 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,167.0 | 1,542.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| ravel multi index | 3 elements | 606.9 | 151.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.1 | 113.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.0 | 166.0 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.2 | 135.5 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.7 | 131.6 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.0 | 135.8 | 4.02× faster |
| integer true divide | 3 elements, int64 | 540.3 | 133.6 | 4.04× faster |
| broadcast shapes | 3 elements | 755.6 | 186.7 | 4.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 833.0 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 750.0 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,333.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.3 | 128.8 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.9 | 125.6 | 4.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.2 | 129.2 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.0 | 127.6 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.6 | 134.5 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 458.0 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 2,000.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| Array protocol: iter | 1,024 int64 elements | 20,112.3 | 4,865.0 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,673.0 | 404.2 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,660.4 | 400.0 | 4.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 833.0 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 779.2 | 187.5 | 4.16× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.2 | 132.3 | 4.16× faster |
| fromiter | 1,024 elements | 11,803.3 | 2,835.4 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| argmax | 1,024 elements | 1,294.4 | 309.6 | 4.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 854.5 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,417.0 | 1,291.5 | 4.19× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.3 | 130.2 | 4.20× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.8 | 127.7 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,122.9 | 504.2 | 4.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 875.0 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 546.0 | 129.5 | 4.22× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 968.7 | 229.2 | 4.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,393.8 | 329.2 | 4.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 708.0 | 167.0 | 4.24× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 477.1 | 112.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| integer operator.true divide | 3 elements, int64 | 535.8 | 126.1 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.9 | 4.25× faster |
| identity | 2 × 2 | 886.7 | 208.5 | 4.25× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.1 | 112.5 | 4.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 875.0 | 4.26× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,295.9 | 770.9 | 4.28× faster |
| Array method: sum | 3 elements | 378.8 | 88.6 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.6 | 483.3 | 4.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 750.0 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 270.8 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 823.0 | 191.6 | 4.30× faster |
| cumsum | 1,024 elements | 4,493.5 | 1,045.6 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 806.2 | 187.5 | 4.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 542.0 | 4.31× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 150.0 | 4.31× faster |
| interp.unordered | 3 elements | 503.5 | 116.7 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,168.7 | 270.8 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,304.2 | 762.5 | 4.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,354.5 | 542.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| bincount | 1,024 elements | 1,555.8 | 355.4 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| array split | 1,024 elements | 3,517.3 | 803.3 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 209.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.5 | 4.39× faster |
| Array method: mean | 1,024 elements | 1,409.4 | 321.3 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.5 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 625.0 | 4.40× faster |
| ptp | 1,024 elements | 1,514.2 | 344.0 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,191.7 | 952.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 208.0 | 4.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 917.0 | 4.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 917.0 | 4.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 466.6 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| meshgrid | two 3-element vectors | 5,827.9 | 1,316.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| split | 1,024 elements | 3,854.2 | 859.2 | 4.49× faster |
| interp | 3 elements | 509.2 | 113.5 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,542.0 | 562.5 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,958.4 | 1,095.8 | 4.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 708.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 917.0 | 4.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,106.2 | 462.5 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D vector addition | existing row, tuple as right operand | 454.3 | 99.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 583.5 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 750.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 541.5 | 4.62× faster |
| array split | 3 elements | 3,050.2 | 660.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,145.5 | 2,187.5 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| indices | 32 × 32 | 2,066.5 | 443.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 312.5 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.9 | 96.4 | 4.68× faster |
| broadcast to | 1,024 elements | 1,392.7 | 297.1 | 4.69× faster |
| broadcast to | 3 elements | 1,396.0 | 297.7 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.4 | 545.8 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,839.6 | 1,454.2 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| prod | 1,024 elements | 2,169.2 | 460.4 | 4.71× faster |
| split | 3 elements | 3,354.8 | 711.7 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 475.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 458.0 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.6 | 94.8 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.6 | 95.2 | 4.73× faster |
| full | 3 elements | 473.8 | 100.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.2 | 94.7 | 4.74× faster |
| ones like | 1,024 elements | 869.4 | 183.1 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 166.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.5 | 92.4 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,764.6 | 6,850.0 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 443.8 | 4.79× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,556.3 | 325.0 | 4.79× faster |
| matmul | 3 elements | 515.0 | 107.4 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 417.0 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,396.0 | 291.0 | 4.80× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.1 | 99.2 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 625.0 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.3 | 91.1 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 455.1 | 94.8 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 667.0 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,358.3 | 281.2 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 477.2 | 98.7 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.3 | 98.1 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,883.4 | 1,008.3 | 4.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 937.5 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| where | 3 elements | 519.5 | 107.1 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 584.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 292.0 | 4.85× faster |
| full like | 3 elements | 578.5 | 119.2 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 625.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,229.5 | 458.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.1 | 94.6 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,645.8 | 541.3 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 166.7 | 4.90× faster |
| nonzero | 1,024 elements | 2,392.3 | 486.9 | 4.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 708.0 | 4.91× faster |
| 3D vector addition | existing row, tuple as left operand | 478.9 | 97.3 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.5 | 94.4 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.9 | 96.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,896.0 | 584.0 | 4.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,895.5 | 583.0 | 4.97× faster |
| sum | 1,024 elements | 1,047.1 | 210.8 | 4.97× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.9 | 95.7 | 4.97× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.3 | 579.2 | 4.98× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,887.5 | 579.2 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.5 | 916.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,459.0 | 1,087.5 | 5.02× faster |
| repeat | 3 elements | 566.3 | 112.5 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,245.9 | 445.9 | 5.04× faster |
| zeros like | 1,024 elements | 830.3 | 164.6 | 5.04× faster |
| mod | 1,024 elements | 5,231.9 | 1,036.9 | 5.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.0 | 916.5 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,831.2 | 560.4 | 5.05× faster |
| vecdot | 3 elements | 471.5 | 93.3 | 5.05× faster |
| remainder | 1,024 elements | 5,244.1 | 1,037.4 | 5.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,720.8 | 5,870.9 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 584.0 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.9 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.3 | 154.2 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 458.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,333.5 | 458.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 584.0 | 5.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,800.0 | 352.1 | 5.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 708.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| Output reuse: stack | 512 × 3, float64 | 6,166.7 | 1,197.9 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,083.0 | 792.0 | 5.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.4 | 320.9 | 5.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,896.0 | 750.0 | 5.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.8 | 858.3 | 5.21× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,208.0 | 1,958.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 875.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,320.8 | 5,802.1 | 5.23× faster |
| amin | 1,024 elements | 916.7 | 175.3 | 5.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.5 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| amax | 1,024 elements | 919.4 | 175.0 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 499.2 | 94.9 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.5 | 875.0 | 5.26× faster |
| clip | 1,024 elements | 1,883.7 | 357.8 | 5.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,875.0 | 1,875.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.6 | 57.2 | 5.31× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 133.3 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.3 | 5.35× faster |
| Array method: all | 3 elements | 647.5 | 121.0 | 5.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.8 | 283.3 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 139.6 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,416.5 | 1,000.0 | 5.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,812.5 | 5.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.5 | 584.0 | 5.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,379.2 | 435.5 | 5.46× faster |
| Array method: any | 1,024 elements | 1,136.7 | 207.3 | 5.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 584.0 | 5.49× faster |
| zeros like: dtype=float | 8 elements | 710.4 | 129.2 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 625.0 | 5.50× faster |
| interp.unordered | 1,024 elements | 52,058.7 | 9,390.4 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,620.4 | 650.0 | 5.57× faster |
| random.randint | 1,024 elements | 8,559.2 | 1,535.2 | 5.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 541.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 708.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 417.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,529.2 | 272.9 | 5.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,541.7 | 275.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 542.0 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 541.5 | 5.62× faster |
| degrees | 1,024 elements | 1,271.9 | 225.2 | 5.65× faster |
| deg2rad | 1,024 elements | 1,271.2 | 224.9 | 5.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,037.5 | 533.3 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,847.9 | 500.0 | 5.70× faster |
| radians | 1,024 elements | 1,272.5 | 223.4 | 5.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,854.5 | 5.71× faster |
| rad2deg | 1,024 elements | 1,273.3 | 222.8 | 5.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,431.3 | 770.9 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 250.0 | 5.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 542.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 1,150.0 | 5.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 583.0 | 5.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 304.2 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 200.0 | 5.83× faster |
| argmin | 3 elements | 610.2 | 104.6 | 5.83× faster |
| Array method: mean | 3 elements | 1,193.7 | 203.5 | 5.87× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,162.5 | 1,216.7 | 5.89× faster |
| fabs | 1,024 elements | 1,269.4 | 215.6 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| tile | 1,024 elements | 1,900.0 | 322.1 | 5.90× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,531.3 | 429.1 | 5.90× faster |
| argmax | 3 elements | 610.6 | 103.5 | 5.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 500.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 583.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 667.0 | 5.93× faster |
| argwhere | 1,024 elements | 3,782.4 | 636.0 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,181.2 | 366.6 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,158.3 | 362.5 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,379.2 | 395.8 | 6.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.2 | 200.0 | 6.02× faster |
| unique: return index | 512 elements | 13,749.9 | 2,283.3 | 6.02× faster |
| searchsorted | 3 elements | 574.4 | 95.2 | 6.03× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,850.0 | 1,300.0 | 6.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.5 | 792.0 | 6.05× faster |
| allclose | 1,024 elements | 10,596.5 | 1,750.2 | 6.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 937.5 | 154.2 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| inner | 3 elements | 467.1 | 76.5 | 6.11× faster |
| around | 3 elements | 606.0 | 99.2 | 6.11× faster |
| operator.matmul | 3 elements | 517.5 | 84.6 | 6.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.8 | 537.5 | 6.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 417.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 416.5 | 6.20× faster |
| hstack | 3 elements | 831.9 | 133.9 | 6.21× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 283.4 | 6.22× faster |
| argsort | 3 elements, non-monotonic | 714.0 | 114.2 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,102.1 | 175.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,645.5 | 417.0 | 6.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,220.8 | 191.6 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 179.2 | 6.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,658.4 | 258.4 | 6.42× faster |
| unique: return index | 8 elements | 2,604.1 | 404.1 | 6.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 791.0 | 6.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 791.0 | 6.48× faster |
| linspace: dtype=int64 | 512 samples | 3,768.8 | 581.3 | 6.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,337.5 | 6.49× faster |
| diagflat | 32 elements | 2,510.2 | 385.0 | 6.52× faster |
| mean | 1,024 elements | 1,580.0 | 242.3 | 6.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 459.0 | 6.54× faster |
| Output reuse: take | 8 × 3, float64 | 1,037.5 | 158.3 | 6.55× faster |
| ones | 3 elements | 539.1 | 82.1 | 6.57× faster |
| 3D vector dot product | pre-existing rows | 364.6 | 55.4 | 6.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,614.5 | 850.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| dot | 3 elements | 366.9 | 55.4 | 6.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 708.0 | 6.65× faster |
| 2D vector dot product | pre-existing rows | 363.9 | 54.7 | 6.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.7 | 783.3 | 6.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 458.0 | 6.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,154.2 | 170.9 | 6.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,959.0 | 437.5 | 6.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,216.6 | 179.2 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.5 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.5 | 6.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 459.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.6 | 137.5 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,500.0 | 656.2 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| round | 3 elements | 590.7 | 85.5 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 500.0 | 6.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,154.2 | 166.7 | 6.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 133.4 | 6.93× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 254.1 | 6.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,597.9 | 1,808.3 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| Arguments: unique options | 512 elements | 20,352.1 | 2,914.5 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 291.5 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,521.0 | 500.0 | 7.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 939.5 | 133.3 | 7.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,084.0 | 437.5 | 7.05× faster |
| isclose | 1,024 elements | 9,648.3 | 1,364.4 | 7.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,331.3 | 1,741.7 | 7.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,302.1 | 1,737.5 | 7.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| 3D vector squared length | pre-existing rows | 382.1 | 53.9 | 7.09× faster |
| ones like | 3 elements | 697.1 | 98.1 | 7.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,460.5 | 345.8 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| squared length | 3 elements | 384.1 | 53.8 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,420.9 | 479.1 | 7.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,431.3 | 339.6 | 7.16× faster |
| argmin | 1,024 elements | 1,295.2 | 180.8 | 7.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 459.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 381.9 | 53.1 | 7.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 708.0 | 7.21× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.7 | 300.0 | 7.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,792.0 | 1,625.0 | 7.26× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,816.6 | 387.5 | 7.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.0 | 375.0 | 7.28× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 408.3 | 7.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,037.5 | 6,770.9 | 7.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,646.0 | 625.0 | 7.43× faster |
| linspace: dtype=float64 | 8 samples | 2,600.0 | 347.9 | 7.47× faster |
| isposinf | 1,024 elements | 1,443.3 | 192.5 | 7.50× faster |
| outer | 3 elements | 1,072.1 | 142.9 | 7.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 708.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 437.5 | 7.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.4 | 200.0 | 7.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.9 | 125.0 | 7.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,514.6 | 200.0 | 7.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,059.0 | 534.6 | 7.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 229.5 | 7.63× faster |
| cumsum | 3 elements | 844.8 | 110.6 | 7.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,520.5 | 459.0 | 7.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 458.0 | 7.69× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.8 | 145.8 | 7.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,106.3 | 2,712.5 | 7.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 416.0 | 7.81× faster |
| ptp | 3 elements | 1,319.8 | 168.1 | 7.85× faster |
| Array protocol: contains | 1,024 int64 elements | 1,173.1 | 149.0 | 7.87× faster |
| Arguments: interp period | 8 elements | 5,472.9 | 691.7 | 7.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 395.5 | 8.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| Output reuse: isneginf | 8 × 3, float64 | 820.8 | 102.1 | 8.04× faster |
| squared distance | 3 elements | 626.8 | 77.7 | 8.07× faster |
| random.uniform | 3 elements | 1,072.3 | 132.9 | 8.07× faster |
| isneginf | 3 elements | 775.4 | 96.0 | 8.08× faster |
| zeros like | 3 elements | 637.4 | 78.9 | 8.08× faster |
| 3D vector squared distance | pre-existing rows | 629.1 | 77.7 | 8.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.2 | 120.8 | 8.11× faster |
| prod | 3 elements | 842.9 | 103.7 | 8.13× faster |
| linspace: retstep=True | 512 samples | 2,858.3 | 350.0 | 8.17× faster |
| linspace: endpoint=False | 512 samples | 2,641.7 | 320.9 | 8.23× faster |
| outer | 1,024 elements | 8,801.0 | 1,068.7 | 8.24× faster |
| diagflat | 3 elements | 2,205.0 | 266.9 | 8.26× faster |
| linspace: dtype=bool | 8 samples | 2,766.7 | 333.3 | 8.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,631.3 | 195.9 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.8 | 500.0 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 626.5 | 75.1 | 8.34× faster |
| cross | 1,024 × 3 | 15,023.3 | 1,799.7 | 8.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,223.0 | 145.9 | 8.38× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,643.7 | 195.8 | 8.39× faster |
| indices | 2 × 2 | 1,491.3 | 176.5 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,110.4 | 131.2 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.9 | 650.0 | 8.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,687.0 | 1,375.0 | 8.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,917.0 | 459.0 | 8.53× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 209.0 | 8.57× faster |
| linspace: retstep=True | 8 samples | 2,439.6 | 283.3 | 8.61× faster |
| cumprod | 3 elements | 823.7 | 95.3 | 8.64× faster |
| any | 3 elements | 1,075.6 | 122.7 | 8.77× faster |
| Output reuse: take | 512 × 3, float64 | 3,927.1 | 441.7 | 8.89× faster |
| linspace: endpoint=False | 8 samples | 2,231.3 | 250.0 | 8.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 3D vector distance | pre-existing rows | 955.7 | 105.8 | 9.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,316.6 | 366.7 | 9.04× faster |
| distance | 3 elements | 956.9 | 105.7 | 9.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,220.8 | 2,233.3 | 9.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 459.0 | 9.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 458.0 | 9.10× faster |
| interp.periodic | 3 elements | 5,287.3 | 575.6 | 9.19× faster |
| 2D vector distance | pre-existing rows | 953.0 | 103.3 | 9.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 129.1 | 9.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 250.0 | 9.33× faster |
| sum | 3 elements | 848.9 | 89.5 | 9.48× faster |
| linspace | 1,024 elements | 3,001.2 | 312.6 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,183.3 | 227.1 | 9.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,164.6 | 225.0 | 9.62× faster |
| amin | 3 elements | 824.1 | 85.5 | 9.64× faster |
| amax | 3 elements | 839.5 | 86.7 | 9.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.5 | 625.0 | 9.73× faster |
| clip | 3 elements | 1,159.3 | 119.1 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,166.0 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,478.1 | 350.6 | 9.92× faster |
| isposinf | 3 elements | 1,001.5 | 97.9 | 10.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,814.5 | 175.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,085.4 | 200.0 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.8 | 100.0 | 10.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 584.0 | 10.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,262.5 | 683.3 | 10.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,691.7 | 158.4 | 10.68× faster |
| nansum | 3 elements, finite/NaN | 2,081.5 | 191.9 | 10.85× faster |
| linalg.norm | 3 elements | 674.6 | 61.7 | 10.93× faster |
| 3D vector length (norm) | pre-existing rows | 678.4 | 61.7 | 11.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 584.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 583.0 | 11.15× faster |
| 2D vector length (norm) | pre-existing rows | 677.4 | 60.7 | 11.16× faster |
| mean | 3 elements | 1,357.1 | 120.6 | 11.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.0 | 208.5 | 11.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.5 | 11.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 208.0 | 11.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,033.3 | 1,260.4 | 11.93× faster |
| random.randint | 3 elements | 2,208.1 | 184.4 | 11.97× faster |
| any | 1,024 elements | 1,480.0 | 123.3 | 12.00× faster |
| interp | 1,024 elements | 4,869.4 | 401.7 | 12.12× faster |
| all | 3 elements | 1,039.4 | 84.6 | 12.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,502.0 | 120.8 | 12.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| determinant | 3 × 3 | 1,404.1 | 110.8 | 12.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| unique: return counts | 8 elements | 4,445.8 | 350.0 | 12.70× faster |
| linalg.det | 3 × 3 | 1,409.7 | 110.8 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| roll | 3 elements | 3,267.7 | 254.8 | 12.82× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,562.5 | 195.9 | 13.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,095.8 | 387.5 | 13.15× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,695.8 | 2,325.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,145.5 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,685.4 | 566.7 | 13.56× faster |
| Output reuse: std | 8 × 3, float64 | 5,389.6 | 395.8 | 13.62× faster |
| argwhere | 3 elements | 1,260.2 | 92.5 | 13.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,272.9 | 2,258.3 | 13.85× faster |
| Arguments: unique equal nan | 8 elements | 4,406.3 | 316.7 | 13.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,866.7 | 133.3 | 14.00× faster |
| normalize | 3 elements | 1,085.9 | 77.5 | 14.01× faster |
| linspace | 3 elements | 2,281.7 | 161.5 | 14.13× faster |
| tile | 3 elements | 1,618.3 | 114.4 | 14.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.0 | 14.22× faster |
| 3D vector normalization | pre-existing rows | 1,112.3 | 77.4 | 14.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,729.2 | 2,325.0 | 14.51× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,491.6 | 1,879.2 | 14.63× faster |
| 2D vector normalization | pre-existing rows | 1,112.2 | 75.9 | 14.65× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,510.5 | 1,870.8 | 14.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 417.0 | 14.84× faster |
| Arguments: unique options | 8 elements | 7,583.3 | 500.0 | 15.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,827.1 | 450.0 | 15.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 375.0 | 15.22× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.0 | 333.0 | 15.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,084.0 | 333.0 | 15.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,223.0 | 341.6 | 15.29× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,308.4 | 1,850.0 | 15.30× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,535.4 | 1,850.0 | 15.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,804.1 | 812.5 | 15.76× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,931.2 | 439.6 | 15.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,535.5 | 1,616.7 | 15.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 333.0 | 16.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,343.8 | 145.8 | 16.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,396.0 | 334.0 | 16.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,208.5 | 1,682.3 | 16.17× faster |
| nanmin | 3 elements, finite/NaN | 1,521.9 | 92.7 | 16.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,418.8 | 1,608.4 | 16.43× faster |
| Arguments: var correction | 8 × 3, float64 | 5,191.7 | 312.5 | 16.61× faster |
| nanmax | 3 elements, finite/NaN | 1,524.8 | 91.7 | 16.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,373.0 | 1,583.3 | 16.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.0 | 334.0 | 16.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,816.6 | 1,579.1 | 16.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,106.2 | 300.0 | 17.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 334.0 | 17.09× faster |
| random.seed | seed value | 1,511.7 | 87.9 | 17.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,577.0 | 320.9 | 17.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 208.0 | 17.93× faster |
| Arguments: std correction | 8 × 3, float64 | 5,454.1 | 304.1 | 17.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,424.9 | 300.0 | 18.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,429.2 | 704.2 | 19.07× faster |
| Array protocol: contains | 3 int64 elements | 970.0 | 50.5 | 19.21× faster |
| unique | 3 elements | 3,833.0 | 190.5 | 20.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,506.3 | 2,304.1 | 22.35× faster |
| unique | 1,024 elements | 13,608.3 | 524.7 | 25.94× faster |
| std | 3 elements | 4,707.5 | 174.8 | 26.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,029.1 | 591.6 | 27.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,223.3 | 1,293.5 | 28.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,075.0 | 616.7 | 29.31× faster |
| unique: axis=0, return index | 8 × 2 | 12,945.9 | 437.5 | 29.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,983.3 | 5,427.0 | 31.69× faster |
| unique: axis=0, return counts | 512 × 2 | 125,977.1 | 3,937.4 | 31.99× faster |
| unique: axis=0, return counts | 8 × 2 | 14,677.0 | 445.8 | 32.92× faster |
| isclose | 3 elements | 7,380.0 | 218.3 | 33.81× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,283.3 | 3,995.9 | 35.36× faster |
| unique: axis=0, return index | 512 × 2 | 134,056.2 | 3,393.8 | 39.50× faster |
| allclose | 3 elements | 8,275.8 | 122.5 | 67.56× faster |
| cross | 3 elements | 9,581.3 | 81.9 | 116.99× faster |
| 3D vector cross product | pre-existing rows | 9,534.2 | 81.1 | 117.56× faster |
| Array protocol: repr | 3 int64 elements | 9,992.7 | 84.3 | 118.54× faster |
| coplanar | 4 points | 11,703.5 | 49.2 | 237.88× faster |
| coplanar | 1,024 points | 701,129.2 | 1,081.9 | 648.05× faster |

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

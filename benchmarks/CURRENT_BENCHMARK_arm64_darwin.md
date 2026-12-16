# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **4.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 60.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 60.8 | 1.03× slower |
| exp **NumPy wins** | 1,024 elements | 2,753.3 | 2,799.2 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,991.7 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 304.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| asarray | 3 elements | 59.0 | 58.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.9 | 9,929.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,837.5 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 201.1 | 194.5 | 1.03× faster |
| Array method: reshape | 1,024 elements | 143.4 | 136.4 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 218.2 | 203.5 | 1.07× faster |
| Array method: tobytes | 3 elements | 82.3 | 76.3 | 1.08× faster |
| Array method: tolist | 3 elements | 110.4 | 102.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 11,741.7 | 10,583.7 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,710.2 | 46,882.3 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,930.2 | 51,686.9 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,147.5 | 58,853.8 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.9 | 1,075.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,824.0 | 38,471.7 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Array method: transpose | 3 elements | 154.0 | 129.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 156.7 | 129.0 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,258.3 | 5,137.5 | 1.22× faster |
| Array method: reshape | 3 elements | 143.3 | 115.2 | 1.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 416.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,731.3 | 5,366.7 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 729.5 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 7,583.0 | 1.26× faster |
| Array method: ravel | 3 elements | 97.2 | 76.8 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.5 | 76.8 | 1.27× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.6 | 8,308.4 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 102.1 | 1.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 17,042.0 | 1.30× faster |
| arcsinh | 1,024 elements | 7,268.8 | 5,581.9 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 579.2 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 541.0 | 1.31× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.7 | 131.0 | 1.31× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 437.5 | 333.4 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,334.0 | 16,875.0 | 1.32× faster |
| zeros | 1,024 elements | 235.3 | 177.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.2 | 1,078.5 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,527.1 | 11,314.6 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,516.6 | 11,297.9 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,706.2 | 11,362.5 | 1.38× faster |
| float64 | scalar 3 | 86.9 | 61.9 | 1.40× faster |
| float64 | scalar 1,024 | 86.9 | 61.7 | 1.41× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 5,250.0 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| divide | 1,024 elements | 482.9 | 334.0 | 1.45× faster |
| true divide | 1,024 elements | 483.6 | 334.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 183.3 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,986.0 | 1,362.8 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,706.3 | 3,220.8 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 562.5 | 1.47× faster |
| nvarray | 1,024 elements | 237.6 | 161.8 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,375.0 | 1.47× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,602.0 | 1,081.6 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,166.0 | 1.48× faster |
| atleast 1d | 1,024 elements | 158.3 | 106.5 | 1.49× faster |
| log | 1,024 elements | 3,189.0 | 2,144.8 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 139.0 | 93.1 | 1.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,041.0 | 1.50× faster |
| frombuffer.writable | 3 elements | 139.0 | 92.9 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,611.4 | 1,076.9 | 1.50× faster |
| logical xor | 1,024 elements | 966.9 | 645.8 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| atleast 1d | 3 elements | 159.0 | 106.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 5,083.0 | 1.50× faster |
| sqrt | 1,024 elements | 590.9 | 392.6 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,343.8 | 891.6 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,739.6 | 2,475.0 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.1 | 216.6 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,125.0 | 1.52× faster |
| flip | 3 elements | 269.2 | 176.9 | 1.52× faster |
| flip | 1,024 elements | 269.2 | 176.9 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| repeat | 1,024 elements | 1,274.4 | 822.7 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 322.9 | 208.4 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.6 | 204.1 | 1.55× faster |
| iterable | 1,024 elements | 92.3 | 59.4 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 750.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| log2 | 1,024 elements | 3,303.8 | 2,119.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.7 | 218.7 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,084.0 | 1,333.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 220.9 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| iterable | 3 elements | 92.5 | 59.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| empty | 1,024 elements | 143.3 | 90.4 | 1.59× faster |
| maximum | 1,024 elements | 496.3 | 311.4 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 650.0 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,762.5 | 2,356.3 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 566.7 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 1,958.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.2 | 731.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 1,292.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,937.5 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.9 | 3,220.8 | 1.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.5 | 645.5 | 1.61× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| isnan | 1,024 elements | 380.0 | 234.0 | 1.62× faster |
| minimum | 1,024 elements | 497.4 | 305.9 | 1.63× faster |
| isinf | 1,024 elements | 381.2 | 234.4 | 1.63× faster |
| zeros | 3 elements | 122.2 | 75.1 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,375.0 | 1.63× faster |
| log10 | 1,024 elements | 3,575.8 | 2,185.2 | 1.64× faster |
| sqrt out | 512 elements | 422.9 | 258.3 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,085.5 | 1,272.9 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| var | 1,024 elements | 5,168.5 | 3,149.0 | 1.64× faster |
| empty | 3 elements | 117.0 | 71.0 | 1.65× faster |
| array | 3 elements | 222.0 | 134.5 | 1.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 4,687.5 | 1.66× faster |
| Array method: flatten | 1,024 elements | 336.6 | 202.5 | 1.66× faster |
| nvarray | 3 elements | 122.5 | 73.6 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 1,892.7 | 1,134.3 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 254.2 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 204.2 | 1.68× faster |
| Array method: copy | 1,024 elements | 335.0 | 198.6 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.4 | 1.69× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 354.5 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 258.4 | 1.71× faster |
| ndim | 1,024 elements | 120.0 | 70.2 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 429.2 | 250.0 | 1.72× faster |
| ndim | 3 elements | 120.2 | 70.0 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 254.2 | 1.72× faster |
| trunc | 1,024 elements | 406.7 | 233.7 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,584.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 5,250.0 | 1.74× faster |
| trunc | 3 elements | 238.5 | 136.2 | 1.75× faster |
| var | 3 elements | 4,472.5 | 2,551.7 | 1.75× faster |
| logical not | 1,024 elements | 632.8 | 360.3 | 1.76× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 250.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,584.0 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,708.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| add | 1,024 elements | 455.5 | 256.3 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 579.1 | 325.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,058.6 | 1,711.9 | 1.79× faster |
| cos | 1,024 elements | 2,847.6 | 1,592.7 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,037.5 | 5,612.5 | 1.79× faster |
| around.decimals | 1,024 elements | 1,972.3 | 1,100.4 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 441.6 | 245.8 | 1.80× faster |
| isfinite | 1,024 elements | 369.0 | 205.2 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Array method: flatten | 3 elements | 172.9 | 96.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| multiply | 1,024 elements | 455.3 | 252.5 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| round.decimals | 1,024 elements | 1,985.6 | 1,098.1 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 445.8 | 246.5 | 1.81× faster |
| subtract | 1,024 elements | 454.7 | 251.2 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 400.0 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,167.0 | 1.81× faster |
| Array method: copy | 3 elements | 168.8 | 93.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 204.2 | 1.82× faster |
| concatenate | 1,024 elements | 680.8 | 374.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.0 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 677.1 | 370.9 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,208.0 | 1.83× faster |
| sin | 1,024 elements | 2,767.6 | 1,510.0 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 187.5 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.7 | 320.8 | 1.84× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| fmax | 1,024 elements | 507.9 | 272.5 | 1.86× faster |
| fmin | 1,024 elements | 507.3 | 272.1 | 1.86× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,583.0 | 1.87× faster |
| remainder | 3 elements | 268.8 | 143.6 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 500.0 | 1.88× faster |
| mod | 3 elements | 269.2 | 143.5 | 1.88× faster |
| operator.right shift | 1,024 elements | 501.4 | 266.1 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 433.4 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 375.0 | 1.89× faster |
| square | 1,024 elements | 397.7 | 210.6 | 1.89× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 4,958.5 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,458.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,417.0 | 1.90× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| right shift | 1,024 elements | 490.2 | 258.3 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 429.2 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 458.1 | 239.9 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 429.2 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.8 | 804.2 | 1.92× faster |
| operator.left shift | 1,024 elements | 472.2 | 245.6 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.1 | 1.92× faster |
| rint | 1,024 elements | 391.7 | 203.5 | 1.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,000.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 291.7 | 1.93× faster |
| fmin.different | 1,024 elements | 483.8 | 250.8 | 1.93× faster |
| left shift | 1,024 elements | 459.3 | 238.0 | 1.93× faster |
| bitwise or | 1,024 elements | 447.9 | 231.6 | 1.93× faster |
| bitwise xor | 1,024 elements | 448.2 | 231.5 | 1.94× faster |
| sinh | 1,024 elements | 3,496.9 | 1,803.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,042.0 | 1.94× faster |
| bitwise and | 1,024 elements | 447.6 | 230.8 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| size | 1,024 elements | 144.4 | 74.4 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 227.1 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 158.3 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 2,412.5 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 722.9 | 370.9 | 1.95× faster |
| bincount | 3 elements | 236.7 | 121.3 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,792.0 | 1.95× faster |
| fromiter | 3 elements | 354.6 | 181.5 | 1.95× faster |
| empty like | 3 elements | 180.8 | 92.5 | 1.95× faster |
| atleast 2d | 1,024 elements | 303.1 | 155.0 | 1.96× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 6,042.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,084.0 | 1,062.5 | 1.96× faster |
| atleast 2d | 3 elements | 302.9 | 154.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,233.5 | 1,647.1 | 1.96× faster |
| Output reuse: sum | 512 × 3, float64 | 4,204.1 | 2,137.5 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 154.2 | 1.97× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,458.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,792.0 | 1.98× faster |
| size | 3 elements | 145.8 | 73.7 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 852.3 | 430.6 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.9 | 287.5 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,584.0 | 1.99× faster |
| arccos | 1,024 elements | 4,172.5 | 2,096.6 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,112.5 | 2.00× faster |
| fabs | 3 elements | 232.9 | 116.5 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 156.3 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| negative | 1,024 elements | 408.0 | 203.7 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| arcsinh | 3 elements | 253.5 | 125.8 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,244.7 | 1,110.3 | 2.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 461.8 | 228.1 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,191.7 | 2.02× faster |
| integer divmod | 1,024 elements, int64 | 2,226.5 | 1,099.2 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 737.9 | 364.2 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,583.0 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 195.9 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 266.6 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 461.8 | 227.1 | 2.03× faster |
| operator.xor | 1,024 elements | 464.1 | 228.2 | 2.03× faster |
| copy | 1,024 elements | 446.0 | 218.7 | 2.04× faster |
| rad2deg | 3 elements | 225.4 | 110.5 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| absolute | 1,024 elements | 406.7 | 199.1 | 2.04× faster |
| integer less | 1,024 elements, int64 | 427.1 | 208.9 | 2.04× faster |
| fmin | 3 elements | 268.3 | 131.2 | 2.04× faster |
| fmax | 3 elements | 269.0 | 131.5 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 417.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,617.1 | 789.0 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.6 | 790.4 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 405.2 | 197.6 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 162.5 | 2.05× faster |
| signbit | 1,024 elements | 350.4 | 170.6 | 2.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.5 | 375.0 | 2.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 770.5 | 375.0 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 428.4 | 208.4 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,479.5 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 405.5 | 197.0 | 2.06× faster |
| abs | 1,024 elements | 408.5 | 198.4 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 428.9 | 208.3 | 2.06× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 200.0 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| divmod | 1,024 elements | 5,218.5 | 2,523.8 | 2.07× faster |
| arctan | 1,024 elements | 3,985.2 | 1,925.6 | 2.07× faster |
| Array method: astype | 3 elements | 210.3 | 101.6 | 2.07× faster |
| sqrt out | 8 elements | 241.6 | 116.7 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 406.7 | 196.4 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 2,825.0 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,643.7 | 2.07× faster |
| degrees | 3 elements | 228.2 | 110.0 | 2.07× faster |
| radians | 3 elements | 225.6 | 108.7 | 2.08× faster |
| sin out | 512 elements | 1,772.9 | 854.1 | 2.08× faster |
| power | 1,024 elements | 7,679.2 | 3,696.0 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,820.9 | 8,095.8 | 2.08× faster |
| pow | 1,024 elements | 7,678.1 | 3,694.7 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 433.0 | 208.3 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 403.1 | 193.7 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 500.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 1,000.0 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 434.3 | 208.4 | 2.08× faster |
| floor divide | 3 elements | 267.3 | 128.1 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,861.5 | 1,370.1 | 2.09× faster |
| bitwise invert | 1,024 elements | 397.5 | 190.0 | 2.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 5,792.0 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 438.3 | 209.2 | 2.10× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.3 | 254.2 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| deg2rad | 3 elements | 228.0 | 108.6 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| logical xor | 3 elements | 257.3 | 122.3 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 597.9 | 283.3 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 1,083.0 | 2.12× faster |
| arctan2 | 1,024 elements | 6,893.4 | 3,254.3 | 2.12× faster |
| ceil | 1,024 elements | 399.4 | 188.3 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.5 | 2.12× faster |
| frombuffer | 3 elements | 157.1 | 74.0 | 2.12× faster |
| integer add | 1,024 elements, int64 | 447.6 | 210.8 | 2.12× faster |
| floor | 1,024 elements | 401.0 | 188.8 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| integer operator.positive | 1,024 elements, int64 | 410.0 | 192.8 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| frombuffer | 1,024 elements | 158.1 | 74.2 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 462.2 | 216.9 | 2.13× faster |
| arcsin | 3 elements | 242.3 | 113.7 | 2.13× faster |
| integer add | 3 elements, int64 | 254.3 | 119.3 | 2.13× faster |
| reshape | 1,024 elements | 409.6 | 192.1 | 2.13× faster |
| bitwise not | 1,024 elements | 403.0 | 188.8 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 444.4 | 207.8 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 444.5 | 207.8 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.5 | 207.7 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,729.5 | 2,208.5 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.8 | 107.3 | 2.14× faster |
| rint | 3 elements | 228.7 | 106.7 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,333.5 | 2.14× faster |
| Array method: min | 1,024 elements | 468.6 | 218.3 | 2.15× faster |
| logical or | 3 elements | 260.2 | 121.2 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,808.3 | 841.6 | 2.15× faster |
| square | 3 elements | 232.7 | 108.3 | 2.15× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 416.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,167.0 | 2.15× faster |
| arange | 1,024 elements | 424.6 | 197.1 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 348.0 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 413.3 | 191.7 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 792.0 | 2.16× faster |
| Array method: max | 1,024 elements | 468.2 | 216.5 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 125.0 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.4 | 207.8 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 450.8 | 207.8 | 2.17× faster |
| invert | 1,024 elements | 409.6 | 188.8 | 2.17× faster |
| concatenate | 3 elements | 386.2 | 177.7 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 597.9 | 275.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,416.0 | 5,250.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,250.0 | 2.17× faster |
| sign | 1,024 elements | 973.8 | 447.7 | 2.18× faster |
| integer maximum | 1,024 elements, int64 | 505.0 | 232.1 | 2.18× faster |
| log1p | 3 elements | 244.4 | 112.3 | 2.18× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| integer minimum | 1,024 elements, int64 | 505.0 | 231.4 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,050.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,334.0 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 175.0 | 2.19× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.2 | 162.5 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.5 | 208.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 256.3 | 116.7 | 2.20× faster |
| divide | 3 elements | 250.6 | 113.9 | 2.20× faster |
| integer multiply | 3 elements, int64 | 255.1 | 115.9 | 2.20× faster |
| sinh | 3 elements | 240.8 | 109.4 | 2.20× faster |
| log | 3 elements | 235.8 | 107.1 | 2.20× faster |
| arctan | 3 elements | 242.3 | 110.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 4,250.0 | 2.21× faster |
| true divide | 3 elements | 251.3 | 113.9 | 2.21× faster |
| empty like | 1,024 elements | 204.6 | 92.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,416.5 | 2.21× faster |
| log1p | 1,024 elements | 4,585.8 | 2,074.6 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.2 | 189.5 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,334.0 | 2.22× faster |
| expm1 | 3 elements | 240.2 | 108.3 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 187.5 | 2.22× faster |
| exp | 3 elements | 238.1 | 107.3 | 2.22× faster |
| integer subtract | 3 elements, int64 | 253.4 | 114.1 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| log10 | 3 elements | 241.7 | 108.8 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,813.0 | 4,417.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 4,250.0 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,006.3 | 452.1 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| log2 | 3 elements | 240.6 | 107.7 | 2.23× faster |
| tan | 1,024 elements | 3,556.3 | 1,590.4 | 2.24× faster |
| random.rand | 1,024 elements | 3,774.8 | 1,684.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,354.5 | 5,062.5 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,333.5 | 5,041.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| fmin.different | 3 elements | 244.6 | 108.7 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| logical and | 1,024 elements | 1,053.5 | 465.7 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 914.5 | 404.1 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,100.0 | 8,879.2 | 2.26× faster |
| copysign | 3 elements | 259.2 | 114.4 | 2.27× faster |
| squeeze | 1 × 16 × 64 | 204.4 | 90.2 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,709.0 | 5,167.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,067.0 | 470.5 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 289.2 | 127.3 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,858.3 | 5,658.3 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 410.8 | 180.7 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,167.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,562.5 | 1,125.0 | 2.28× faster |
| shape | 1,024 elements | 136.0 | 59.6 | 2.28× faster |
| integer power | 3 elements, int64 | 253.2 | 110.9 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 253.9 | 110.8 | 2.29× faster |
| shape | 3 elements | 136.2 | 59.2 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 5,083.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,854.5 | 5,125.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,791.5 | 2.33× faster |
| vstack | 1,024 elements | 1,449.6 | 622.7 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,416.0 | 4,895.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| operator.divmod | 3 elements | 613.4 | 262.6 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,395.5 | 4,875.0 | 2.34× faster |
| signbit | 3 elements | 229.0 | 97.9 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,594.5 | 681.5 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,395.8 | 5,722.9 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,595.9 | 681.5 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 533.3 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,208.0 | 2.35× faster |
| copy | 3 elements | 281.0 | 119.4 | 2.35× faster |
| arctan2 | 3 elements | 265.5 | 112.8 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,041.6 | 5,529.2 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,991.6 | 5,500.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 1,771.0 | 2.36× faster |
| isinf | 3 elements | 235.8 | 99.6 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,125.0 | 5,543.7 | 2.37× faster |
| isnan | 3 elements | 235.6 | 99.4 | 2.37× faster |
| Output reuse: sign | 8 × 3, float64 | 266.7 | 112.5 | 2.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.7 | 112.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| isfinite | 3 elements | 235.8 | 99.4 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 268.8 | 112.7 | 2.39× faster |
| integer divmod | 3 elements, int64 | 599.7 | 251.2 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 854.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,167.0 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,603.6 | 670.5 | 2.39× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,385.5 | 579.2 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,675.4 | 9,055.2 | 2.39× faster |
| right shift | 3 elements | 253.5 | 105.7 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| normalize | 1,024 elements | 1,459.3 | 607.7 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 1,916.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| arccos | 3 elements | 234.8 | 97.6 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 602.1 | 250.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,937.5 | 2.41× faster |
| transpose | 1 × 3 | 239.0 | 99.2 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| left shift | 3 elements | 255.1 | 105.2 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.6 | 429.2 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,708.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,167.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,216.7 | 912.5 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,250.0 | 4,625.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,542.0 | 2.44× faster |
| cos | 3 elements | 234.6 | 96.3 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,533.3 | 5,552.1 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| reshape | 3 elements | 417.5 | 171.2 | 2.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,792.0 | 4,834.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 333.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| tan | 3 elements | 232.1 | 95.1 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 375.0 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 375.0 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.6 | 241.7 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,333.5 | 4,625.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,675.0 | 5,579.2 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,687.5 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.5 | 4,792.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,583.0 | 3,500.0 | 2.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,243.7 | 2,137.5 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,525.0 | 5,498.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 108.3 | 2.46× faster |
| integer floor divide | 3 elements, int64 | 253.3 | 102.8 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 265.3 | 107.5 | 2.47× faster |
| sin | 3 elements | 231.2 | 93.6 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,343.8 | 3,779.2 | 2.47× faster |
| transpose | 16 × 64 | 239.2 | 96.5 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.1 | 2.48× faster |
| bitwise not | 3 elements | 230.1 | 92.7 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,416.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 271.5 | 109.2 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 520.5 | 209.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 2,375.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 334.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| column stack | 1,024 elements | 1,831.3 | 733.3 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 100.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| logical and | 3 elements | 259.2 | 103.3 | 2.51× faster |
| copysign | 1,024 elements | 702.5 | 279.8 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 166.0 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| integer remainder | 3 elements, int64 | 253.8 | 101.0 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 5,250.0 | 2.52× faster |
| hypot | 3 elements | 259.1 | 102.9 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,893.8 | 2,737.5 | 2.52× faster |
| unique: return counts | 512 elements | 7,516.6 | 2,983.3 | 2.52× faster |
| integer mod | 3 elements, int64 | 253.8 | 100.7 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 958.0 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 883.3 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.5 | 875.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| nonzero | 3 elements | 339.4 | 134.4 | 2.53× faster |
| unravel index | 3 elements | 457.7 | 181.2 | 2.53× faster |
| bitwise invert | 3 elements | 230.8 | 91.3 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 264.5 | 104.6 | 2.53× faster |
| logical not | 3 elements | 235.1 | 92.9 | 2.53× faster |
| integer absolute | 3 elements, int64 | 225.0 | 88.9 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 312.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| integer maximum | 3 elements, int64 | 254.0 | 100.2 | 2.53× faster |
| squared distance | 1,024 elements | 975.0 | 384.3 | 2.54× faster |
| sign | 3 elements | 232.6 | 91.6 | 2.54× faster |
| bitwise and | 3 elements | 253.3 | 99.7 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 254.1 | 2.54× faster |
| integer positive | 3 elements, int64 | 229.4 | 90.1 | 2.55× faster |
| integer negative | 3 elements, int64 | 227.7 | 89.4 | 2.55× faster |
| integer minimum | 3 elements, int64 | 254.5 | 99.9 | 2.55× faster |
| positive | 3 elements | 229.3 | 90.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| invert | 3 elements | 230.5 | 90.4 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,375.0 | 2.56× faster |
| count nonzero | 3 elements | 168.5 | 65.8 | 2.56× faster |
| bitwise xor | 3 elements | 254.4 | 99.3 | 2.56× faster |
| integer less | 3 elements, int64 | 253.4 | 98.8 | 2.56× faster |
| bitwise or | 3 elements | 254.3 | 99.1 | 2.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 250.0 | 2.57× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 95.8 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 570.9 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 265.7 | 103.3 | 2.57× faster |
| integer abs | 3 elements, int64 | 229.3 | 89.0 | 2.58× faster |
| result type | 1,024 elements | 134.5 | 52.2 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,520.5 | 1,750.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| result type | 3 elements | 134.9 | 52.2 | 2.58× faster |
| 2D vector component-wise division | pre-existing rows | 263.7 | 101.8 | 2.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 648.0 | 250.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,541.5 | 1,750.0 | 2.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 208.0 | 2.60× faster |
| linalg.norm | 1,024 elements | 813.5 | 310.6 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| integer not equal | 3 elements, int64 | 253.0 | 96.5 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| operator.right shift | 3 elements | 268.8 | 102.3 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.2 | 154.1 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 916.0 | 2.64× faster |
| isscalar | 3 elements | 468.3 | 177.5 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,208.0 | 2.64× faster |
| integer mod | 1,024 elements, int64 | 1,834.1 | 695.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| integer less equal | 3 elements, int64 | 254.7 | 96.3 | 2.64× faster |
| integer greater equal | 3 elements, int64 | 255.6 | 96.6 | 2.65× faster |
| integer equal | 3 elements, int64 | 255.2 | 96.4 | 2.65× faster |
| integer greater | 3 elements, int64 | 254.5 | 96.0 | 2.65× faster |
| integer remainder | 1,024 elements, int64 | 1,834.3 | 691.8 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,209.0 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,084.0 | 2.66× faster |
| maximum | 3 elements | 260.7 | 98.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,840.6 | 691.9 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 3,958.0 | 2.66× faster |
| isscalar | 1,024 elements | 472.3 | 177.3 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 689.6 | 258.3 | 2.67× faster |
| operator.left shift | 3 elements | 270.4 | 101.2 | 2.67× faster |
| minimum | 3 elements | 259.8 | 97.1 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 979.5 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 3,917.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,111.7 | 3,023.3 | 2.68× faster |
| arcsin | 1,024 elements | 4,535.0 | 1,689.0 | 2.69× faster |
| count nonzero | 1,024 elements | 514.4 | 191.5 | 2.69× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,845.5 | 686.2 | 2.69× faster |
| integer power | 1,024 elements, int64 | 1,813.4 | 673.8 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 209.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| sqrt | 3 elements | 222.8 | 82.7 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 137.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,709.0 | 4,333.0 | 2.70× faster |
| integer pow | 1,024 elements, int64 | 1,813.0 | 668.9 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,166.0 | 3,750.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| equal | 3 elements | 261.5 | 96.4 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,695.9 | 625.0 | 2.71× faster |
| greater equal | 3 elements | 262.4 | 96.6 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| less | 3 elements | 262.6 | 96.6 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 291.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 150.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,395.5 | 4,917.0 | 2.72× faster |
| not equal | 3 elements | 263.4 | 96.5 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 3,708.0 | 2.73× faster |
| less equal | 3 elements | 263.0 | 96.3 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,470.9 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,291.5 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 792.0 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 262.1 | 95.7 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,791.0 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.1 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,916.5 | 3,250.0 | 2.74× faster |
| operator.floordiv | 3 elements | 270.8 | 98.7 | 2.74× faster |
| Array method: sum | 1,024 elements | 573.2 | 208.8 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 167.0 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 966.7 | 352.1 | 2.75× faster |
| 2D vector absolute value | pre-existing rows | 233.3 | 84.9 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 4,917.0 | 2.75× faster |
| column stack | 3 elements | 1,047.7 | 381.0 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,824.7 | 663.2 | 2.75× faster |
| pow | 3 elements | 271.9 | 98.8 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,812.5 | 4,292.0 | 2.75× faster |
| power | 3 elements | 272.0 | 98.6 | 2.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,739.6 | 1,716.6 | 2.76× faster |
| absolute | 3 elements | 233.5 | 84.5 | 2.76× faster |
| negative | 3 elements | 230.6 | 83.4 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,708.5 | 979.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,041.0 | 4,708.5 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 612.5 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 270.0 | 97.1 | 2.78× faster |
| Output reuse: divide | 8 × 3, float64 | 393.8 | 141.6 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 812.5 | 292.0 | 2.78× faster |
| vstack | 3 elements | 1,128.8 | 405.4 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| diag | 32 elements | 912.9 | 327.7 | 2.79× faster |
| arange | 3 elements | 257.7 | 92.5 | 2.79× faster |
| abs | 3 elements | 235.0 | 84.2 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 312.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 833.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,041.0 | 2.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 987.5 | 352.0 | 2.81× faster |
| around.decimals | 3 elements | 1,412.1 | 503.1 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| ix  | 1,024 elements | 1,295.0 | 460.3 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 237.0 | 84.2 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 269.9 | 95.8 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 270.8 | 96.1 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 270.0 | 95.8 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 270.1 | 95.8 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 812.5 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| operator.xor | 3 elements | 271.7 | 96.2 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,868.8 | 2.82× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,079.2 | 735.5 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,604.5 | 3,042.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 240.2 | 84.8 | 2.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 885.4 | 312.5 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| round.decimals | 3 elements | 1,418.5 | 500.6 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,042.0 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 270.9 | 95.5 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.6 | 94.5 | 2.84× faster |
| Array method: astype | 1,024 elements | 648.4 | 228.1 | 2.84× faster |
| diagonal | 1 × 3 | 408.5 | 143.7 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 791.0 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.2 | 95.1 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 238.3 | 83.5 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 570.8 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 291.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 770.5 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 479.5 | 167.0 | 2.87× faster |
| floor divide | 1,024 elements | 5,152.8 | 1,794.0 | 2.87× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,041.7 | 362.5 | 2.87× faster |
| greater | 3 elements | 276.6 | 96.0 | 2.88× faster |
| bool | scalar 3 | 163.3 | 56.5 | 2.89× faster |
| diagonal | 32 × 32 | 412.5 | 142.7 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 237.5 | 82.1 | 2.89× faster |
| bool | scalar 1,024 | 163.5 | 56.5 | 2.89× faster |
| stack | 1,024 elements | 1,579.8 | 545.0 | 2.90× faster |
| take | 1,024 elements | 2,840.8 | 979.8 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 84.5 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,291.5 | 2.90× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 433.3 | 2.90× faster |
| ix  | 3 elements | 1,283.0 | 441.4 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 84.8 | 2.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,800.0 | 618.7 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 240.8 | 82.6 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 750.0 | 2.92× faster |
| ceil | 3 elements | 231.9 | 79.4 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,400.0 | 479.2 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 812.5 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| matmul | 1,024 elements | 653.2 | 222.8 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 625.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.0 | 4,500.0 | 2.94× faster |
| squeeze | 1 × 3 | 195.4 | 66.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 792.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,209.0 | 4,479.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.3 | 82.1 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 833.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,089.4 | 1,721.9 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,833.0 | 4,333.5 | 2.96× faster |
| floor | 3 elements | 232.8 | 78.6 | 2.96× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,854.5 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,854.5 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| dot | 1,024 elements | 506.3 | 170.2 | 2.97× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.8 | 1,166.7 | 2.97× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 316.7 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,541.5 | 4,542.0 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,167.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.0 | 4,292.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 292.0 | 3.00× faster |
| fliplr | 3 elements | 229.4 | 76.5 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,475.0 | 491.7 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 625.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 291.5 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| fliplr | 1,024 elements | 229.8 | 76.5 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| Output reuse: round | 512 × 3, float64 | 804.1 | 266.6 | 3.02× faster |
| array | 1,024 elements | 20,069.0 | 6,653.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,541.0 | 4,479.5 | 3.02× faster |
| determinant | 32 × 32 | 4,831.6 | 1,595.8 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,062.5 | 4,312.5 | 3.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,708.3 | 1,554.2 | 3.03× faster |
| linalg.det | 32 × 32 | 4,838.7 | 1,595.8 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,166.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,291.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 541.7 | 3.05× faster |
| diff | 1,024 elements | 1,316.2 | 432.1 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,022.9 | 3,945.8 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 737.5 | 241.7 | 3.05× faster |
| add | 3 elements | 258.1 | 84.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 750.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.5 | 1,500.0 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.3 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| Array method: min | 3 elements | 376.3 | 122.8 | 3.06× faster |
| Array method: max | 3 elements | 375.4 | 122.5 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,672.9 | 545.8 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,479.5 | 1,458.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.5 | 4,292.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 308.4 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 770.5 | 250.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 770.5 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| positive | 1,024 elements | 628.0 | 203.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 875.0 | 3.10× faster |
| in-place left shift | 1,024 elements | 645.5 | 208.5 | 3.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.3 | 3.10× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,458.0 | 792.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 750.0 | 3.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,687.5 | 542.0 | 3.11× faster |
| flatnonzero | 3 elements | 587.7 | 188.5 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,172.9 | 695.8 | 3.12× faster |
| sort | 3 elements, non-monotonic | 509.0 | 162.9 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 500.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| array equiv | 3 elements | 925.8 | 295.2 | 3.14× faster |
| diag | 3 elements | 664.6 | 211.9 | 3.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,204.2 | 1,975.0 | 3.14× faster |
| random.rand | 3 elements | 348.1 | 110.8 | 3.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 916.0 | 291.5 | 3.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,147.9 | 683.3 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.6 | 712.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 937.5 | 3.16× faster |
| Array method: prod | 3 elements | 429.2 | 136.0 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,485.4 | 2,366.7 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| broadcast arrays | 1,024 elements | 765.0 | 241.7 | 3.17× faster |
| hypot | 1,024 elements | 2,276.1 | 718.8 | 3.17× faster |
| broadcast arrays | 3 elements | 765.4 | 241.7 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| distance | 1,024 elements | 1,308.1 | 412.4 | 3.17× faster |
| inner | 1,024 elements | 601.0 | 189.4 | 3.17× faster |
| not equal | 1,024 elements | 667.5 | 210.1 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 966.6 | 304.2 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 350.0 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 583.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| Arguments: ones like shape | 512 × 3, float64 | 968.8 | 304.2 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 716.7 | 225.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| hstack | 1,024 elements | 1,143.6 | 358.5 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| moveaxis | 1 × 3 | 1,545.0 | 483.3 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.5 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 308.4 | 3.20× faster |
| less | 1,024 elements | 667.1 | 208.2 | 3.20× faster |
| greater | 1,024 elements | 668.1 | 208.4 | 3.21× faster |
| subtract | 3 elements | 256.2 | 79.9 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| equal | 1,024 elements | 668.7 | 208.5 | 3.21× faster |
| less equal | 1,024 elements | 668.1 | 208.3 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 1,000.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,104.5 | 2,834.0 | 3.21× faster |
| moveaxis | 16 × 64 | 1,553.8 | 482.9 | 3.22× faster |
| 3D vector negation | pre-existing rows | 246.5 | 76.5 | 3.22× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,735.4 | 1,468.8 | 3.22× faster |
| eye | 32 × 32 | 985.6 | 305.2 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| multiply | 3 elements | 258.5 | 79.9 | 3.24× faster |
| greater equal | 1,024 elements | 673.8 | 208.2 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 317.9 | 98.1 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,298.0 | 1,016.7 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 917.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 4,083.0 | 3.25× faster |
| 2D vector negation | pre-existing rows | 246.9 | 75.9 | 3.25× faster |
| frombuffer.offset | 3 elements | 318.1 | 97.7 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,167.0 | 4,042.0 | 3.26× faster |
| squared length | 1,024 elements | 522.2 | 160.1 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.1 | 383.3 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,771.0 | 541.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,654.1 | 808.3 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,570.8 | 3.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 209.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 1,000.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 959.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,709.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 2,708.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 666.0 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.5 | 2,708.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.5 | 916.5 | 3.32× faster |
| all | 1,024 elements | 1,459.0 | 439.5 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 3,875.0 | 3.32× faster |
| rollaxis | 1 × 3 | 388.5 | 116.9 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,708.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,833.0 | 3,854.5 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,193.8 | 4,260.7 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 625.0 | 3.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,237.5 | 370.8 | 3.34× faster |
| cumprod | 1,024 elements | 4,481.5 | 1,340.5 | 3.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 939.6 | 279.2 | 3.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,218.8 | 658.3 | 3.37× faster |
| full | 1,024 elements | 625.0 | 185.4 | 3.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 941.7 | 279.2 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 333.3 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 541.5 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.0 | 209.0 | 3.39× faster |
| 3D vector addition | pre-existing rows | 272.5 | 80.3 | 3.39× faster |
| rollaxis | 16 × 64 | 389.0 | 114.6 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,212.5 | 1,535.4 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,979.5 | 583.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 345.8 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 625.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 216.7 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| array equiv | 1,024 elements | 1,380.6 | 404.8 | 3.41× faster |
| Output reuse: stack | 8 × 3, float64 | 1,504.2 | 439.6 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,999.5 | 584.0 | 3.42× faster |
| intp | scalar 3 | 189.0 | 55.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D vector addition | pre-existing rows | 271.6 | 79.2 | 3.43× faster |
| array equal | 3 elements | 767.3 | 223.7 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| intp | scalar 1,024 | 189.4 | 55.2 | 3.43× faster |
| trace | 32 × 32 | 688.5 | 200.2 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 2,541.7 | 3.44× faster |
| operator.matmul | 1,024 elements | 654.8 | 190.2 | 3.44× faster |
| logical or | 1,024 elements | 1,053.7 | 305.5 | 3.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 287.5 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,209.0 | 1,792.0 | 3.46× faster |
| int64 | scalar 1,024 | 191.3 | 55.2 | 3.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.5 | 1,250.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,720.0 | 495.0 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| vecdot | 1,024 elements | 627.5 | 180.4 | 3.48× faster |
| int64 | scalar 3 | 191.9 | 55.0 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,895.5 | 2,834.0 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 917.0 | 3.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 875.0 | 3.50× faster |
| eye | 2 × 2 | 679.0 | 194.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 937.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.5 | 1,750.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,750.0 | 3.52× faster |
| 3D vector subtraction | pre-existing rows | 270.5 | 76.6 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 618.7 | 175.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,042.0 | 1,708.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,324.0 | 1,784.6 | 3.54× faster |
| Array protocol: iter | 3 int64 elements | 424.4 | 119.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.9 | 76.9 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 584.0 | 3.57× faster |
| diff | 3 elements | 1,121.7 | 314.4 | 3.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,709.0 | 2,709.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 834.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 125.0 | 3.60× faster |
| full like | 1,024 elements | 731.3 | 202.9 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,416.0 | 3.60× faster |
| 2D vector subtraction | pre-existing rows | 269.7 | 74.8 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 631.2 | 175.0 | 3.61× faster |
| Array method: any | 3 elements | 721.0 | 199.4 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,812.5 | 2,708.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,914.5 | 6,595.8 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,158.4 | 1,970.9 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,583.0 | 3.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 502.1 | 3.63× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.0 | 75.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 812.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,935.4 | 6,564.6 | 3.65× faster |
| where | 1,024 elements | 1,049.0 | 287.7 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 417.0 | 3.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.4 | 112.5 | 3.65× faster |
| take | 3 elements | 577.7 | 158.3 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.5 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 187.5 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,000.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,583.5 | 3.67× faster |
| divmod | 3 elements | 615.4 | 167.6 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,237.5 | 1,970.8 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 872.9 | 237.5 | 3.68× faster |
| array equal | 1,024 elements | 1,226.7 | 333.5 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,637.5 | 1,800.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 416.7 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 208.5 | 3.70× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 110.5 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,375.0 | 3.70× faster |
| trace | 1 × 3 | 689.0 | 186.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,458.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.5 | 1,542.0 | 3.72× faster |
| Output reuse: greater | 8 × 3, float64 | 410.4 | 110.4 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,429.1 | 6,556.3 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,681.2 | 450.0 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,464.6 | 6,547.9 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 958.0 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.0 | 1,542.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,417.0 | 1,708.0 | 3.76× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.5 | 1,208.5 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,833.5 | 2,875.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| identity | 32 × 32 | 1,229.4 | 325.2 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 209.0 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,087.5 | 6,616.7 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,708.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 708.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 208.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,709.0 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.3 | 212.5 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.4 | 212.5 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.2 | 134.8 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,520.5 | 1,708.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,417.0 | 3.82× faster |
| ones | 1,024 elements | 702.2 | 183.6 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,437.5 | 1,417.0 | 3.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.0 | 135.6 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,237.5 | 6,554.2 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 519.9 | 134.9 | 3.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 916.5 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,520.5 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.4 | 1,412.5 | 3.87× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 562.5 | 145.5 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.8 | 987.5 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,408.4 | 6,554.2 | 3.88× faster |
| isneginf | 1,024 elements | 1,136.2 | 292.1 | 3.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.8 | 128.4 | 3.89× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,487.5 | 1,408.4 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,575.0 | 6,562.5 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.5 | 3.90× faster |
| ravel multi index | 3 elements | 588.8 | 150.8 | 3.90× faster |
| stack | 3 elements | 1,242.7 | 317.7 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 287.5 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 245.8 | 3.92× faster |
| in-place mod | 1,024 elements | 1,959.0 | 500.0 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,084.0 | 1,042.0 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,583.3 | 402.0 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 333.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 1,562.5 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| expand dims | 3 elements | 920.0 | 232.1 | 3.96× faster |
| expand dims | 1,024 elements | 921.7 | 232.5 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.4 | 129.2 | 3.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,750.0 | 2,708.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.5 | 1,375.0 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.2 | 135.2 | 3.98× faster |
| Arguments: fromiter count | 512 Python integers | 6,120.8 | 1,537.5 | 3.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,792.0 | 2,708.0 | 3.99× faster |
| 3D vector addition | indexed row, tuple as left operand | 544.5 | 136.6 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 167.0 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.8 | 127.2 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.2 | 128.3 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 543.3 | 135.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.6 | 112.7 | 4.02× faster |
| around | 1,024 elements | 794.8 | 197.3 | 4.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 458.0 | 4.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 408.3 | 4.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 2,354.5 | 4.05× faster |
| round | 1,024 elements | 787.9 | 194.4 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,542.0 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 523.2 | 128.9 | 4.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 687.5 | 4.06× faster |
| broadcast shapes | 3 elements | 761.2 | 186.9 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 542.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 541.5 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.5 | 1,520.5 | 4.08× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.7 | 200.0 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.5 | 1,417.0 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 191.6 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 404.1 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,500.0 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 167.0 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 167.0 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 687.5 | 167.0 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 687.5 | 167.0 | 4.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 464.6 | 112.5 | 4.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,896.0 | 458.0 | 4.14× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,041.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 774.2 | 186.7 | 4.15× faster |
| fromiter | 1,024 elements | 11,809.2 | 2,840.2 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 541.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 250.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 468.8 | 112.5 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.0 | 128.6 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.8 | 122.5 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,391.7 | 333.4 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 833.5 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,607.1 | 4,687.1 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| argmax | 1,024 elements | 1,301.5 | 310.6 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 875.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,393.7 | 1,047.9 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.0 | 129.7 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 191.6 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.1 | 4.20× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.6 | 124.6 | 4.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,792.0 | 1,375.0 | 4.21× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 750.0 | 4.22× faster |
| integer divide | 3 elements, int64 | 541.4 | 128.2 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.3 | 127.9 | 4.22× faster |
| interp.unordered | 3 elements | 497.5 | 117.7 | 4.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 833.0 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 500.0 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,185.4 | 750.0 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.8 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 272.9 | 4.26× faster |
| integer true divide | 3 elements, int64 | 545.8 | 128.0 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,202.1 | 750.0 | 4.27× faster |
| Arguments: searchsorted right | 8 elements | 643.7 | 150.0 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.4 | 485.4 | 4.29× faster |
| ptp | 1,024 elements | 1,480.8 | 345.0 | 4.29× faster |
| interp | 3 elements | 496.5 | 115.6 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 19,847.9 | 4,614.2 | 4.30× faster |
| Array method: sum | 3 elements | 380.5 | 88.3 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,520.5 | 583.0 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,250.0 | 4.33× faster |
| Array method: mean | 1,024 elements | 1,365.2 | 315.0 | 4.33× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,160.5 | 958.3 | 4.34× faster |
| bincount | 1,024 elements | 1,550.0 | 356.9 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.4 | 466.7 | 4.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,250.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| identity | 2 × 2 | 912.7 | 208.3 | 4.38× faster |
| array split | 1,024 elements | 3,518.8 | 801.7 | 4.39× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,170.9 | 266.7 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,562.0 | 583.0 | 4.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,770.5 | 1,084.0 | 4.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 917.0 | 4.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 583.5 | 4.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.5 | 875.0 | 4.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,521.0 | 2,375.0 | 4.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 916.5 | 4.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 916.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.4 | 137.5 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 604.5 | 4.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 834.0 | 4.45× faster |
| 2D vector addition | existing row, tuple as right operand | 448.2 | 100.5 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.0 | 4.47× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 440.5 | 98.3 | 4.48× faster |
| integer operator.true divide | 3 elements, int64 | 541.1 | 120.7 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,941.7 | 1,095.8 | 4.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.6 | 98.6 | 4.52× faster |
| split | 1,024 elements | 3,870.0 | 855.4 | 4.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 709.0 | 4.52× faster |
| 2D vector addition | existing row, tuple as left operand | 448.7 | 99.1 | 4.53× faster |
| meshgrid | two 3-element vectors | 5,829.0 | 1,287.3 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.0 | 98.2 | 4.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 708.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| array split | 3 elements | 3,034.0 | 663.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.0 | 96.9 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| broadcast to | 1,024 elements | 1,389.6 | 303.1 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| broadcast to | 3 elements | 1,397.1 | 303.5 | 4.60× faster |
| indices | 32 × 32 | 2,047.5 | 444.4 | 4.61× faster |
| prod | 1,024 elements | 2,114.8 | 459.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,116.7 | 458.3 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 584.0 | 4.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 875.0 | 4.64× faster |
| 3D vector addition | existing row, tuple as left operand | 464.8 | 99.9 | 4.65× faster |
| 3D vector addition | existing row, tuple as right operand | 465.3 | 100.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 125.0 | 4.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 750.0 | 4.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.0 | 93.2 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| ones like | 1,024 elements | 853.7 | 182.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,562.5 | 545.8 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 287.5 | 4.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,938.0 | 625.0 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,233.3 | 475.0 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,800.0 | 1,445.9 | 4.70× faster |
| full | 3 elements | 474.2 | 100.8 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 959.0 | 4.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 875.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,535.5 | 325.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 458.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 458.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 625.0 | 4.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,854.1 | 1,025.0 | 4.74× faster |
| split | 3 elements | 3,397.3 | 717.3 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,666.5 | 562.5 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 445.8 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 464.9 | 97.9 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 462.6 | 97.4 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.8 | 98.8 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 291.5 | 4.79× faster |
| zeros like | 1,024 elements | 804.4 | 167.9 | 4.79× faster |
| full like | 3 elements | 577.9 | 120.4 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| where | 3 elements | 519.5 | 107.8 | 4.82× faster |
| matmul | 3 elements | 514.8 | 106.8 | 4.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,745.8 | 6,791.6 | 4.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 470.9 | 97.2 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,312.5 | 270.5 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 808.4 | 166.6 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.9 | 94.8 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 625.0 | 4.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.5 | 916.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.7 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.7 | 90.2 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 875.0 | 4.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 750.0 | 4.89× faster |
| flatnonzero | 1,024 elements | 2,644.0 | 540.8 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,062.5 | 625.0 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 625.0 | 4.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,063.0 | 625.0 | 4.90× faster |
| nonzero | 1,024 elements | 2,393.5 | 487.9 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,870.8 | 583.3 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.5 | 4.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 917.0 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,877.1 | 583.3 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 625.0 | 4.93× faster |
| repeat | 3 elements | 563.7 | 113.5 | 4.97× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.8 | 566.6 | 4.98× faster |
| sum | 1,024 elements | 1,044.2 | 209.6 | 4.98× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 833.0 | 167.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,917.0 | 583.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| remainder | 1,024 elements | 5,215.0 | 1,038.8 | 5.02× faster |
| amin | 1,024 elements | 913.0 | 181.7 | 5.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 770.5 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 462.4 | 91.9 | 5.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 542.0 | 5.04× faster |
| amax | 1,024 elements | 912.6 | 181.0 | 5.04× faster |
| mod | 1,024 elements | 5,239.6 | 1,038.9 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,917.0 | 1,958.0 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,683.3 | 5,845.9 | 5.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 541.5 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| rad2deg | 1,024 elements | 1,267.2 | 248.9 | 5.09× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 358.4 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.5 | 875.0 | 5.10× faster |
| std | 1,024 elements | 5,449.2 | 1,069.4 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,252.1 | 441.6 | 5.10× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.4 | 325.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 375.0 | 5.11× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 1,197.9 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.9 | 150.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| Array method: all | 3 elements | 652.4 | 126.4 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 120.8 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 875.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.0 | 417.0 | 5.19× faster |
| degrees | 1,024 elements | 1,270.0 | 244.5 | 5.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.6 | 856.2 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,279.2 | 5,795.8 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 1,917.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 270.5 | 5.23× faster |
| vecdot | 3 elements | 488.5 | 93.3 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,166.0 | 604.5 | 5.24× faster |
| clip | 1,024 elements | 1,876.4 | 357.9 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 301.0 | 57.2 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,500.0 | 283.3 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| integer operator.matmul | 3 elements, int64 | 503.7 | 94.8 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 562.5 | 5.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,020.5 | 5.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,847.9 | 1,462.5 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 541.0 | 5.39× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 131.2 | 5.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 325.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 583.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 542.0 | 5.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 541.5 | 5.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.0 | 625.0 | 5.47× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 137.5 | 5.49× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,792.0 | 5.49× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,510.5 | 275.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 542.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,514.5 | 275.0 | 5.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.5 | 541.0 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| random.randint | 1,024 elements | 8,484.2 | 1,533.8 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 625.0 | 5.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| linspace: dtype=float64 | 512 samples | 3,020.8 | 543.7 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,545.6 | 637.9 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,022.5 | 9,351.5 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.9 | 433.3 | 5.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 708.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 625.0 | 5.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,800.0 | 500.0 | 5.60× faster |
| Array method: any | 1,024 elements | 1,117.3 | 199.0 | 5.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,387.5 | 770.8 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| radians | 1,024 elements | 1,267.3 | 221.9 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 437.5 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 437.5 | 5.71× faster |
| deg2rad | 1,024 elements | 1,269.5 | 221.7 | 5.73× faster |
| Output reuse: amin | 512 × 3, float64 | 6,643.8 | 1,150.0 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 1,833.5 | 5.78× faster |
| tile | 1,024 elements | 1,870.8 | 322.9 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 417.0 | 5.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,012.5 | 1,208.4 | 5.80× faster |
| fabs | 1,024 elements | 1,263.7 | 217.5 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 250.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.2 | 202.0 | 5.84× faster |
| Array method: mean | 3 elements | 1,155.4 | 197.9 | 5.84× faster |
| argmin | 3 elements | 614.0 | 105.0 | 5.85× faster |
| argwhere | 1,024 elements | 3,732.6 | 637.8 | 5.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,145.8 | 366.6 | 5.85× faster |
| argmax | 3 elements | 613.3 | 104.6 | 5.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.5 | 667.0 | 5.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 541.0 | 5.93× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 569.6 | 95.2 | 5.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| operator.matmul | 3 elements | 506.5 | 84.4 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,206.2 | 366.7 | 6.02× faster |
| inner | 3 elements | 460.4 | 76.5 | 6.02× faster |
| unique: return index | 512 elements | 13,652.1 | 2,252.1 | 6.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,385.4 | 391.7 | 6.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,093.7 | 179.2 | 6.10× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 287.5 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 154.2 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,545.8 | 414.6 | 6.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| hstack | 3 elements | 836.3 | 135.4 | 6.18× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,345.9 | 541.7 | 6.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,125.0 | 667.0 | 6.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 417.0 | 6.19× faster |
| around | 3 elements | 614.8 | 99.2 | 6.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,216.7 | 195.8 | 6.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 458.0 | 6.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 738.1 | 116.3 | 6.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,139.5 | 179.2 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.5 | 6.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 541.0 | 6.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,356.3 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| linspace: dtype=int64 | 512 samples | 3,783.4 | 587.5 | 6.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.5 | 6.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,645.8 | 254.1 | 6.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,729.5 | 416.5 | 6.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| mean | 1,024 elements | 1,571.7 | 238.5 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 362.6 | 54.9 | 6.60× faster |
| dot | 3 elements | 362.9 | 54.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 845.9 | 6.62× faster |
| ones | 3 elements | 538.1 | 81.2 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,042.0 | 459.0 | 6.63× faster |
| unique: return index | 8 elements | 2,624.9 | 395.8 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 458.0 | 6.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 361.9 | 54.2 | 6.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 792.0 | 6.71× faster |
| diagflat | 32 elements | 2,553.1 | 379.6 | 6.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.6 | 150.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| ones like | 3 elements | 685.8 | 100.8 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 137.5 | 6.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 170.9 | 6.83× faster |
| linspace: dtype=bool | 512 samples | 3,381.2 | 493.8 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,191.6 | 2,945.8 | 6.85× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.1 | 179.2 | 6.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.6 | 654.2 | 6.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.1 | 170.8 | 6.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,479.0 | 792.0 | 6.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.3 | 133.3 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,209.0 | 458.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 416.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,793.8 | 1,812.5 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 250.0 | 7.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 291.5 | 7.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,152.1 | 304.1 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.5 | 7.10× faster |
| squared length | 3 elements | 380.8 | 53.6 | 7.10× faster |
| 3D vector squared length | pre-existing rows | 381.8 | 53.7 | 7.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,431.3 | 1,745.8 | 7.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,489.6 | 1,750.0 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,468.8 | 345.9 | 7.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,270.5 | 458.0 | 7.14× faster |
| round | 3 elements | 602.4 | 84.3 | 7.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 500.0 | 7.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 341.6 | 7.17× faster |
| 2D vector squared length | pre-existing rows | 381.1 | 53.1 | 7.18× faster |
| isclose | 1,024 elements | 9,790.2 | 1,362.9 | 7.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| argmin | 1,024 elements | 1,296.9 | 180.2 | 7.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,820.9 | 391.6 | 7.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| linspace: dtype=float64 | 8 samples | 2,575.0 | 354.1 | 7.27× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,729.5 | 1,604.5 | 7.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,792.0 | 792.0 | 7.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 375.0 | 7.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,146.3 | 156.0 | 7.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.0 | 209.0 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| linspace: dtype=int64 | 8 samples | 2,985.4 | 404.2 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 270.5 | 7.39× faster |
| cumsum | 3 elements | 831.9 | 112.3 | 7.41× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,056.2 | 6,745.9 | 7.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,500.0 | 200.0 | 7.50× faster |
| outer | 3 elements | 1,056.9 | 140.8 | 7.51× faster |
| allclose | 1,024 elements | 10,725.6 | 1,426.3 | 7.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 458.0 | 7.55× faster |
| isposinf | 1,024 elements | 1,457.5 | 191.5 | 7.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 229.5 | 7.63× faster |
| ptp | 3 elements | 1,300.2 | 170.2 | 7.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.0 | 604.5 | 7.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 417.0 | 7.70× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.4 | 195.8 | 7.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,958.3 | 2,693.8 | 7.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 417.0 | 7.79× faster |
| nansum | 1,024 elements, finite/NaN | 4,091.7 | 523.1 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 104.1 | 7.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 120.9 | 7.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,127.1 | 141.7 | 7.95× faster |
| random.uniform | 3 elements | 1,061.9 | 133.5 | 7.95× faster |
| linspace: retstep=True | 512 samples | 2,820.9 | 354.1 | 7.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 962.5 | 120.8 | 7.97× faster |
| 3D vector squared distance | pre-existing rows | 622.3 | 78.1 | 7.97× faster |
| Arguments: interp period | 8 elements | 5,445.8 | 683.3 | 7.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,666.5 | 458.0 | 8.01× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 325.0 | 8.08× faster |
| linspace: dtype=bool | 8 samples | 2,760.4 | 341.6 | 8.08× faster |
| squared distance | 3 elements | 624.7 | 77.3 | 8.08× faster |
| outer | 1,024 elements | 8,497.3 | 1,048.8 | 8.10× faster |
| zeros like | 3 elements | 642.6 | 78.6 | 8.18× faster |
| 2D vector squared distance | pre-existing rows | 620.4 | 75.3 | 8.24× faster |
| cumprod | 3 elements | 803.5 | 97.3 | 8.26× faster |
| cross | 1,024 × 3 | 14,869.6 | 1,798.3 | 8.27× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,620.8 | 195.8 | 8.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,625.0 | 195.8 | 8.30× faster |
| prod | 3 elements | 834.6 | 100.2 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,166.6 | 500.0 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| isneginf | 3 elements | 804.4 | 96.5 | 8.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.8 | 145.9 | 8.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,420.8 | 645.8 | 8.39× faster |
| indices | 2 × 2 | 1,492.3 | 177.1 | 8.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.6 | 129.2 | 8.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,625.5 | 1,375.0 | 8.45× faster |
| diagflat | 3 elements | 2,227.7 | 262.9 | 8.47× faster |
| linspace: retstep=True | 8 samples | 2,414.5 | 283.4 | 8.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 375.0 | 8.55× faster |
| linspace: endpoint=False | 8 samples | 2,214.6 | 258.3 | 8.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 167.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 479.5 | 8.69× faster |
| any | 3 elements | 1,074.0 | 123.3 | 8.71× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,833.5 | 667.0 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,879.2 | 441.7 | 8.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 3D vector distance | pre-existing rows | 953.1 | 104.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| distance | 3 elements | 953.8 | 103.8 | 9.19× faster |
| interp.periodic | 3 elements | 5,232.1 | 561.9 | 9.31× faster |
| linspace | 1,024 elements | 2,976.4 | 319.1 | 9.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,364.6 | 358.3 | 9.39× faster |
| 2D vector distance | pre-existing rows | 957.8 | 101.5 | 9.44× faster |
| amax | 3 elements | 820.7 | 86.4 | 9.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,187.5 | 125.0 | 9.50× faster |
| sum | 3 elements | 848.2 | 88.9 | 9.54× faster |
| amin | 3 elements | 819.3 | 85.5 | 9.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,158.3 | 225.0 | 9.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,145.9 | 220.9 | 9.71× faster |
| clip | 3 elements | 1,149.4 | 117.9 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 167.0 | 9.98× faster |
| roll | 1,024 elements | 3,475.4 | 345.8 | 10.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 604.5 | 10.13× faster |
| Output reuse: mean | 8 × 3, float64 | 2,079.2 | 204.2 | 10.18× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,047.9 | 102.1 | 10.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.5 | 584.0 | 10.42× faster |
| isposinf | 3 elements | 1,009.4 | 96.3 | 10.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 584.0 | 10.49× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,814.5 | 170.9 | 10.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,654.2 | 154.2 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,260.5 | 675.0 | 10.76× faster |
| linalg.norm | 3 elements | 671.2 | 62.0 | 10.83× faster |
| 3D vector length (norm) | pre-existing rows | 675.7 | 62.0 | 10.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 584.0 | 10.99× faster |
| 2D vector length (norm) | pre-existing rows | 673.9 | 61.0 | 11.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 584.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 583.0 | 11.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,562.0 | 584.0 | 11.24× faster |
| mean | 3 elements | 1,362.1 | 121.0 | 11.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,090.4 | 181.9 | 11.49× faster |
| interp | 1,024 elements | 4,849.0 | 417.5 | 11.61× faster |
| all | 3 elements | 1,070.8 | 91.2 | 11.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,543.7 | 1,225.0 | 11.87× faster |
| random.randint | 3 elements | 2,210.6 | 185.6 | 11.91× faster |
| any | 1,024 elements | 1,464.2 | 122.9 | 11.91× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,791.0 | 458.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,545.8 | 200.0 | 12.73× faster |
| unique: return counts | 8 elements | 4,462.5 | 350.0 | 12.75× faster |
| roll | 3 elements | 3,250.8 | 250.6 | 12.97× faster |
| Output reuse: var | 8 × 3, float64 | 5,054.1 | 389.6 | 12.97× faster |
| linalg.det | 3 × 3 | 1,437.6 | 110.5 | 13.01× faster |
| determinant | 3 × 3 | 1,439.5 | 110.6 | 13.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,725.0 | 2,331.2 | 13.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.0 | 437.5 | 13.24× faster |
| Output reuse: std | 8 × 3, float64 | 5,337.5 | 400.0 | 13.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,145.5 | 458.0 | 13.42× faster |
| linspace | 3 elements | 2,265.4 | 168.5 | 13.44× faster |
| argwhere | 3 elements | 1,248.5 | 92.6 | 13.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,725.0 | 566.6 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| tile | 3 elements | 1,614.8 | 117.1 | 13.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,306.3 | 2,260.5 | 13.85× faster |
| Arguments: unique equal nan | 8 elements | 4,333.3 | 312.5 | 13.87× faster |
| normalize | 3 elements | 1,075.1 | 77.2 | 13.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.0 | 14.22× faster |
| 3D vector normalization | pre-existing rows | 1,110.2 | 77.2 | 14.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,864.5 | 129.2 | 14.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,720.8 | 2,327.0 | 14.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,310.4 | 1,879.1 | 14.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,370.9 | 1,875.0 | 14.60× faster |
| 2D vector normalization | pre-existing rows | 1,109.9 | 75.5 | 14.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 417.0 | 14.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.0 | 417.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 333.0 | 15.02× faster |
| Arguments: unique options | 8 elements | 7,566.6 | 495.8 | 15.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,104.0 | 333.0 | 15.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,443.8 | 1,852.1 | 15.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,541.6 | 1,850.0 | 15.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,791.7 | 439.6 | 15.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,750.0 | 812.5 | 15.69× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,177.1 | 327.0 | 15.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,325.0 | 145.8 | 15.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,095.9 | 316.7 | 16.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.5 | 333.0 | 16.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,416.5 | 333.0 | 16.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,262.5 | 1,612.5 | 16.29× faster |
| Array protocol: contains | 3 int64 elements | 951.3 | 58.2 | 16.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,379.1 | 1,608.4 | 16.40× faster |
| nanmin | 3 elements, finite/NaN | 1,522.9 | 92.7 | 16.43× faster |
| nanmax | 3 elements, finite/NaN | 1,517.7 | 92.1 | 16.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 208.0 | 16.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,393.8 | 1,587.5 | 16.63× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,345.8 | 1,643.5 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,081.3 | 304.2 | 16.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,562.5 | 333.0 | 16.70× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.5 | 333.0 | 16.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,039.6 | 1,591.6 | 16.99× faster |
| random.seed | seed value | 1,516.9 | 87.9 | 17.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,510.4 | 318.7 | 17.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.5 | 333.0 | 17.39× faster |
| Arguments: std correction | 8 × 3, float64 | 5,441.7 | 304.2 | 17.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,425.0 | 300.0 | 18.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,370.9 | 695.9 | 19.21× faster |
| unique | 3 elements | 3,833.0 | 188.8 | 20.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,452.1 | 2,304.1 | 22.33× faster |
| unique | 1,024 elements | 13,544.2 | 524.2 | 25.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,812.5 | 595.8 | 26.54× faster |
| std | 3 elements | 4,666.7 | 174.8 | 26.70× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,163.5 | 1,291.9 | 28.77× faster |
| unique: axis=0, return index | 8 × 2 | 12,898.0 | 441.7 | 29.20× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,947.9 | 608.4 | 29.50× faster |
| unique: axis=0, return counts | 512 × 2 | 127,481.2 | 3,950.0 | 32.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,260.4 | 5,422.9 | 32.69× faster |
| unique: axis=0, return counts | 8 × 2 | 14,587.5 | 445.9 | 32.71× faster |
| isclose | 3 elements | 7,374.2 | 216.0 | 34.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,000.0 | 4,010.4 | 35.66× faster |
| unique: axis=0, return index | 512 × 2 | 135,802.1 | 3,429.2 | 39.60× faster |
| allclose | 3 elements | 8,356.3 | 125.4 | 66.64× faster |
| cross | 3 elements | 9,510.3 | 81.3 | 116.98× faster |
| 3D vector cross product | pre-existing rows | 9,543.3 | 81.4 | 117.24× faster |
| Array protocol: repr | 3 int64 elements | 9,960.6 | 81.8 | 121.77× faster |
| coplanar | 4 points | 11,657.1 | 48.3 | 241.35× faster |
| coplanar | 1,024 points | 696,681.9 | 1,081.9 | 643.94× faster |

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

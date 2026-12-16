# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.82× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,749.4 | 2,834.8 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.6 | 4,025.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 58.8 | 59.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| ascontiguousarray | 3 elements | 59.0 | 59.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.1 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,839.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.6 | 202.6 | 1.04× faster |
| Array method: reshape | 1,024 elements | 144.3 | 137.1 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 208.6 | 191.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.7 | 101.4 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,708.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,053.7 | 10,871.2 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,854.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,516.0 | 46,759.4 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,196.7 | 58,310.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,627.3 | 51,276.9 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.2 | 1,075.9 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.5 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,500.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,970.6 | 38,606.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 148.3 | 126.9 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 6,645.5 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 18,833.0 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 18,625.0 | 1.19× faster |
| Array method: transpose | 3 elements | 150.8 | 126.2 | 1.19× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,729.1 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,281.3 | 5,137.5 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.4 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,263.5 | 5,859.8 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 168.1 | 135.0 | 1.25× faster |
| Array method: reshape | 3 elements | 144.3 | 115.3 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.2 | 5,362.5 | 1.26× faster |
| Array method: ravel | 3 elements | 97.8 | 77.2 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.8 | 77.2 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 103.8 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.0 | 7,395.5 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 575.0 | 1.33× faster |
| zeros | 1,024 elements | 234.8 | 177.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,337.5 | 11,341.7 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,331.3 | 11,312.5 | 1.36× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.9 | 2,775.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,593.7 | 11,420.8 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,475.6 | 1,079.2 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,667.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,020.5 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,792.0 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 7,479.5 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,791.5 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 7,250.0 | 1.39× faster |
| float64 | scalar 3 | 87.1 | 62.3 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.3 | 61.5 | 1.40× faster |
| Output reuse: sin | 512 × 3, float64 | 3,772.9 | 2,666.7 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 792.0 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 375.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,917.0 | 6,166.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,167.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 6,166.0 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 806.2 | 554.2 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,166.0 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 216.7 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,045.6 | 1,397.9 | 1.46× faster |
| log | 1,024 elements | 3,185.2 | 2,171.7 | 1.47× faster |
| Output reuse: log | 512 × 3, float64 | 4,710.4 | 3,210.4 | 1.47× faster |
| divide | 1,024 elements | 487.2 | 331.7 | 1.47× faster |
| true divide | 1,024 elements | 487.7 | 331.5 | 1.47× faster |
| nvarray | 1,024 elements | 235.9 | 160.3 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.5 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.6 | 214.5 | 1.48× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 395.5 | 1.48× faster |
| atleast 1d | 1,024 elements | 159.2 | 107.7 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 138.5 | 93.5 | 1.48× faster |
| atleast 1d | 3 elements | 159.6 | 107.5 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.1 | 558.3 | 1.49× faster |
| frombuffer.writable | 3 elements | 139.0 | 93.5 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,610.2 | 1,079.6 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,603.0 | 1,074.5 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 8,208.0 | 1.50× faster |
| logical xor | 1,024 elements | 969.0 | 643.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,737.5 | 2,475.0 | 1.51× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 179.2 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 8,375.0 | 1.52× faster |
| sqrt | 1,024 elements | 596.0 | 392.3 | 1.52× faster |
| flip | 1,024 elements | 270.0 | 177.5 | 1.52× faster |
| cos | 1,024 elements | 2,847.5 | 1,871.3 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,114.6 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 891.7 | 1.53× faster |
| flip | 3 elements | 269.2 | 175.4 | 1.53× faster |
| repeat | 1,024 elements | 1,263.3 | 823.1 | 1.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,875.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| sin | 1,024 elements | 2,768.9 | 1,797.6 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.9 | 208.3 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 7,666.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 204.1 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| log2 | 1,024 elements | 3,301.9 | 2,116.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.5 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 220.8 | 1.57× faster |
| iterable | 1,024 elements | 92.9 | 59.2 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,958.0 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,104.5 | 1,333.0 | 1.58× faster |
| iterable | 3 elements | 93.3 | 59.0 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 279.2 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 316.6 | 200.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,167.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,167.0 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 195.9 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 647.9 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.5 | 416.0 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 902.0 | 562.5 | 1.60× faster |
| maximum | 1,024 elements | 498.1 | 309.5 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,083.5 | 1.62× faster |
| empty | 1,024 elements | 145.8 | 90.2 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,212.5 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,189.5 | 733.4 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,354.0 | 1.63× faster |
| sqrt out | 512 elements | 420.9 | 258.4 | 1.63× faster |
| pow | 3 elements | 273.7 | 168.0 | 1.63× faster |
| power | 3 elements | 273.8 | 168.0 | 1.63× faster |
| isnan | 1,024 elements | 382.7 | 234.4 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 6,334.0 | 1.63× faster |
| isinf | 1,024 elements | 382.5 | 233.7 | 1.64× faster |
| minimum | 1,024 elements | 498.6 | 304.5 | 1.64× faster |
| log10 | 1,024 elements | 3,574.8 | 2,180.8 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.1 | 2,762.5 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| var | 1,024 elements | 5,039.4 | 3,064.8 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 266.7 | 1.66× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.2 | 2,841.7 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,091.7 | 1,260.4 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 1,923.8 | 1,154.3 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 342.4 | 205.1 | 1.67× faster |
| expm1 | 1,024 elements | 3,231.5 | 1,932.7 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 6,208.0 | 1.68× faster |
| sinh | 1,024 elements | 3,497.1 | 2,083.3 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 1,041.0 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 262.5 | 1.68× faster |
| empty | 3 elements | 120.0 | 71.3 | 1.68× faster |
| frombuffer | 1,024 elements | 156.7 | 93.1 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 254.2 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 6,166.0 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 204.2 | 1.69× faster |
| array | 3 elements | 225.3 | 132.8 | 1.70× faster |
| Array method: copy | 1,024 elements | 341.6 | 201.3 | 1.70× faster |
| ndim | 1,024 elements | 120.2 | 70.8 | 1.70× faster |
| frombuffer | 3 elements | 156.9 | 92.1 | 1.70× faster |
| trunc | 3 elements | 235.6 | 137.9 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 262.5 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.2 | 1.72× faster |
| var | 3 elements | 4,398.3 | 2,544.4 | 1.73× faster |
| zeros | 3 elements | 129.9 | 75.1 | 1.73× faster |
| trunc | 1,024 elements | 406.0 | 234.6 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 250.0 | 1.73× faster |
| nvarray | 3 elements | 129.5 | 74.2 | 1.75× faster |
| arccos | 1,024 elements | 4,176.2 | 2,383.7 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,550.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,625.0 | 1.75× faster |
| logical not | 1,024 elements | 630.7 | 358.6 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 245.8 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 370.9 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,604.5 | 2,604.5 | 1.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 658.3 | 370.9 | 1.77× faster |
| around.decimals | 1,024 elements | 1,932.5 | 1,088.7 | 1.78× faster |
| round.decimals | 1,024 elements | 1,940.2 | 1,092.5 | 1.78× faster |
| sin out | 512 elements | 1,773.0 | 997.9 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 662.5 | 370.9 | 1.79× faster |
| where(condition): 1d | 8 elements | 260.5 | 145.8 | 1.79× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.9 | 3,266.7 | 1.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,491.7 | 3,066.7 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 320.9 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,208.0 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 245.8 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 208.3 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,029.2 | 5,570.8 | 1.80× faster |
| Array method: flatten | 3 elements | 173.7 | 96.4 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,770.5 | 979.5 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 679.1 | 375.0 | 1.81× faster |
| arctan | 1,024 elements | 3,984.4 | 2,194.6 | 1.82× faster |
| isfinite | 1,024 elements | 370.0 | 203.5 | 1.82× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 458.0 | 1.82× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 458.0 | 1.82× faster |
| concatenate | 1,024 elements | 682.3 | 374.2 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| add | 1,024 elements | 460.9 | 252.1 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 741.7 | 404.1 | 1.84× faster |
| Array method: copy | 3 elements | 170.6 | 92.5 | 1.84× faster |
| fmax | 1,024 elements | 506.2 | 274.4 | 1.84× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 445.0 | 240.7 | 1.85× faster |
| diagonal | 32 × 32 | 405.0 | 219.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.4 | 166.7 | 1.85× faster |
| diagonal | 1 × 3 | 404.4 | 218.5 | 1.85× faster |
| fmin | 1,024 elements | 506.9 | 273.5 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,226.5 | 1,721.2 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 937.5 | 500.0 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 437.5 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,167.0 | 1.88× faster |
| remainder | 3 elements | 271.4 | 144.5 | 1.88× faster |
| mod | 3 elements | 271.6 | 144.6 | 1.88× faster |
| subtract | 1,024 elements | 456.6 | 242.7 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 320.9 | 1.88× faster |
| sin out | 8 elements | 266.7 | 141.6 | 1.88× faster |
| multiply | 1,024 elements | 458.8 | 243.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,167.0 | 1.89× faster |
| operator.right shift | 1,024 elements | 503.3 | 265.2 | 1.90× faster |
| rint | 1,024 elements | 393.1 | 207.1 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 437.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,604.5 | 2,416.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 6,917.0 | 1.91× faster |
| square | 1,024 elements | 397.3 | 207.9 | 1.91× faster |
| tan | 1,024 elements | 3,558.5 | 1,861.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,375.0 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,479.2 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 500.0 | 1.92× faster |
| fromiter | 3 elements | 347.9 | 181.2 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 158.3 | 1.92× faster |
| right shift | 1,024 elements | 495.3 | 257.8 | 1.92× faster |
| fmin.different | 1,024 elements | 482.5 | 250.8 | 1.92× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 291.6 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.8 | 800.0 | 1.93× faster |
| bincount | 3 elements | 230.0 | 119.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 304.0 | 156.9 | 1.94× faster |
| size | 1,024 elements | 144.4 | 74.4 | 1.94× faster |
| atleast 2d | 3 elements | 304.2 | 156.7 | 1.94× faster |
| log1p | 1,024 elements | 4,581.7 | 2,358.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,125.0 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.3 | 236.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.1 | 431.1 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 439.6 | 225.0 | 1.95× faster |
| empty like | 3 elements | 179.4 | 91.7 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 291.7 | 1.96× faster |
| bitwise or | 1,024 elements | 452.4 | 231.1 | 1.96× faster |
| operator.left shift | 1,024 elements | 479.2 | 244.7 | 1.96× faster |
| left shift | 1,024 elements | 465.4 | 237.5 | 1.96× faster |
| bitwise and | 1,024 elements | 453.2 | 231.0 | 1.96× faster |
| fabs | 3 elements | 230.2 | 117.3 | 1.96× faster |
| size | 3 elements | 145.4 | 74.0 | 1.96× faster |
| bitwise xor | 1,024 elements | 456.1 | 231.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.0 | 1,125.0 | 1.98× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.2 | 129.2 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 725.7 | 365.8 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 166.7 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 416.5 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| where(condition): 2d | 512 × 2 | 4,429.1 | 2,204.2 | 2.01× faster |
| arcsinh | 3 elements | 250.6 | 124.4 | 2.01× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.1 | 237.5 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 479.2 | 237.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.0 | 228.2 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,459.0 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,239.7 | 1,104.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 1,458.0 | 2.03× faster |
| signbit | 1,024 elements | 351.7 | 172.9 | 2.03× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 483.3 | 237.5 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,224.7 | 1,093.2 | 2.04× faster |
| fmax | 3 elements | 268.1 | 131.5 | 2.04× faster |
| negative | 1,024 elements | 410.3 | 201.2 | 2.04× faster |
| fmin | 3 elements | 267.3 | 131.0 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 204.1 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| add | 3 elements | 262.0 | 128.3 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,615.8 | 790.4 | 2.04× faster |
| integer operator.multiply | 1,024 elements, int64 | 736.0 | 359.9 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,614.4 | 789.2 | 2.05× faster |
| rad2deg | 3 elements | 227.1 | 111.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.0 | 226.2 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,459.0 | 2.06× faster |
| copy | 1,024 elements | 449.2 | 218.3 | 2.06× faster |
| degrees | 3 elements | 229.7 | 111.6 | 2.06× faster |
| operator.xor | 1,024 elements | 468.4 | 227.0 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| radians | 3 elements | 227.3 | 109.7 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 430.8 | 207.7 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 430.9 | 207.7 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| absolute | 1,024 elements | 410.4 | 197.6 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| integer less | 1,024 elements, int64 | 431.6 | 207.6 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 433.9 | 208.7 | 2.08× faster |
| subtract | 3 elements | 256.7 | 123.4 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 407.6 | 195.9 | 2.08× faster |
| pow | 1,024 elements | 7,680.0 | 3,690.8 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 409.3 | 196.6 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 500.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| power | 1,024 elements | 7,680.8 | 3,687.1 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,459.0 | 2.08× faster |
| multiply | 3 elements | 259.2 | 124.3 | 2.09× faster |
| arcsin | 3 elements | 239.4 | 114.8 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 554.2 | 264.6 | 2.09× faster |
| reshape | 1,024 elements | 404.8 | 193.1 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 435.4 | 207.6 | 2.10× faster |
| deg2rad | 3 elements | 230.3 | 109.8 | 2.10× faster |
| arctan2 | 1,024 elements | 6,829.4 | 3,255.5 | 2.10× faster |
| square | 3 elements | 230.2 | 109.6 | 2.10× faster |
| divmod | 1,024 elements | 5,250.1 | 2,499.5 | 2.10× faster |
| integer positive | 1,024 elements, int64 | 409.8 | 195.1 | 2.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.8 | 200.0 | 2.10× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 959.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 439.6 | 208.2 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.8 | 107.6 | 2.12× faster |
| abs | 1,024 elements | 415.4 | 196.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| floor divide | 3 elements | 270.8 | 127.5 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| Array method: astype | 3 elements | 212.1 | 99.6 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,208.3 | 1,975.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.5 | 2,208.5 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 312.5 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 281.2 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,870.9 | 7,906.2 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 462.8 | 216.3 | 2.14× faster |
| log1p | 3 elements | 240.0 | 111.9 | 2.14× faster |
| logical xor | 3 elements | 259.2 | 120.7 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 445.9 | 207.2 | 2.15× faster |
| arange | 1,024 elements | 425.5 | 197.6 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 162.5 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.6 | 207.3 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 446.4 | 207.2 | 2.15× faster |
| integer add | 1,024 elements, int64 | 451.9 | 209.7 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,584.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,854.5 | 2,250.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 839.6 | 2.16× faster |
| log2 | 3 elements | 237.9 | 110.2 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.5 | 207.5 | 2.16× faster |
| bitwise invert | 1,024 elements | 406.3 | 187.9 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 448.7 | 207.5 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 125.0 | 2.16× faster |
| log10 | 3 elements | 239.8 | 110.8 | 2.16× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 277.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 348.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| bitwise not | 1,024 elements | 407.2 | 187.7 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.1 | 243.8 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,333.0 | 2.17× faster |
| logical or | 3 elements | 262.0 | 120.6 | 2.17× faster |
| sinh | 3 elements | 239.0 | 110.0 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 389.6 | 179.2 | 2.17× faster |
| expm1 | 3 elements | 237.5 | 109.2 | 2.17× faster |
| arctan | 3 elements | 241.2 | 110.6 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 5,250.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer operator.positive | 1,024 elements, int64 | 412.9 | 189.1 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| invert | 1,024 elements | 409.8 | 187.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,334.0 | 2.19× faster |
| sign | 1,024 elements | 976.0 | 446.4 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 791.0 | 2.19× faster |
| concatenate | 3 elements | 381.5 | 174.2 | 2.19× faster |
| rint | 3 elements | 226.7 | 103.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,250.0 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| log | 3 elements | 234.2 | 106.9 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.9 | 208.1 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 916.5 | 416.0 | 2.20× faster |
| integer add | 3 elements, int64 | 253.9 | 115.2 | 2.20× faster |
| ceil | 1,024 elements | 412.3 | 187.0 | 2.20× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,164.6 | 9,143.7 | 2.21× faster |
| exp | 3 elements | 236.2 | 107.1 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.0 | 127.3 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,395.5 | 4,250.0 | 2.21× faster |
| integer minimum | 1,024 elements, int64 | 507.0 | 229.0 | 2.21× faster |
| fmin.different | 3 elements | 243.1 | 109.8 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 116.6 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.0 | 4,417.0 | 2.22× faster |
| 2D vector addition | pre-existing rows | 274.5 | 123.8 | 2.22× faster |
| integer negative | 1,024 elements, int64 | 429.9 | 193.8 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 187.5 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 2,983.1 | 1,343.8 | 2.22× faster |
| integer maximum | 1,024 elements, int64 | 506.7 | 228.2 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.5 | 4,250.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 4,416.5 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.3 | 408.3 | 2.22× faster |
| Array method: max | 1,024 elements | 471.2 | 211.8 | 2.22× faster |
| Array method: min | 1,024 elements | 471.9 | 212.1 | 2.22× faster |
| 3D vector addition | pre-existing rows | 275.8 | 123.4 | 2.24× faster |
| random.rand | 1,024 elements | 3,775.6 | 1,686.0 | 2.24× faster |
| floor | 1,024 elements | 429.6 | 191.8 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,292.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.0 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,208.5 | 2.26× faster |
| true divide | 3 elements | 252.7 | 112.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| 3D vector subtraction | pre-existing rows | 270.8 | 119.7 | 2.26× faster |
| divide | 3 elements | 253.2 | 111.9 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,791.0 | 5,208.5 | 2.26× faster |
| Array method: all | 1,024 elements | 1,061.0 | 468.2 | 2.27× faster |
| logical and | 1,024 elements | 1,055.5 | 465.3 | 2.27× faster |
| integer operator.absolute | 1,024 elements, int64 | 418.9 | 184.6 | 2.27× faster |
| shape | 3 elements | 134.8 | 59.4 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| shape | 1,024 elements | 134.6 | 59.2 | 2.27× faster |
| 2D vector subtraction | pre-existing rows | 270.2 | 118.8 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 750.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,396.0 | 5,000.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| empty like | 1,024 elements | 206.7 | 90.6 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,945.9 | 5,658.3 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.5 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,541.0 | 5,041.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,507.3 | 1,968.5 | 2.29× faster |
| 3D vector component-wise multiplication | pre-existing rows | 274.8 | 120.0 | 2.29× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.8 | 118.9 | 2.30× faster |
| signbit | 3 elements | 225.6 | 97.9 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 415.7 | 180.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,208.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,208.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 395.5 | 2.32× faster |
| isnan | 3 elements | 233.1 | 100.6 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,041.0 | 2.32× faster |
| integer operator.negative | 1,024 elements, int64 | 430.5 | 185.3 | 2.32× faster |
| vstack | 1,024 elements | 1,448.3 | 622.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,791.5 | 2.33× faster |
| integer multiply | 3 elements, int64 | 254.5 | 109.4 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,580.2 | 678.8 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,581.9 | 678.7 | 2.33× faster |
| isfinite | 3 elements | 233.1 | 100.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.4 | 2,893.8 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 292.0 | 125.0 | 2.34× faster |
| integer subtract | 3 elements, int64 | 253.3 | 108.3 | 2.34× faster |
| isinf | 3 elements | 233.1 | 99.6 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.5 | 5,042.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,833.5 | 5,041.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 354.5 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,000.0 | 5,529.2 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,945.8 | 5,504.1 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,491.6 | 5,718.7 | 2.36× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 104.2 | 2.36× faster |
| copy | 3 elements | 281.0 | 119.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,584.8 | 670.6 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,100.0 | 5,541.6 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 334.0 | 2.37× faster |
| arctan2 | 3 elements | 268.0 | 113.1 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.5 | 4,833.0 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| operator.divmod | 3 elements | 608.0 | 255.8 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,499.5 | 4,834.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.5 | 2.38× faster |
| integer power | 3 elements, int64 | 254.2 | 106.3 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| integer pow | 3 elements, int64 | 254.5 | 106.1 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| interp.periodic | 1,024 elements | 21,695.6 | 9,038.1 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.3 | 429.2 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,979.5 | 3,729.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,167.0 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.3 | 520.9 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.5 | 3,708.0 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,477.1 | 5,562.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,958.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,225.0 | 916.7 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| reshape | 3 elements | 415.8 | 171.0 | 2.43× faster |
| right shift | 3 elements | 257.3 | 105.8 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,562.5 | 5,575.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,541.5 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 333.5 | 2.44× faster |
| left shift | 3 elements | 259.5 | 106.5 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,381.3 | 566.7 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,425.0 | 5,504.2 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.2 | 104.1 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 104.1 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| normalize | 1,024 elements | 1,475.9 | 604.2 | 2.44× faster |
| integer divmod | 3 elements, int64 | 603.9 | 246.9 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,833.0 | 4,833.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.4 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 269.5 | 109.3 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,354.0 | 4,604.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.5 | 3,520.5 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| transpose | 1 × 3 | 237.7 | 96.3 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,416.5 | 4,625.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.9 | 241.7 | 2.47× faster |
| sin | 3 elements | 232.5 | 93.9 | 2.48× faster |
| transpose | 16 × 64 | 239.0 | 96.5 | 2.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 4,791.5 | 2.48× faster |
| tan | 3 elements | 233.5 | 94.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,916.0 | 2.48× faster |
| arccos | 3 elements | 235.7 | 95.0 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 250.0 | 2.48× faster |
| count nonzero | 3 elements | 166.9 | 67.1 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 2,375.0 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,441.7 | 3,787.5 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| cos | 3 elements | 233.2 | 93.5 | 2.49× faster |
| unravel index | 3 elements | 460.8 | 184.6 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| nonzero | 3 elements | 335.0 | 134.0 | 2.50× faster |
| hypot | 3 elements | 259.3 | 103.7 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| column stack | 1,024 elements | 1,836.7 | 734.2 | 2.50× faster |
| squared distance | 1,024 elements | 976.1 | 387.7 | 2.52× faster |
| logical not | 3 elements | 232.7 | 92.4 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,235.4 | 887.5 | 2.52× faster |
| unique: return counts | 512 elements | 7,539.6 | 2,983.3 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 254.3 | 100.4 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 312.5 | 2.53× faster |
| sign | 3 elements | 233.8 | 92.0 | 2.54× faster |
| integer mod | 3 elements, int64 | 254.1 | 99.9 | 2.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,947.9 | 2,729.2 | 2.55× faster |
| integer remainder | 3 elements, int64 | 254.6 | 100.0 | 2.55× faster |
| integer negative | 3 elements, int64 | 229.6 | 89.9 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 266.6 | 104.2 | 2.56× faster |
| positive | 3 elements | 231.0 | 90.2 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,089.5 | 425.0 | 2.56× faster |
| bitwise and | 3 elements | 255.3 | 99.5 | 2.57× faster |
| bitwise not | 3 elements | 231.8 | 90.3 | 2.57× faster |
| logical and | 3 elements | 262.2 | 102.1 | 2.57× faster |
| integer positive | 3 elements, int64 | 231.9 | 90.3 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| invert | 3 elements | 232.5 | 90.5 | 2.57× faster |
| bitwise invert | 3 elements | 232.3 | 90.4 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,459.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 266.1 | 103.3 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 158.4 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| integer operator.multiply | 3 elements, int64 | 271.1 | 105.1 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,479.2 | 572.9 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,791.0 | 2.58× faster |
| bitwise or | 3 elements | 257.0 | 99.5 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 679.2 | 262.5 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 263.9 | 101.9 | 2.59× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.5 | 91.7 | 2.59× faster |
| integer absolute | 3 elements, int64 | 231.2 | 89.2 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| bitwise xor | 3 elements | 258.6 | 99.6 | 2.60× faster |
| isscalar | 3 elements | 471.7 | 181.5 | 2.60× faster |
| integer abs | 3 elements, int64 | 231.4 | 89.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,792.0 | 2.60× faster |
| copysign | 3 elements | 258.8 | 99.2 | 2.61× faster |
| isscalar | 1,024 elements | 471.9 | 180.8 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 156.3 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| result type | 3 elements | 134.3 | 51.2 | 2.62× faster |
| searchsorted | 1,024 elements | 7,979.0 | 3,041.2 | 2.62× faster |
| integer maximum | 3 elements, int64 | 254.0 | 96.8 | 2.62× faster |
| integer operator.power | 3 elements, int64 | 264.1 | 100.6 | 2.63× faster |
| integer minimum | 3 elements, int64 | 254.7 | 97.0 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.2 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 854.5 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.4 | 250.0 | 2.63× faster |
| Output reuse: mean | 512 × 3, float64 | 5,214.6 | 1,979.1 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| maximum | 3 elements | 262.2 | 99.3 | 2.64× faster |
| integer not equal | 3 elements, int64 | 253.2 | 95.8 | 2.64× faster |
| integer less | 3 elements, int64 | 254.5 | 96.1 | 2.65× faster |
| count nonzero | 1,024 elements | 510.6 | 192.7 | 2.65× faster |
| copysign | 1,024 elements | 703.8 | 265.2 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,062.5 | 3,791.0 | 2.65× faster |
| minimum | 3 elements | 262.3 | 98.8 | 2.65× faster |
| integer greater equal | 3 elements, int64 | 255.2 | 96.1 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,520.5 | 3,959.0 | 2.66× faster |
| operator.right shift | 3 elements | 269.5 | 101.4 | 2.66× faster |
| unravel index | 1,024 elements | 1,846.0 | 694.0 | 2.66× faster |
| linalg.norm | 1,024 elements | 826.3 | 310.2 | 2.66× faster |
| integer less equal | 3 elements, int64 | 255.3 | 95.8 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer greater | 3 elements, int64 | 254.9 | 95.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 3,792.0 | 2.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.4 | 245.9 | 2.68× faster |
| diag | 32 elements | 905.0 | 337.9 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 137.5 | 2.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,084.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 562.5 | 209.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.5 | 3,333.5 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,562.5 | 3,917.0 | 2.70× faster |
| integer equal | 3 elements, int64 | 256.2 | 94.9 | 2.70× faster |
| operator.left shift | 3 elements | 273.1 | 101.1 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,709.0 | 4,333.5 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,687.5 | 623.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,959.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,958.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,812.5 | 4,333.0 | 2.73× faster |
| negative | 3 elements | 232.0 | 85.0 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 263.1 | 96.2 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,832.6 | 669.7 | 2.74× faster |
| sqrt | 3 elements | 225.5 | 82.4 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 620.8 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.5 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,021.0 | 3,292.0 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 354.2 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 354.1 | 2.74× faster |
| arange | 3 elements | 257.8 | 94.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,084.0 | 4,770.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,083.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 575.9 | 209.2 | 2.75× faster |
| greater equal | 3 elements | 265.0 | 96.2 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,840.0 | 667.4 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,125.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,750.0 | 2.76× faster |
| column stack | 3 elements | 1,048.3 | 379.2 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,646.0 | 3,125.0 | 2.77× faster |
| greater | 3 elements | 264.9 | 95.6 | 2.77× faster |
| less | 3 elements | 266.5 | 96.1 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,815.1 | 654.5 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,815.6 | 654.4 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,895.5 | 1,042.0 | 2.78× faster |
| ix  | 1,024 elements | 1,292.2 | 465.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.0 | 958.5 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.8 | 663.2 | 2.78× faster |
| not equal | 3 elements | 265.1 | 95.1 | 2.79× faster |
| vstack | 3 elements | 1,124.4 | 403.1 | 2.79× faster |
| in-place power | 3 elements | 291.5 | 104.5 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 235.2 | 84.3 | 2.79× faster |
| equal | 3 elements | 264.8 | 94.9 | 2.79× faster |
| less equal | 3 elements | 264.9 | 94.9 | 2.79× faster |
| operator.floordiv | 3 elements | 271.4 | 97.1 | 2.80× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 141.6 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 208.5 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.5 | 208.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,041.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,083.0 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 270.4 | 96.1 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 269.8 | 95.8 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 270.8 | 96.1 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.6 | 95.6 | 2.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.3 | 312.5 | 2.82× faster |
| abs | 3 elements | 238.2 | 84.4 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 270.4 | 95.8 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 270.4 | 95.8 | 2.82× faster |
| absolute | 3 elements | 238.1 | 84.3 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.1 | 647.2 | 2.82× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.4 | 95.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,108.3 | 2,862.5 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 238.9 | 84.2 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 770.5 | 2.84× faster |
| Output reuse: add | 8 × 3, float64 | 402.1 | 141.6 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 271.4 | 95.5 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 242.2 | 85.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 239.2 | 83.8 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,393.8 | 487.5 | 2.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 139.5 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.8 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 570.9 | 2.87× faster |
| bool | scalar 3 | 162.9 | 56.7 | 2.87× faster |
| Array method: astype | 1,024 elements | 654.0 | 227.3 | 2.88× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,116.6 | 735.4 | 2.88× faster |
| floor divide | 1,024 elements | 5,160.0 | 1,792.3 | 2.88× faster |
| operator.xor | 3 elements | 274.2 | 95.2 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,208.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.5 | 750.0 | 2.89× faster |
| matmul | 1,024 elements | 654.2 | 226.4 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,208.0 | 2.90× faster |
| squeeze | 1 × 3 | 193.3 | 66.7 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 245.5 | 84.7 | 2.90× faster |
| bool | scalar 1,024 | 162.9 | 56.2 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 247.0 | 85.0 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| take | 1,024 elements | 2,903.7 | 998.5 | 2.91× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 229.2 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 241.3 | 82.9 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 792.0 | 2.92× faster |
| round.decimals | 3 elements | 1,420.0 | 486.2 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.0 | 4,520.5 | 2.92× faster |
| ix  | 3 elements | 1,293.5 | 442.5 | 2.92× faster |
| stack | 1,024 elements | 1,582.7 | 540.6 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.5 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 320.8 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,229.0 | 4,500.0 | 2.94× faster |
| ceil | 3 elements | 233.6 | 79.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,437.5 | 4,562.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,464.6 | 1,175.0 | 2.95× faster |
| floor | 3 elements | 234.7 | 79.3 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,834.0 | 4,333.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,105.6 | 1,722.5 | 2.96× faster |
| fliplr | 3 elements | 229.2 | 77.3 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.3 | 81.7 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,854.5 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 612.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,854.5 | 4,333.0 | 2.97× faster |
| fliplr | 1,024 elements | 229.4 | 77.3 | 2.97× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 348.0 | 2.97× faster |
| dot | 1,024 elements | 504.4 | 169.8 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 242.6 | 81.6 | 2.97× faster |
| around.decimals | 3 elements | 1,442.5 | 484.4 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,485.4 | 495.8 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 625.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,275.0 | 425.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 166.5 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.5 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,042.7 | 6,655.9 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| diag | 3 elements | 652.7 | 216.3 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,583.5 | 4,500.0 | 3.02× faster |
| determinant | 32 × 32 | 4,814.1 | 1,592.2 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 895.5 | 3.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 935.4 | 308.3 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,541.5 | 1,167.0 | 3.03× faster |
| linalg.det | 32 × 32 | 4,832.5 | 1,592.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.3 | 1,558.3 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,166.0 | 4,334.0 | 3.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 500.0 | 3.04× faster |
| Array method: prod | 3 elements | 424.8 | 139.6 | 3.04× faster |
| Array method: max | 3 elements | 376.9 | 123.8 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,083.5 | 4,292.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,146.0 | 3,000.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| diff | 1,024 elements | 1,305.6 | 427.7 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 954.2 | 312.5 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.0 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,100.0 | 3,956.2 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,604.0 | 1,500.0 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,208.0 | 3,000.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 762.5 | 248.3 | 3.07× faster |
| broadcast arrays | 3 elements | 760.2 | 247.5 | 3.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,223.0 | 723.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,937.5 | 3,229.5 | 3.08× faster |
| Array method: min | 3 elements | 378.4 | 122.9 | 3.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,656.2 | 537.5 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 229.5 | 3.08× faster |
| inner | 1,024 elements | 601.0 | 194.8 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| in-place right shift | 1,024 elements | 645.5 | 209.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 798.0 | 258.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 700.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.7 | 537.5 | 3.10× faster |
| random.rand | 3 elements | 346.2 | 111.5 | 3.10× faster |
| array equiv | 3 elements | 923.1 | 296.9 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 750.0 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 754.2 | 241.7 | 3.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 687.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 312.1 | 99.6 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.5 | 292.0 | 3.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,187.5 | 1,970.8 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,584.0 | 1,458.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,487.5 | 2,381.2 | 3.14× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 229.2 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 958.0 | 3.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,277.6 | 718.9 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 979.2 | 308.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 509.8 | 160.4 | 3.18× faster |
| flatnonzero | 3 elements | 585.8 | 184.2 | 3.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| distance | 1,024 elements | 1,313.6 | 411.7 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,395.5 | 750.0 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.0 | 833.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 304.1 | 3.21× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| not equal | 1,024 elements | 668.5 | 208.2 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 1,083.0 | 3.21× faster |
| less equal | 1,024 elements | 669.1 | 207.6 | 3.22× faster |
| moveaxis | 1 × 3 | 1,556.2 | 482.5 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| eye | 32 × 32 | 977.9 | 303.1 | 3.23× faster |
| less | 1,024 elements | 670.0 | 207.6 | 3.23× faster |
| equal | 1,024 elements | 670.0 | 207.5 | 3.23× faster |
| greater | 1,024 elements | 670.6 | 207.6 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,297.9 | 1,020.8 | 3.23× faster |
| greater equal | 1,024 elements | 670.8 | 207.6 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 375.0 | 3.23× faster |
| moveaxis | 16 × 64 | 1,558.7 | 481.9 | 3.23× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 167.0 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 345.8 | 3.24× faster |
| 3D vector negation | pre-existing rows | 248.7 | 76.7 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,083.0 | 3.25× faster |
| frombuffer.offset | 3 elements | 318.7 | 98.1 | 3.25× faster |
| 2D vector negation | pre-existing rows | 248.5 | 76.2 | 3.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.9 | 818.8 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,209.0 | 4,041.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| positive | 1,024 elements | 630.4 | 192.6 | 3.27× faster |
| hstack | 1,024 elements | 1,142.0 | 348.2 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.9 | 1,575.0 | 3.28× faster |
| squared length | 1,024 elements | 525.4 | 160.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.5 | 3.28× faster |
| cumprod | 1,024 elements | 4,491.7 | 1,366.3 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,062.5 | 625.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,123.3 | 4,261.3 | 3.31× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,243.7 | 375.0 | 3.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,104.5 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 3,875.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 625.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,125.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.5 | 625.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.5 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 250.0 | 3.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.4 | 662.5 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,083.0 | 3.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,291.0 | 3.36× faster |
| array equiv | 1,024 elements | 1,367.1 | 407.1 | 3.36× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.6 | 220.8 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 979.5 | 3.36× faster |
| array equal | 3 elements | 767.1 | 227.7 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 833.0 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,958.0 | 3,834.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,979.0 | 583.0 | 3.39× faster |
| vecdot | 1,024 elements | 614.8 | 181.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,189.6 | 350.0 | 3.40× faster |
| all | 1,024 elements | 1,477.3 | 434.6 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,733.4 | 1,391.7 | 3.40× faster |
| rollaxis | 16 × 64 | 389.4 | 114.4 | 3.40× faster |
| rollaxis | 1 × 3 | 391.0 | 114.8 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 1,531.3 | 3.41× faster |
| trace | 32 × 32 | 689.6 | 202.1 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 250.0 | 3.42× faster |
| intp | scalar 3 | 189.0 | 55.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| full | 1,024 elements | 627.3 | 183.1 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,143.8 | 333.4 | 3.43× faster |
| int64 | scalar 1,024 | 188.8 | 55.0 | 3.43× faster |
| intp | scalar 1,024 | 189.0 | 55.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,747.9 | 2,541.7 | 3.44× faster |
| operator.matmul | 1,024 elements | 665.4 | 193.1 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,722.9 | 498.5 | 3.46× faster |
| eye | 2 × 2 | 677.1 | 195.8 | 3.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 1,042.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| int64 | scalar 3 | 189.8 | 54.8 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.5 | 1,792.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 937.5 | 3.47× faster |
| logical or | 1,024 elements | 1,055.7 | 304.4 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 875.0 | 3.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.0 | 958.0 | 3.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,000.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,834.0 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 209.0 | 3.49× faster |
| meshgrid | two 32-element vectors | 6,289.4 | 1,801.5 | 3.49× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 167.0 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.4 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.5 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,083.0 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 423.5 | 120.2 | 3.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| Output reuse: stack | 8 × 3, float64 | 1,529.1 | 433.4 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.5 | 1,729.5 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,250.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 541.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 541.0 | 3.54× faster |
| Array method: any | 3 elements | 721.9 | 203.5 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,209.0 | 1,750.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 833.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 562.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.0 | 1,604.5 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| divmod | 3 elements | 606.8 | 170.0 | 3.57× faster |
| diff | 3 elements | 1,111.3 | 310.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,625.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 1,416.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,208.5 | 1,729.5 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 958.3 | 266.7 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 854.5 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.5 | 1,708.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,583.0 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.4 | 175.0 | 3.62× faster |
| trace | 1 × 3 | 678.8 | 187.5 | 3.62× faster |
| array equal | 1,024 elements | 1,219.2 | 336.7 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,737.5 | 1,308.3 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,912.4 | 6,600.0 | 3.62× faster |
| full like | 1,024 elements | 732.1 | 201.5 | 3.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,945.8 | 6,579.1 | 3.64× faster |
| where | 1,024 elements | 1,045.2 | 287.1 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.5 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,191.6 | 1,970.8 | 3.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 959.0 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 262.5 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,204.2 | 1,970.9 | 3.66× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,662.5 | 454.1 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| take | 3 elements | 588.5 | 160.4 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 643.8 | 175.0 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 495.9 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,633.4 | 1,802.0 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 416.7 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 958.5 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 2,875.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 110.4 | 3.70× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 110.4 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,791.5 | 1,562.5 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.3 | 237.5 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 804.2 | 216.7 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 458.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,512.5 | 6,556.3 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 216.7 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,587.5 | 6,556.3 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,064.6 | 1,881.3 | 3.76× faster |
| identity | 32 × 32 | 1,221.7 | 325.2 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.0 | 1,416.0 | 3.77× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,521.0 | 1,729.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 916.5 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,459.0 | 1,709.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,729.5 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 709.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,479.0 | 1,709.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.5 | 1,541.0 | 3.80× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,542.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,875.0 | 1,542.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,208.4 | 6,610.4 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.7 | 135.4 | 3.82× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.6 | 108.4 | 3.82× faster |
| ones | 1,024 elements | 699.6 | 182.8 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| stack | 3 elements | 1,231.9 | 320.1 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,395.5 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,427.1 | 6,597.9 | 3.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,167.0 | 3.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 875.0 | 3.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 408.3 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 1,412.5 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,333.3 | 6,560.4 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.4 | 135.4 | 3.87× faster |
| isneginf | 1,024 elements | 1,125.8 | 291.0 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,837.5 | 991.6 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.1 | 135.4 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,475.0 | 1,412.5 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.7 | 130.1 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,579.1 | 6,579.2 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 895.5 | 3.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 895.5 | 3.91× faster |
| expand dims | 3 elements | 916.2 | 234.2 | 3.91× faster |
| round | 1,024 elements | 767.0 | 196.0 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 245.8 | 3.92× faster |
| ravel multi index | 3 elements | 589.4 | 150.2 | 3.92× faster |
| expand dims | 1,024 elements | 916.9 | 233.5 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| bincount | 1,024 elements | 1,520.6 | 385.4 | 3.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,645.5 | 417.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 416.7 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| around | 1,024 elements | 779.2 | 196.7 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.0 | 875.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.5 | 136.1 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,479.0 | 1,375.0 | 3.98× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.5 | 4.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,167.0 | 2,042.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.5 | 166.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.5 | 166.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,187.5 | 1,541.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.0 | 136.1 | 4.02× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,122.9 | 279.2 | 4.02× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,520.5 | 875.0 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.0 | 136.2 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.5 | 1,542.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.6 | 112.4 | 4.04× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.1 | 130.0 | 4.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,643.7 | 406.2 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.4 | 128.1 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.5 | 129.1 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.4 | 191.7 | 4.09× faster |
| broadcast shapes | 3 elements | 767.3 | 187.5 | 4.09× faster |
| Arguments: searchsorted right | 8 elements | 647.9 | 158.3 | 4.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 854.5 | 4.10× faster |
| integer true divide | 3 elements, int64 | 526.3 | 128.3 | 4.10× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 235.4 | 4.11× faster |
| broadcast shapes | 1,024 elements | 769.8 | 187.3 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,166.0 | 1,500.0 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.3 | 128.8 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.5 | 2,042.0 | 4.12× faster |
| argmax | 1,024 elements | 1,275.6 | 309.0 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.7 | 191.7 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.5 | 1,500.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 250.0 | 4.16× faster |
| fromiter | 1,024 elements | 11,807.9 | 2,835.4 | 4.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 504.2 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.1 | 123.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 709.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,377.1 | 1,047.1 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,375.0 | 4.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,771.0 | 1,375.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 312.5 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| ptp | 1,024 elements | 1,459.8 | 346.7 | 4.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,145.5 | 1,458.0 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 491.6 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 968.8 | 229.2 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,342.9 | 317.5 | 4.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,866.7 | 4,688.0 | 4.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 191.7 | 4.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 875.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.6 | 128.2 | 4.24× faster |
| integer divide | 3 elements, int64 | 544.5 | 128.3 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 795.8 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.0 | 128.8 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,418.8 | 333.3 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.2 | 270.9 | 4.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 875.0 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 312.5 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,254.1 | 762.5 | 4.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,041.7 | 477.0 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.9 | 128.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,250.0 | 4.28× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,272.9 | 762.5 | 4.29× faster |
| identity | 2 × 2 | 904.2 | 210.0 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 541.5 | 4.31× faster |
| array split | 1,024 elements | 3,502.3 | 812.3 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.0 | 124.4 | 4.32× faster |
| Array method: sum | 3 elements | 383.3 | 88.6 | 4.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.9 | 264.6 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.5 | 250.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| interp | 3 elements | 506.2 | 116.7 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| interp.unordered | 3 elements | 507.7 | 116.9 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,270.5 | 292.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,271.0 | 292.0 | 4.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,271.0 | 520.5 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,142.1 | 4,612.1 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,183.3 | 950.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 208.0 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 500.0 | 4.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 479.2 | 108.4 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.2 | 108.3 | 4.42× faster |
| meshgrid | two 3-element vectors | 5,763.8 | 1,302.1 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| split | 1,024 elements | 3,849.8 | 867.7 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,209.0 | 4.45× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.2 | 100.6 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 625.0 | 4.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.0 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 604.5 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 937.5 | 209.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 834.0 | 4.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 834.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,813.0 | 625.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.2 | 1,100.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 546.3 | 120.8 | 4.52× faster |
| broadcast to | 3 elements | 1,385.2 | 305.8 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 583.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.6 | 99.4 | 4.54× faster |
| broadcast to | 1,024 elements | 1,388.7 | 305.2 | 4.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| array split | 3 elements | 3,054.2 | 667.9 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 291.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 291.0 | 4.58× faster |
| 2D vector addition | existing row, tuple as left operand | 452.2 | 98.6 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 562.5 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| prod | 1,024 elements | 2,120.2 | 460.2 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.5 | 208.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 167.0 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 270.5 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,120.8 | 458.4 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| indices | 32 × 32 | 2,062.9 | 444.8 | 4.64× faster |
| 2D vector addition | existing row, tuple as right operand | 450.9 | 97.2 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 458.0 | 4.64× faster |
| full | 3 elements | 470.2 | 101.2 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.2 | 96.0 | 4.65× faster |
| ones like | 1,024 elements | 856.0 | 184.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,585.4 | 554.2 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 454.2 | 4.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,312.5 | 708.0 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,166.0 | 2,167.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.8 | 93.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| split | 3 elements | 3,404.6 | 722.1 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,845.9 | 1,450.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,264.5 | 479.2 | 4.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 917.0 | 4.73× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.1 | 100.3 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 625.0 | 4.73× faster |
| matmul | 3 elements | 512.9 | 108.3 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,362.5 | 287.5 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,025.0 | 4.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 917.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.0 | 94.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 541.5 | 4.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.4 | 99.8 | 4.77× faster |
| full like | 3 elements | 575.2 | 120.4 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 958.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,739.6 | 6,814.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,604.0 | 542.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.5 | 667.0 | 4.81× faster |
| where | 3 elements | 519.9 | 108.0 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.8 | 91.5 | 4.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,208.0 | 458.0 | 4.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 787.5 | 162.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,312.5 | 270.5 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 474.6 | 97.8 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 625.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,631.0 | 540.6 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 625.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 291.0 | 4.87× faster |
| zeros like | 1,024 elements | 801.0 | 164.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,459.0 | 708.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.9 | 94.7 | 4.89× faster |
| nonzero | 1,024 elements | 2,386.7 | 487.9 | 4.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.8 | 320.9 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.6 | 96.2 | 4.90× faster |
| 3D vector addition | existing row, tuple as left operand | 476.8 | 97.2 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,437.5 | 292.0 | 4.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,334.0 | 270.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 625.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 583.3 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| repeat | 3 elements | 565.4 | 114.2 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 581.3 | 4.95× faster |
| sum | 1,024 elements | 1,051.1 | 211.5 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 829.2 | 166.7 | 4.97× faster |
| zeros like: dtype=float | 512 elements | 829.1 | 166.6 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 917.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 542.0 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.9 | 94.8 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.0 | 5.00× faster |
| vecdot | 3 elements | 467.7 | 93.5 | 5.00× faster |
| std | 1,024 elements | 5,430.6 | 1,085.2 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.6 | 92.7 | 5.02× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 542.0 | 5.04× faster |
| mod | 1,024 elements | 5,229.6 | 1,036.4 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.8 | 558.4 | 5.05× faster |
| remainder | 1,024 elements | 5,249.7 | 1,036.5 | 5.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,646.0 | 917.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,670.8 | 5,841.7 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.4 | 441.7 | 5.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 1,917.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 866.7 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 875.0 | 5.19× faster |
| amax | 1,024 elements | 917.9 | 176.7 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 493.5 | 95.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| amin | 1,024 elements | 918.7 | 176.6 | 5.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 520.5 | 5.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 316.6 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,268.7 | 5,804.1 | 5.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,791.0 | 917.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,020.5 | 1,916.5 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,834.0 | 541.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,820.8 | 345.8 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 375.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| rad2deg | 1,024 elements | 1,269.7 | 240.3 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| clip | 1,024 elements | 1,904.3 | 359.7 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| Array method: all | 3 elements | 647.5 | 122.1 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 542.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.4 | 57.1 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 458.0 | 5.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,777.1 | 520.9 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 283.3 | 5.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,792.0 | 5.35× faster |
| degrees | 1,024 elements | 1,273.4 | 237.9 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| Array method: any | 1,024 elements | 1,100.6 | 204.2 | 5.39× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 1,133.4 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 437.5 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.2 | 275.0 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 792.0 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 584.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 625.0 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,543.7 | 638.3 | 5.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 316.7 | 5.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,020.5 | 542.0 | 5.57× faster |
| random.randint | 1,024 elements | 8,551.2 | 1,534.4 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 137.5 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,016.7 | 539.6 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,402.0 | 429.2 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 417.0 | 5.60× faster |
| interp.unordered | 1,024 elements | 51,994.0 | 9,287.9 | 5.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,533.3 | 272.9 | 5.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.0 | 708.0 | 5.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| Array method: mean | 3 elements | 1,160.8 | 204.8 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| deg2rad | 1,024 elements | 1,272.3 | 223.2 | 5.70× faster |
| radians | 1,024 elements | 1,269.0 | 222.3 | 5.71× faster |
| argmax | 3 elements | 601.5 | 104.8 | 5.74× faster |
| fabs | 1,024 elements | 1,261.0 | 219.6 | 5.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,412.5 | 766.7 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,833.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,650.0 | 1,150.0 | 5.78× faster |
| argmin | 3 elements | 614.8 | 106.2 | 5.79× faster |
| tile | 1,024 elements | 1,890.0 | 326.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 416.5 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,437.5 | 417.0 | 5.85× faster |
| searchsorted | 3 elements | 557.1 | 95.0 | 5.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,172.9 | 200.0 | 5.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 500.0 | 5.88× faster |
| argwhere | 1,024 elements | 3,789.1 | 640.1 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 667.0 | 5.93× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.9 | 200.0 | 5.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,812.5 | 1,300.0 | 6.01× faster |
| unique: return index | 512 elements | 13,654.2 | 2,268.7 | 6.02× faster |
| inner | 3 elements | 461.5 | 76.5 | 6.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,200.0 | 364.6 | 6.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,189.5 | 362.5 | 6.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.0 | 792.0 | 6.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 291.7 | 6.06× faster |
| operator.matmul | 3 elements | 515.6 | 85.0 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,408.3 | 395.8 | 6.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,552.1 | 416.7 | 6.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| hstack | 3 elements | 828.8 | 134.1 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 458.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 417.0 | 6.20× faster |
| Output reuse: prod | 8 × 3, float64 | 1,141.7 | 183.4 | 6.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.7 | 179.1 | 6.24× faster |
| around | 3 elements | 607.7 | 97.3 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 459.0 | 6.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,358.3 | 535.5 | 6.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,660.4 | 262.5 | 6.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| argsort | 3 elements, non-monotonic | 740.0 | 116.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 191.7 | 6.43× faster |
| mean | 1,024 elements | 1,542.1 | 239.4 | 6.44× faster |
| linspace: dtype=int64 | 512 samples | 3,795.8 | 587.5 | 6.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 625.0 | 6.47× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,341.6 | 6.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 791.0 | 6.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 417.0 | 6.50× faster |
| diagflat | 32 elements | 2,517.3 | 384.2 | 6.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 854.2 | 6.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| unique: return index | 8 elements | 2,604.2 | 395.8 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 363.8 | 55.2 | 6.59× faster |
| dot | 3 elements | 363.9 | 55.2 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,021.0 | 458.0 | 6.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 939.6 | 141.6 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 362.7 | 54.5 | 6.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 209.0 | 6.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.5 | 6.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,166.5 | 770.5 | 6.71× faster |
| ones | 3 elements | 540.3 | 80.5 | 6.71× faster |
| Output reuse: amin | 8 × 3, float64 | 1,231.3 | 183.3 | 6.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 395.5 | 6.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 931.3 | 137.5 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,162.5 | 170.9 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| ones like | 3 elements | 691.2 | 101.2 | 6.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,506.3 | 658.3 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.5 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 416.0 | 6.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.1 | 170.9 | 6.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,614.6 | 1,816.6 | 6.94× faster |
| Arguments: unique options | 512 elements | 20,268.8 | 2,918.8 | 6.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,041.7 | 150.0 | 6.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 395.5 | 6.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 458.0 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,304.2 | 1,754.2 | 7.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,335.5 | 1,750.0 | 7.05× faster |
| isclose | 1,024 elements | 9,613.5 | 1,363.1 | 7.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,764.6 | 250.0 | 7.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 667.0 | 7.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 941.7 | 133.4 | 7.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 209.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 459.0 | 7.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| round | 3 elements | 606.9 | 85.4 | 7.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 375.0 | 7.11× faster |
| 3D vector squared length | pre-existing rows | 384.4 | 53.9 | 7.13× faster |
| squared length | 3 elements | 384.2 | 53.8 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 343.8 | 7.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 500.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 381.9 | 53.1 | 7.19× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,191.7 | 304.2 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 270.5 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 3,445.9 | 475.0 | 7.25× faster |
| argmin | 1,024 elements | 1,300.6 | 179.2 | 7.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 479.5 | 7.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,456.3 | 333.3 | 7.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,037.5 | 6,745.8 | 7.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,831.3 | 379.1 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.5 | 1,584.0 | 7.47× faster |
| outer | 3 elements | 1,058.3 | 141.0 | 7.51× faster |
| linspace: dtype=float64 | 8 samples | 2,597.9 | 345.8 | 7.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.2 | 200.0 | 7.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,520.8 | 202.1 | 7.52× faster |
| allclose | 1,024 elements | 10,721.3 | 1,423.7 | 7.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 458.5 | 7.54× faster |
| cumsum | 3 elements | 828.5 | 109.6 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 125.0 | 7.57× faster |
| linspace: dtype=int64 | 8 samples | 3,012.5 | 397.9 | 7.57× faster |
| isposinf | 1,024 elements | 1,447.3 | 191.0 | 7.58× faster |
| ptp | 3 elements | 1,296.7 | 169.8 | 7.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,916.7 | 2,706.2 | 7.73× faster |
| Arguments: interp period | 8 elements | 5,414.6 | 700.0 | 7.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 810.4 | 104.2 | 7.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,163.8 | 149.1 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,091.9 | 523.5 | 7.82× faster |
| random.uniform | 3 elements | 1,055.6 | 133.1 | 7.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 416.0 | 7.96× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 667.0 | 7.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| squared distance | 3 elements | 626.6 | 78.0 | 8.03× faster |
| isneginf | 3 elements | 780.2 | 97.1 | 8.04× faster |
| 3D vector squared distance | pre-existing rows | 628.5 | 78.2 | 8.04× faster |
| outer | 1,024 elements | 8,473.3 | 1,050.0 | 8.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.8 | 8.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 292.0 | 8.13× faster |
| linspace: endpoint=False | 512 samples | 2,652.1 | 325.0 | 8.16× faster |
| linspace: retstep=True | 512 samples | 2,856.2 | 350.0 | 8.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,709.0 | 209.0 | 8.18× faster |
| prod | 3 elements | 832.7 | 101.5 | 8.20× faster |
| zeros like | 3 elements | 640.1 | 78.0 | 8.21× faster |
| cross | 1,024 × 3 | 14,924.6 | 1,799.0 | 8.30× faster |
| linspace: dtype=bool | 8 samples | 2,766.7 | 333.4 | 8.30× faster |
| diagflat | 3 elements | 2,232.1 | 268.5 | 8.31× faster |
| Output reuse: any | 512 × 3, float64 | 4,185.4 | 500.0 | 8.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 375.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 626.5 | 74.3 | 8.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,481.2 | 650.0 | 8.43× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,652.0 | 195.9 | 8.43× faster |
| indices | 2 × 2 | 1,490.4 | 176.7 | 8.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 375.0 | 8.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.2 | 8.48× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,662.5 | 195.9 | 8.49× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,241.7 | 145.9 | 8.51× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,141.7 | 133.4 | 8.56× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 209.0 | 8.57× faster |
| linspace: retstep=True | 8 samples | 2,433.3 | 283.3 | 8.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 375.0 | 8.67× faster |
| any | 3 elements | 1,069.0 | 123.1 | 8.68× faster |
| cumprod | 3 elements | 827.4 | 95.1 | 8.70× faster |
| linspace: endpoint=False | 8 samples | 2,229.2 | 254.2 | 8.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.0 | 1,333.5 | 8.80× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 441.7 | 8.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 458.0 | 9.10× faster |
| interp.periodic | 3 elements | 5,238.5 | 573.7 | 9.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 458.5 | 9.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,189.6 | 129.2 | 9.21× faster |
| distance | 3 elements | 953.3 | 103.2 | 9.24× faster |
| 3D vector distance | pre-existing rows | 955.8 | 103.4 | 9.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 250.0 | 9.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,364.6 | 360.4 | 9.34× faster |
| amax | 3 elements | 826.0 | 88.1 | 9.38× faster |
| sum | 3 elements | 857.0 | 90.6 | 9.46× faster |
| 2D vector distance | pre-existing rows | 951.9 | 100.4 | 9.48× faster |
| linspace | 1,024 elements | 2,966.0 | 312.1 | 9.50× faster |
| amin | 3 elements | 827.6 | 86.8 | 9.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,160.4 | 225.0 | 9.60× faster |
| clip | 3 elements | 1,159.9 | 120.8 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,179.2 | 225.0 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.5 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,416.5 | 343.3 | 9.95× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,047.9 | 104.1 | 10.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 292.0 | 10.13× faster |
| Output reuse: mean | 8 × 3, float64 | 2,072.9 | 204.1 | 10.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,145.5 | 604.5 | 10.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 604.5 | 10.20× faster |
| isposinf | 3 elements | 989.2 | 96.3 | 10.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,814.5 | 175.0 | 10.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,641.7 | 158.3 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.0 | 604.5 | 10.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,300.0 | 670.8 | 10.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,416.5 | 584.0 | 10.99× faster |
| linalg.norm | 3 elements | 680.2 | 61.7 | 11.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,459.0 | 584.0 | 11.06× faster |
| mean | 3 elements | 1,340.8 | 121.0 | 11.08× faster |
| 3D vector length (norm) | pre-existing rows | 684.2 | 61.7 | 11.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 584.0 | 11.13× faster |
| 2D vector length (norm) | pre-existing rows | 682.2 | 60.7 | 11.24× faster |
| random.randint | 3 elements | 2,177.5 | 190.8 | 11.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,103.8 | 184.0 | 11.43× faster |
| interp | 1,024 elements | 4,867.1 | 417.5 | 11.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,437.5 | 209.0 | 11.66× faster |
| any | 1,024 elements | 1,465.8 | 123.1 | 11.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,602.1 | 1,212.5 | 12.04× faster |
| all | 3 elements | 1,066.2 | 86.9 | 12.27× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.6 | 120.8 | 12.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,527.1 | 200.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,834.0 | 459.0 | 12.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 458.5 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| unique: return counts | 8 elements | 4,454.1 | 347.9 | 12.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 292.0 | 12.91× faster |
| roll | 3 elements | 3,224.4 | 249.0 | 12.95× faster |
| determinant | 3 × 3 | 1,435.3 | 110.7 | 12.97× faster |
| linalg.det | 3 × 3 | 1,439.1 | 110.7 | 13.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,654.2 | 2,325.0 | 13.18× faster |
| Output reuse: var | 8 × 3, float64 | 5,120.8 | 387.5 | 13.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 459.0 | 13.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| Output reuse: std | 8 × 3, float64 | 5,412.5 | 400.0 | 13.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,637.5 | 554.2 | 13.78× faster |
| tile | 3 elements | 1,628.3 | 118.1 | 13.79× faster |
| argwhere | 3 elements | 1,273.7 | 92.0 | 13.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,275.0 | 2,254.2 | 13.87× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.3 | 13.97× faster |
| linspace | 3 elements | 2,267.7 | 162.1 | 13.99× faster |
| normalize | 3 elements | 1,087.4 | 77.4 | 14.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| Arguments: unique equal nan | 8 elements | 4,368.8 | 308.4 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,120.6 | 77.4 | 14.48× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,714.6 | 2,325.0 | 14.50× faster |
| 2D vector normalization | pre-existing rows | 1,115.6 | 75.9 | 14.70× faster |
| Arguments: unique options | 8 elements | 7,645.8 | 506.3 | 15.10× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,843.7 | 450.0 | 15.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,189.6 | 337.5 | 15.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,766.6 | 812.5 | 15.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,331.2 | 1,712.5 | 15.96× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,345.8 | 145.9 | 16.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,729.5 | 354.5 | 16.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,666.7 | 1,708.3 | 16.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,250.0 | 1,669.6 | 16.32× faster |
| Arguments: var correction | 8 × 3, float64 | 5,181.3 | 316.7 | 16.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,146.0 | 312.5 | 16.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,868.8 | 1,687.5 | 16.51× faster |
| nanmin | 3 elements, finite/NaN | 1,513.5 | 91.3 | 16.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,114.6 | 1,683.4 | 16.70× faster |
| nanmax | 3 elements, finite/NaN | 1,529.2 | 91.5 | 16.71× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,093.7 | 304.1 | 16.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,583.5 | 333.0 | 16.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,508.3 | 325.0 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,666.5 | 333.0 | 17.02× faster |
| random.seed | seed value | 1,515.8 | 88.1 | 17.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 292.0 | 17.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,854.0 | 333.5 | 17.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,637.5 | 1,441.6 | 17.78× faster |
| Arguments: std correction | 8 × 3, float64 | 5,452.1 | 306.3 | 17.80× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,420.9 | 304.2 | 17.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,862.5 | 1,441.7 | 17.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,643.7 | 1,412.5 | 18.86× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,760.4 | 1,412.5 | 18.95× faster |
| Array protocol: contains | 3 int64 elements | 964.7 | 50.5 | 19.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,770.8 | 712.5 | 19.33× faster |
| unique | 3 elements | 3,750.0 | 186.7 | 20.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,429.1 | 2,302.1 | 22.34× faster |
| unique | 1,024 elements | 13,611.7 | 521.2 | 26.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,902.0 | 604.1 | 26.32× faster |
| std | 3 elements | 4,686.5 | 172.9 | 27.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,245.4 | 1,304.2 | 28.56× faster |
| unique: axis=0, return index | 8 × 2 | 13,006.2 | 435.5 | 29.86× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,006.2 | 602.1 | 29.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,014.6 | 5,556.3 | 30.96× faster |
| unique: axis=0, return counts | 512 × 2 | 125,566.6 | 3,920.8 | 32.03× faster |
| unique: axis=0, return counts | 8 × 2 | 14,720.8 | 437.5 | 33.65× faster |
| isclose | 3 elements | 7,412.7 | 212.3 | 34.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,137.5 | 3,964.6 | 35.60× faster |
| unique: axis=0, return index | 512 × 2 | 133,837.5 | 3,368.8 | 39.73× faster |
| allclose | 3 elements | 8,325.2 | 122.5 | 67.96× faster |
| 3D vector cross product | pre-existing rows | 9,549.3 | 82.0 | 116.45× faster |
| cross | 3 elements | 9,539.5 | 81.2 | 117.48× faster |
| Array protocol: repr | 3 int64 elements | 10,115.6 | 81.5 | 124.12× faster |
| coplanar | 4 points | 11,497.9 | 49.2 | 233.70× faster |
| coplanar | 1,024 points | 696,407.1 | 1,082.1 | 643.57× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 03:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.82× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,750.0 | 2,834.2 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 314.5 | 320.8 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.1 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,975.0 | 4,020.8 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.4 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 59.0 | 58.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,022.9 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.2 | 11,841.7 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.8 | 140.1 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 217.3 | 207.7 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 201.2 | 192.3 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 6,833.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.4 | 101.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,771.2 | 10,624.6 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 6,875.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,644.8 | 46,582.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,482.7 | 51,304.4 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,532.1 | 58,076.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.0 | 1.16× faster |
| repeat | 1,024 elements | 1,260.2 | 1,086.7 | 1.16× faster |
| Array method: transpose | 1,024 elements | 148.3 | 127.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,727.3 | 38,353.1 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,458.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,257.7 | 1,072.8 | 1.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 18,792.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.0 | 18,604.5 | 1.19× faster |
| Array method: transpose | 3 elements | 149.8 | 125.6 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,733.4 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 112.5 | 91.7 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,320.8 | 5,137.5 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.8 | 341.7 | 1.23× faster |
| Array method: reshape | 3 elements | 144.1 | 116.9 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.5 | 135.2 | 1.24× faster |
| arcsinh | 1,024 elements | 7,258.5 | 5,853.5 | 1.24× faster |
| Array method: ravel | 3 elements | 97.8 | 78.4 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.8 | 78.4 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,797.9 | 5,364.6 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.2 | 104.0 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 7,375.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 114.6 | 87.5 | 1.31× faster |
| zeros | 1,024 elements | 234.8 | 176.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 766.7 | 575.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 3,773.0 | 2,829.2 | 1.33× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 6,667.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,000.0 | 1.38× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.9 | 233.3 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,416.5 | 6,833.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,486.0 | 1,076.1 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,685.4 | 11,318.7 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,792.0 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,689.6 | 11,300.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 7,458.0 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 233.3 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,208.3 | 866.7 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,250.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,900.0 | 11,375.0 | 1.40× faster |
| float64 | scalar 3 | 85.0 | 60.6 | 1.40× faster |
| float64 | scalar 1,024 | 85.0 | 60.6 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 329.2 | 233.3 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,775.0 | 2,670.8 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 513.0 | 358.4 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 514.1 | 358.2 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 6,208.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.5 | 375.0 | 1.44× faster |
| nvarray | 1,024 elements | 234.1 | 162.1 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,166.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 6,125.0 | 1.46× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.8 | 237.5 | 1.46× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 729.5 | 500.0 | 1.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,125.0 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,716.7 | 3,212.5 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,077.7 | 1,413.3 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 792.0 | 1.47× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 237.5 | 1.47× faster |
| divide | 1,024 elements | 492.8 | 334.3 | 1.47× faster |
| true divide | 1,024 elements | 492.5 | 334.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.0 | 94.2 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,333.5 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 139.4 | 94.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,607.8 | 1,080.4 | 1.49× faster |
| log | 1,024 elements | 3,184.8 | 2,140.0 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 825.0 | 554.2 | 1.49× faster |
| cos | 1,024 elements | 2,860.3 | 1,908.8 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.1 | 552.1 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 416.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,743.7 | 2,483.3 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,625.4 | 1,075.2 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.7 | 225.0 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| atleast 1d | 1,024 elements | 161.5 | 106.3 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.0 | 8,375.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 8,208.0 | 1.52× faster |
| flip | 1,024 elements | 262.9 | 172.3 | 1.53× faster |
| flip | 3 elements | 262.7 | 172.1 | 1.53× faster |
| atleast 1d | 3 elements | 161.2 | 105.6 | 1.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,758.3 | 3,112.5 | 1.53× faster |
| logical xor | 1,024 elements | 985.2 | 643.8 | 1.53× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 179.2 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.7 | 889.6 | 1.54× faster |
| sqrt | 1,024 elements | 604.0 | 392.2 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,833.0 | 1.55× faster |
| sin | 1,024 elements | 2,779.9 | 1,797.4 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 417.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 7,625.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 212.5 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 318.7 | 204.2 | 1.56× faster |
| log2 | 1,024 elements | 3,300.8 | 2,114.8 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 318.8 | 204.2 | 1.56× faster |
| iterable | 3 elements | 91.3 | 58.3 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.8 | 204.2 | 1.57× faster |
| iterable | 1,024 elements | 91.3 | 58.1 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,084.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,208.0 | 1.58× faster |
| maximum | 1,024 elements | 505.7 | 319.6 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 2,000.0 | 1.58× faster |
| array | 3 elements | 222.5 | 140.4 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,167.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,958.0 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.8 | 279.2 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,041.7 | 650.0 | 1.60× faster |
| minimum | 1,024 elements | 505.9 | 314.6 | 1.61× faster |
| empty | 1,024 elements | 143.0 | 88.8 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 329.2 | 204.1 | 1.61× faster |
| sqrt out | 512 elements | 429.2 | 264.6 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,208.3 | 3,210.4 | 1.62× faster |
| isinf | 1,024 elements | 380.4 | 233.3 | 1.63× faster |
| var | 1,024 elements | 5,023.8 | 3,080.2 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 1,920.2 | 1,177.2 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 6,334.0 | 1.63× faster |
| isnan | 1,024 elements | 380.2 | 232.9 | 1.63× faster |
| log10 | 1,024 elements | 3,571.7 | 2,181.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,292.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 8,125.0 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,533.3 | 2,760.4 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 268.7 | 1.64× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 554.2 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 212.5 | 1.65× faster |
| sinh | 1,024 elements | 3,431.5 | 2,082.9 | 1.65× faster |
| empty | 3 elements | 116.1 | 70.1 | 1.66× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,712.5 | 2,841.7 | 1.66× faster |
| nvarray | 3 elements | 122.6 | 73.9 | 1.66× faster |
| zeros | 3 elements | 122.9 | 73.9 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 625.0 | 1.67× faster |
| var | 3 elements | 4,293.1 | 2,569.6 | 1.67× faster |
| expm1 | 1,024 elements | 3,231.5 | 1,932.3 | 1.67× faster |
| Array method: flatten | 1,024 elements | 342.1 | 204.3 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.0 | 2,708.0 | 1.68× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,125.0 | 1,262.5 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.0 | 6,208.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 340.2 | 201.3 | 1.69× faster |
| power | 3 elements | 279.6 | 165.3 | 1.69× faster |
| frombuffer | 3 elements | 156.9 | 92.7 | 1.69× faster |
| pow | 3 elements | 279.8 | 165.2 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| frombuffer | 1,024 elements | 157.1 | 92.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,709.0 | 1.71× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 754.2 | 441.7 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 1,000.0 | 1.71× faster |
| ndim | 1,024 elements | 118.1 | 69.0 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 435.5 | 254.2 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,521.0 | 6,125.0 | 1.72× faster |
| ndim | 3 elements | 118.1 | 68.7 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 375.0 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 429.2 | 245.8 | 1.75× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 370.8 | 1.75× faster |
| around.decimals | 1,024 elements | 1,936.0 | 1,103.5 | 1.75× faster |
| trunc | 1,024 elements | 407.5 | 232.1 | 1.76× faster |
| round.decimals | 1,024 elements | 1,930.6 | 1,099.4 | 1.76× faster |
| trunc | 3 elements | 235.8 | 134.2 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 454.1 | 258.4 | 1.76× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,254.1 | 3,554.2 | 1.76× faster |
| arccos | 1,024 elements | 4,202.3 | 2,385.6 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,055.6 | 1,732.2 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.5 | 2,583.0 | 1.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 658.3 | 370.8 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,584.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 958.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| sin out | 512 elements | 1,777.1 | 995.9 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,487.5 | 3,070.8 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,016.7 | 5,604.1 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Array method: flatten | 3 elements | 174.5 | 97.0 | 1.80× faster |
| isfinite | 1,024 elements | 367.5 | 204.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 325.0 | 1.81× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,847.9 | 3,233.3 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,208.5 | 1.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 331.2 | 1.81× faster |
| arctan | 1,024 elements | 3,905.8 | 2,154.4 | 1.81× faster |
| logical not | 1,024 elements | 652.9 | 359.4 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 379.2 | 208.3 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 685.4 | 375.0 | 1.83× faster |
| Array method: copy | 3 elements | 170.3 | 92.9 | 1.83× faster |
| concatenate | 1,024 elements | 687.3 | 374.8 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: floor | 512 × 3, float64 | 445.8 | 241.7 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 445.8 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 445.8 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.1 | 445.8 | 1.86× faster |
| add | 1,024 elements | 464.4 | 249.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,208.0 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 456.6 | 245.1 | 1.86× faster |
| fmax | 1,024 elements | 496.5 | 266.0 | 1.87× faster |
| fmin | 1,024 elements | 497.3 | 266.2 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.2 | 441.7 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 7,166.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 258.4 | 137.5 | 1.88× faster |
| diagonal | 1 × 3 | 401.9 | 213.5 | 1.88× faster |
| diagonal | 32 × 32 | 402.1 | 213.3 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 185.4 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| Output reuse: ceil | 512 × 3, float64 | 464.6 | 245.9 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 395.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| multiply | 1,024 elements | 464.6 | 244.1 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 437.5 | 1.90× faster |
| subtract | 1,024 elements | 464.0 | 243.4 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 279.1 | 145.9 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,668.7 | 3,483.3 | 1.91× faster |
| tan | 1,024 elements | 3,571.3 | 1,862.2 | 1.92× faster |
| square | 1,024 elements | 398.5 | 207.7 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 158.4 | 1.92× faster |
| atleast 2d | 1,024 elements | 301.7 | 157.1 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.1 | 158.3 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 6,895.5 | 1.92× faster |
| atleast 2d | 3 elements | 302.3 | 157.3 | 1.92× faster |
| fmin.different | 1,024 elements | 471.2 | 245.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| remainder | 3 elements | 276.4 | 143.2 | 1.93× faster |
| fromiter | 3 elements | 356.7 | 184.6 | 1.93× faster |
| right shift | 1,024 elements | 499.2 | 257.9 | 1.94× faster |
| mod | 3 elements | 277.9 | 143.2 | 1.94× faster |
| copysign | 3 elements | 251.9 | 129.8 | 1.94× faster |
| log1p | 1,024 elements | 4,582.1 | 2,359.0 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 225.0 | 1.94× faster |
| rint | 1,024 elements | 394.2 | 202.7 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,084.0 | 1,583.0 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,570.8 | 804.1 | 1.95× faster |
| bitwise xor | 1,024 elements | 454.6 | 232.6 | 1.95× faster |
| bitwise or | 1,024 elements | 454.4 | 232.4 | 1.96× faster |
| operator.right shift | 1,024 elements | 518.7 | 265.2 | 1.96× faster |
| bitwise and | 1,024 elements | 456.4 | 233.2 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,042.0 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.4 | 239.4 | 1.96× faster |
| left shift | 1,024 elements | 467.7 | 237.7 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 851.8 | 432.5 | 1.97× faster |
| sin out | 8 elements | 270.9 | 137.5 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 566.6 | 287.5 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,604.5 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 572.9 | 289.6 | 1.98× faster |
| operator.left shift | 1,024 elements | 485.1 | 245.2 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 733.1 | 370.2 | 1.98× faster |
| empty like | 3 elements | 179.0 | 89.8 | 1.99× faster |
| size | 3 elements | 144.8 | 72.5 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| fabs | 3 elements | 230.6 | 115.4 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,584.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| size | 1,024 elements | 144.8 | 72.3 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 439.0 | 218.8 | 2.01× faster |
| bincount | 3 elements | 233.5 | 116.0 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,500.0 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,200.0 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.2 | 237.5 | 2.02× faster |
| fmin | 3 elements | 261.7 | 129.6 | 2.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.9 | 208.4 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| fmax | 3 elements | 261.9 | 129.2 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,458.0 | 2.03× faster |
| arcsinh | 3 elements | 250.6 | 123.5 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 268.7 | 2.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 262.5 | 129.2 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,231.6 | 1,097.4 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 409.9 | 201.5 | 2.03× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 233.4 | 2.04× faster |
| operator.divmod | 1,024 elements | 2,247.8 | 1,104.0 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.5 | 164.6 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 477.0 | 233.4 | 2.04× faster |
| integer positive | 1,024 elements, int64 | 410.4 | 200.8 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,848.3 | 1,392.5 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.8 | 266.7 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,586.3 | 774.8 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,750.0 | 2.05× faster |
| signbit | 1,024 elements | 347.9 | 169.6 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 395.5 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,589.2 | 773.1 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.3 | 228.7 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 471.5 | 229.2 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| absolute | 1,024 elements | 415.7 | 202.0 | 2.06× faster |
| add | 3 elements | 267.9 | 130.1 | 2.06× faster |
| copy | 1,024 elements | 442.7 | 214.8 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 752.8 | 363.8 | 2.07× faster |
| Output reuse: isinf | 512 × 3, float64 | 422.9 | 204.2 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 413.5 | 198.8 | 2.08× faster |
| operator.xor | 1,024 elements | 473.7 | 227.6 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| power | 1,024 elements | 7,684.5 | 3,688.2 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 438.8 | 210.6 | 2.08× faster |
| pow | 1,024 elements | 7,684.5 | 3,688.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 979.5 | 2.08× faster |
| Output reuse: isfinite | 512 × 3, float64 | 408.4 | 195.9 | 2.08× faster |
| reshape | 1,024 elements | 396.5 | 190.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| divmod | 1,024 elements | 5,252.4 | 2,509.4 | 2.09× faster |
| integer less | 1,024 elements, int64 | 440.6 | 210.5 | 2.09× faster |
| degrees | 3 elements | 234.2 | 111.7 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,062.5 | 1,459.0 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 442.1 | 210.6 | 2.10× faster |
| arcsin | 3 elements | 240.2 | 114.4 | 2.10× faster |
| arctan2 | 1,024 elements | 6,835.0 | 3,254.8 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 444.0 | 210.7 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| abs | 1,024 elements | 421.5 | 199.5 | 2.11× faster |
| negative | 1,024 elements | 422.5 | 199.7 | 2.12× faster |
| Array method: astype | 3 elements | 211.7 | 100.0 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| arange | 1,024 elements | 426.3 | 201.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 1,375.0 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,220.8 | 1,985.5 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 449.2 | 211.2 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 420.7 | 197.8 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.5 | 5,562.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,812.5 | 5,541.5 | 2.13× faster |
| rad2deg | 3 elements | 237.9 | 111.6 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,375.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,874.9 | 7,908.3 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.6 | 183.3 | 2.14× faster |
| square | 3 elements | 230.6 | 107.9 | 2.14× faster |
| sqrt out | 8 elements | 250.0 | 116.7 | 2.14× faster |
| Output reuse: add | 512 × 3, float64 | 608.4 | 283.3 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.0 | 2,250.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,334.0 | 2.15× faster |
| floor divide | 3 elements | 275.5 | 128.2 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,375.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,375.0 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| subtract | 3 elements | 266.9 | 123.7 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.0 | 2.16× faster |
| multiply | 3 elements | 266.9 | 123.5 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 425.0 | 195.9 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.5 | 2,167.0 | 2.17× faster |
| rint | 3 elements | 225.6 | 103.7 | 2.18× faster |
| log1p | 3 elements | 241.5 | 111.0 | 2.18× faster |
| integer add | 1,024 elements, int64 | 457.9 | 210.4 | 2.18× faster |
| integer operator.add | 1,024 elements, int64 | 471.2 | 216.5 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 841.7 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,895.5 | 4,541.0 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 608.3 | 279.1 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.6 | 108.8 | 2.18× faster |
| log10 | 3 elements | 234.0 | 107.1 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,520.5 | 5,270.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.5 | 5,250.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,333.0 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 457.7 | 209.0 | 2.19× faster |
| radians | 3 elements | 237.9 | 108.4 | 2.19× faster |
| integer operator.equal | 1,024 elements, int64 | 458.7 | 209.0 | 2.19× faster |
| Output reuse: remainder | 8 × 3, float64 | 539.5 | 245.8 | 2.19× faster |
| logical xor | 3 elements | 267.4 | 121.8 | 2.20× faster |
| integer operator.less | 1,024 elements, int64 | 459.5 | 209.1 | 2.20× faster |
| invert | 1,024 elements | 411.0 | 187.0 | 2.20× faster |
| arctan | 3 elements | 236.2 | 107.3 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 459.0 | 208.5 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 208.0 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.0 | 127.5 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 162.5 | 2.20× faster |
| fmin.different | 3 elements | 237.5 | 107.7 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,562.5 | 4,333.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 266.6 | 120.8 | 2.21× faster |
| sinh | 3 elements | 234.6 | 106.3 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 195.4 | 88.5 | 2.21× faster |
| log2 | 3 elements | 238.3 | 107.9 | 2.21× faster |
| expm1 | 3 elements | 237.5 | 107.5 | 2.21× faster |
| sign | 1,024 elements | 987.6 | 446.9 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,854.5 | 4,458.0 | 2.21× faster |
| deg2rad | 3 elements | 235.7 | 106.6 | 2.21× faster |
| concatenate | 3 elements | 388.8 | 175.8 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.3 | 275.0 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 463.6 | 209.5 | 2.21× faster |
| integer operator.greater equal | 1,024 elements, int64 | 462.5 | 209.0 | 2.21× faster |
| floor | 1,024 elements | 408.1 | 184.4 | 2.21× faster |
| integer operator.greater | 1,024 elements, int64 | 463.1 | 209.1 | 2.21× faster |
| log | 3 elements | 234.0 | 105.6 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,520.5 | 4,292.0 | 2.22× faster |
| bitwise invert | 1,024 elements | 415.1 | 186.9 | 2.22× faster |
| shape | 1,024 elements | 132.9 | 59.8 | 2.22× faster |
| logical or | 3 elements | 270.8 | 121.8 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,083.0 | 2.23× faster |
| integer add | 3 elements, int64 | 262.7 | 117.4 | 2.24× faster |
| bitwise not | 1,024 elements | 413.1 | 184.5 | 2.24× faster |
| exp | 3 elements | 236.5 | 105.6 | 2.24× faster |
| integer operator.absolute | 1,024 elements, int64 | 423.0 | 188.6 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| random.rand | 1,024 elements | 3,789.8 | 1,685.6 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Array method: min | 1,024 elements | 480.2 | 212.5 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.4 | 412.5 | 2.26× faster |
| Array method: all | 1,024 elements | 1,066.5 | 471.3 | 2.26× faster |
| Array method: max | 1,024 elements | 479.2 | 211.1 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,118.8 | 8,845.8 | 2.27× faster |
| integer operator.positive | 1,024 elements, int64 | 421.6 | 185.2 | 2.28× faster |
| empty like | 1,024 elements | 205.8 | 90.4 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,208.0 | 2.28× faster |
| shape | 3 elements | 132.5 | 58.1 | 2.28× faster |
| ceil | 1,024 elements | 431.7 | 189.1 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| 3D vector addition | pre-existing rows | 283.5 | 124.1 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 266.7 | 116.6 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,437.5 | 5,000.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.5 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| arcsin | 1,024 elements | 4,507.1 | 1,967.9 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,106.3 | 5,714.6 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 602.1 | 262.5 | 2.29× faster |
| true divide | 3 elements | 260.0 | 113.2 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 5,167.0 | 2.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,025.0 | 445.9 | 2.30× faster |
| logical and | 1,024 elements | 1,073.8 | 466.7 | 2.30× faster |
| divide | 3 elements | 260.5 | 113.2 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 4,958.0 | 2.31× faster |
| signbit | 3 elements | 226.5 | 97.9 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,895.5 | 5,125.0 | 2.32× faster |
| isfinite | 3 elements | 233.7 | 100.6 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.9 | 116.6 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| 2D vector addition | pre-existing rows | 283.0 | 121.5 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,764.6 | 2,902.1 | 2.33× faster |
| 2D vector subtraction | pre-existing rows | 278.1 | 119.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,083.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,597.2 | 682.6 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,597.4 | 682.6 | 2.34× faster |
| 3D vector subtraction | pre-existing rows | 279.2 | 119.1 | 2.34× faster |
| Output reuse: rint | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| Output reuse: isnan | 8 × 3, float64 | 264.5 | 112.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,187.5 | 2.35× faster |
| vstack | 1,024 elements | 1,469.8 | 623.3 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,187.5 | 5,591.7 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,204.1 | 5,597.9 | 2.36× faster |
| copy | 3 elements | 277.5 | 117.5 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,520.5 | 4,875.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,521.0 | 4,875.0 | 2.36× faster |
| isnan | 3 elements | 233.3 | 98.7 | 2.36× faster |
| isinf | 3 elements | 233.3 | 98.7 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 425.5 | 179.7 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,083.4 | 5,520.9 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| integer multiply | 3 elements, int64 | 265.5 | 111.8 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,579.2 | 5,700.1 | 2.38× faster |
| integer subtract | 3 elements, int64 | 263.9 | 110.7 | 2.38× faster |
| Output reuse: sqrt | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,584.0 | 1,083.0 | 2.39× faster |
| Output reuse: floor | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.5 | 118.8 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,597.1 | 9,042.9 | 2.39× faster |
| in-place floor divide | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.6 | 117.7 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.0 | 3,792.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.5 | 3,792.0 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,611.3 | 671.9 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 1,750.0 | 2.40× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.5 | 108.3 | 2.41× faster |
| arctan2 | 3 elements | 275.2 | 114.4 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 3,604.5 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 435.4 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.5 | 1,750.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,000.0 | 2.42× faster |
| operator.divmod | 3 elements | 619.9 | 256.1 | 2.42× faster |
| normalize | 1,024 elements | 1,464.4 | 604.6 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 833.5 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 292.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,167.0 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,275.0 | 525.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,583.5 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,917.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,587.5 | 5,570.8 | 2.44× faster |
| reshape | 3 elements | 408.1 | 166.9 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,791.5 | 1,958.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 229.5 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,695.8 | 5,583.3 | 2.45× faster |
| right shift | 3 elements | 262.8 | 107.0 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 604.2 | 245.8 | 2.46× faster |
| integer divmod | 3 elements, int64 | 604.6 | 245.9 | 2.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,566.7 | 5,516.7 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| left shift | 3 elements | 263.8 | 106.8 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 166.7 | 2.47× faster |
| maximum | 3 elements | 269.5 | 108.9 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 412.5 | 166.6 | 2.48× faster |
| transpose | 16 × 64 | 238.1 | 96.0 | 2.48× faster |
| Output reuse: signbit | 8 × 3, float64 | 258.3 | 104.1 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 334.0 | 2.49× faster |
| minimum | 3 elements | 269.4 | 108.0 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,277.1 | 912.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| transpose | 1 × 3 | 239.0 | 95.6 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,416.0 | 2.50× faster |
| integer pow | 3 elements, int64 | 262.4 | 104.9 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| unravel index | 3 elements | 459.6 | 183.7 | 2.50× faster |
| integer power | 3 elements, int64 | 262.2 | 104.8 | 2.50× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,418.7 | 566.6 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 166.0 | 2.51× faster |
| unique: return counts | 512 elements | 7,495.9 | 2,979.1 | 2.52× faster |
| Output reuse: isinf | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,568.7 | 3,795.8 | 2.52× faster |
| integer operator.add | 3 elements, int64 | 279.2 | 110.6 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| arccos | 3 elements | 242.0 | 95.8 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,375.0 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 258.3 | 102.1 | 2.53× faster |
| column stack | 1,024 elements | 1,860.8 | 735.2 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,958.3 | 2,747.9 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 312.5 | 2.53× faster |
| count nonzero | 3 elements | 166.5 | 65.6 | 2.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.6 | 270.9 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,481.2 | 579.2 | 2.56× faster |
| hypot | 3 elements | 265.2 | 103.7 | 2.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,270.8 | 887.5 | 2.56× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 245.9 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 266.7 | 104.2 | 2.56× faster |
| integer floor divide | 3 elements, int64 | 261.8 | 102.2 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| squared distance | 1,024 elements | 984.8 | 383.4 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| tan | 3 elements | 243.6 | 94.7 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 291.5 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.2 | 108.3 | 2.58× faster |
| nonzero | 3 elements | 337.9 | 131.0 | 2.58× faster |
| bitwise xor | 3 elements | 262.7 | 101.6 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,208.5 | 2.59× faster |
| cos | 3 elements | 240.1 | 92.8 | 2.59× faster |
| logical and | 3 elements | 271.0 | 104.5 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,091.6 | 420.9 | 2.59× faster |
| sin | 3 elements | 242.4 | 93.4 | 2.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 416.7 | 160.5 | 2.60× faster |
| bitwise and | 3 elements | 264.6 | 101.8 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 541.0 | 208.0 | 2.60× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.8 | 93.7 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,625.0 | 4,083.0 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 541.5 | 208.0 | 2.60× faster |
| bitwise or | 3 elements | 263.0 | 101.0 | 2.60× faster |
| integer mod | 3 elements, int64 | 261.8 | 100.4 | 2.61× faster |
| integer less equal | 3 elements, int64 | 266.1 | 101.9 | 2.61× faster |
| integer remainder | 3 elements, int64 | 262.3 | 100.4 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 275.8 | 105.5 | 2.61× faster |
| invert | 3 elements | 236.3 | 90.3 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| result type | 1,024 elements | 134.6 | 51.4 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| result type | 3 elements | 134.8 | 51.4 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,416.5 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.3 | 250.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,209.0 | 3,875.0 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 280.6 | 106.4 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,750.0 | 2.64× faster |
| linalg.norm | 1,024 elements | 820.8 | 310.1 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,687.5 | 1,770.5 | 2.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.4 | 248.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,625.0 | 4,000.0 | 2.66× faster |
| copysign | 1,024 elements | 688.5 | 259.0 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,275.0 | 1,983.4 | 2.66× faster |
| integer negative | 3 elements, int64 | 238.2 | 89.5 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| isscalar | 1,024 elements | 460.4 | 172.7 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 666.5 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| unravel index | 1,024 elements | 1,853.1 | 694.4 | 2.67× faster |
| integer positive | 3 elements, int64 | 241.1 | 90.3 | 2.67× faster |
| searchsorted | 1,024 elements | 7,962.5 | 2,976.7 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.0 | 3,395.5 | 2.68× faster |
| 3D vector component-wise division | pre-existing rows | 273.7 | 102.3 | 2.68× faster |
| logical not | 3 elements | 247.5 | 92.5 | 2.68× faster |
| count nonzero | 1,024 elements | 502.1 | 187.5 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 3,791.5 | 2.68× faster |
| sign | 3 elements | 244.7 | 91.1 | 2.69× faster |
| positive | 3 elements | 242.4 | 90.2 | 2.69× faster |
| 2D vector component-wise division | pre-existing rows | 272.2 | 101.2 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 209.0 | 2.69× faster |
| less equal | 3 elements | 272.0 | 100.9 | 2.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 137.5 | 2.70× faster |
| integer absolute | 3 elements, int64 | 238.6 | 88.4 | 2.70× faster |
| isscalar | 3 elements | 463.8 | 171.7 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,167.0 | 2.71× faster |
| integer abs | 3 elements, int64 | 238.8 | 88.0 | 2.71× faster |
| bitwise invert | 3 elements | 240.5 | 88.6 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,645.5 | 3,167.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,104.5 | 3,334.0 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,083.0 | 2.73× faster |
| bitwise not | 3 elements | 242.4 | 88.7 | 2.73× faster |
| integer minimum | 3 elements, int64 | 262.6 | 96.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| integer not equal | 3 elements, int64 | 263.8 | 96.3 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,837.6 | 670.8 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 4,958.0 | 2.74× faster |
| operator.left shift | 3 elements | 279.9 | 101.9 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,838.2 | 669.2 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,292.0 | 2.75× faster |
| integer operator.power | 3 elements, int64 | 275.3 | 100.2 | 2.75× faster |
| operator.right shift | 3 elements | 278.6 | 101.4 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| integer greater equal | 3 elements, int64 | 266.0 | 96.7 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,731.3 | 629.2 | 2.75× faster |
| integer greater | 3 elements, int64 | 265.0 | 96.3 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 354.1 | 2.75× faster |
| integer maximum | 3 elements, int64 | 263.0 | 95.5 | 2.75× faster |
| integer less | 3 elements, int64 | 267.2 | 97.0 | 2.75× faster |
| integer equal | 3 elements, int64 | 265.8 | 96.3 | 2.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.1 | 354.2 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 4,292.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,604.5 | 4,917.0 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,083.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,166.0 | 4,750.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| around.decimals | 3 elements | 1,412.3 | 509.4 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 3,166.0 | 2.78× faster |
| diag | 32 elements | 917.7 | 329.6 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.1 | 620.8 | 2.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,851.9 | 664.7 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,822.2 | 653.9 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.0 | 792.0 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,823.2 | 653.9 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| ix  | 1,024 elements | 1,316.6 | 470.3 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,041.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,250.0 | 4,729.5 | 2.80× faster |
| Output reuse: divide | 8 × 3, float64 | 398.0 | 141.6 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.1 | 312.5 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,834.8 | 650.1 | 2.82× faster |
| column stack | 3 elements | 1,067.1 | 377.3 | 2.83× faster |
| arange | 3 elements | 258.9 | 91.5 | 2.83× faster |
| Array method: sum | 1,024 elements | 592.0 | 209.2 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| stack | 1,024 elements | 1,565.0 | 552.5 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,862.5 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| Array method: astype | 1,024 elements | 648.6 | 228.5 | 2.84× faster |
| less | 3 elements | 272.8 | 95.8 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 270.5 | 2.85× faster |
| greater equal | 3 elements | 271.9 | 95.4 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 141.7 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 292.0 | 2.86× faster |
| greater | 3 elements | 271.5 | 95.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.7 | 83.5 | 2.86× faster |
| not equal | 3 elements | 271.9 | 95.1 | 2.86× faster |
| integer operator.remainder | 3 elements, int64 | 273.5 | 95.6 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,102.0 | 733.4 | 2.87× faster |
| bool | scalar 3 | 158.8 | 55.4 | 2.87× faster |
| floor divide | 1,024 elements | 5,147.4 | 1,793.2 | 2.87× faster |
| vstack | 3 elements | 1,157.7 | 403.1 | 2.87× faster |
| operator.floordiv | 3 elements | 279.8 | 97.4 | 2.87× faster |
| equal | 3 elements | 273.2 | 95.1 | 2.87× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,481.2 | 1,208.3 | 2.88× faster |
| bool | scalar 1,024 | 159.8 | 55.4 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 997.9 | 345.8 | 2.89× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 566.7 | 2.89× faster |
| sqrt | 3 elements | 235.2 | 81.5 | 2.89× faster |
| absolute | 3 elements | 241.4 | 83.6 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.5 | 750.0 | 2.89× faster |
| take | 1,024 elements | 2,845.8 | 982.5 | 2.90× faster |
| negative | 3 elements | 241.9 | 83.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| abs | 3 elements | 241.0 | 83.1 | 2.90× faster |
| ix  | 3 elements | 1,304.2 | 449.7 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 833.0 | 2.90× faster |
| round.decimals | 3 elements | 1,429.0 | 492.1 | 2.90× faster |
| 2D vector absolute value | pre-existing rows | 242.9 | 83.6 | 2.91× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 604.5 | 208.0 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.0 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 792.0 | 2.92× faster |
| squeeze | 1 × 3 | 189.8 | 65.0 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 658.4 | 225.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 279.7 | 95.3 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.7 | 95.6 | 2.94× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| matmul | 1,024 elements | 662.6 | 225.4 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.5 | 95.0 | 2.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,435.5 | 487.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| integer operator.less | 3 elements, int64 | 281.0 | 95.3 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,333.0 | 4,521.0 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 246.6 | 83.6 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 280.6 | 95.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 280.1 | 94.9 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 280.6 | 95.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,312.5 | 4,500.0 | 2.96× faster |
| operator.xor | 3 elements | 282.3 | 95.3 | 2.96× faster |
| random.uniform | 1,024 elements | 5,106.0 | 1,722.5 | 2.96× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,854.0 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 281.5 | 94.8 | 2.97× faster |
| Output reuse: subtract | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,333.0 | 2.97× faster |
| dot | 1,024 elements | 506.7 | 170.4 | 2.97× faster |
| fliplr | 1,024 elements | 224.4 | 75.4 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,916.5 | 4,333.0 | 2.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 316.7 | 2.99× faster |
| integer operator.positive | 3 elements, int64 | 252.3 | 84.4 | 2.99× faster |
| fliplr | 3 elements | 225.0 | 75.2 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| determinant | 32 × 32 | 4,802.1 | 1,603.2 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,542.0 | 3.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 604.2 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| array | 1,024 elements | 20,033.8 | 6,667.2 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,583.5 | 4,520.5 | 3.00× faster |
| linalg.det | 32 × 32 | 4,817.9 | 1,603.2 | 3.01× faster |
| integer operator.negative | 3 elements, int64 | 250.0 | 83.1 | 3.01× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,054.1 | 350.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.0 | 3.01× faster |
| 3D vector unary plus | pre-existing rows | 255.6 | 84.4 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,270.5 | 4,375.0 | 3.03× faster |
| 2D vector unary plus | pre-existing rows | 255.2 | 84.1 | 3.03× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 241.6 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,520.8 | 500.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,270.5 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 262.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,947.9 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,747.9 | 1,554.2 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,937.5 | 3,250.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,633.3 | 533.3 | 3.06× faster |
| floor | 3 elements | 238.7 | 77.9 | 3.06× faster |
| array equiv | 3 elements | 913.1 | 297.9 | 3.07× faster |
| diff | 1,024 elements | 1,304.8 | 425.6 | 3.07× faster |
| Array method: prod | 3 elements | 424.0 | 138.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 625.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,291.0 | 4,333.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.2 | 416.7 | 3.07× faster |
| inner | 1,024 elements | 600.0 | 195.2 | 3.07× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.7 | 135.4 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 792.0 | 3.08× faster |
| integer operator.invert | 3 elements, int64 | 252.7 | 82.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.4 | 245.9 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 537.5 | 3.09× faster |
| ceil | 3 elements | 241.0 | 77.9 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 250.2 | 80.7 | 3.10× faster |
| diag | 3 elements | 662.5 | 213.3 | 3.11× faster |
| sort | 3 elements, non-monotonic | 507.5 | 163.3 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 770.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 750.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,334.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| Output reuse: logical not | 512 × 3, float64 | 806.3 | 258.3 | 3.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,687.5 | 1,500.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| Array method: max | 3 elements | 385.2 | 123.0 | 3.13× faster |
| broadcast arrays | 3 elements | 753.3 | 240.2 | 3.14× faster |
| broadcast arrays | 1,024 elements | 753.3 | 240.2 | 3.14× faster |
| Array method: min | 3 elements | 386.5 | 123.2 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 941.7 | 300.0 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 583.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 583.0 | 3.15× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 291.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| less equal | 1,024 elements | 682.8 | 216.5 | 3.15× faster |
| Arguments: unique equal nan | 512 elements | 7,454.2 | 2,362.5 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 917.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 917.0 | 3.16× faster |
| flatnonzero | 3 elements | 580.6 | 183.7 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 500.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,283.0 | 720.1 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,229.2 | 387.5 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,297.9 | 1,983.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 583.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,875.0 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,104.5 | 2,854.5 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.0 | 542.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 1,083.0 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 1,083.0 | 3.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,316.7 | 1,037.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 625.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| distance | 1,024 elements | 1,314.0 | 410.3 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| hstack | 1,024 elements | 1,151.3 | 358.9 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 875.0 | 3.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 991.6 | 308.4 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.6 | 308.3 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,214.6 | 687.5 | 3.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 300.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 917.0 | 3.23× faster |
| positive | 1,024 elements | 641.2 | 198.7 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,277.1 | 704.2 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 345.8 | 3.24× faster |
| frombuffer.offset | 3 elements | 319.8 | 98.5 | 3.25× faster |
| eye | 32 × 32 | 978.5 | 301.3 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,125.0 | 3.26× faster |
| not equal | 1,024 elements | 680.1 | 208.6 | 3.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 683.4 | 3.26× faster |
| moveaxis | 1 × 3 | 1,547.7 | 474.2 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.0 | 4,084.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,666.7 | 816.7 | 3.27× faster |
| squared length | 1,024 elements | 522.8 | 160.1 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 229.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 322.3 | 98.5 | 3.27× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 229.2 | 3.27× faster |
| less | 1,024 elements | 681.6 | 208.2 | 3.27× faster |
| equal | 1,024 elements | 681.9 | 208.2 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.5 | 979.5 | 3.28× faster |
| greater | 1,024 elements | 682.8 | 208.4 | 3.28× faster |
| greater equal | 1,024 elements | 683.4 | 208.3 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,570.9 | 3.29× faster |
| random.rand | 3 elements | 364.8 | 111.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,406.2 | 1,339.9 | 3.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 616.7 | 187.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,312.5 | 4,041.5 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 189.5 | 3.30× faster |
| moveaxis | 16 × 64 | 1,561.0 | 472.7 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,083.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,160.8 | 4,276.4 | 3.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,937.5 | 3,000.0 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 959.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,020.5 | 3,916.0 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 958.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,125.0 | 3.33× faster |
| vecdot | 1,024 elements | 605.4 | 181.5 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 959.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,083.0 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,979.5 | 3,875.0 | 3.35× faster |
| array equal | 3 elements | 756.3 | 225.4 | 3.36× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,272.9 | 379.1 | 3.36× faster |
| array equiv | 1,024 elements | 1,368.3 | 406.5 | 3.37× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,229.1 | 1,541.6 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,979.0 | 583.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,731.3 | 1,391.7 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 625.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 708.0 | 208.0 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,143.7 | 335.5 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,270.5 | 958.0 | 3.41× faster |
| 3D vector negation | pre-existing rows | 258.3 | 75.6 | 3.42× faster |
| 2D vector negation | pre-existing rows | 257.6 | 75.3 | 3.42× faster |
| int64 | scalar 1,024 | 189.0 | 55.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| rollaxis | 1 × 3 | 389.6 | 113.7 | 3.43× faster |
| rollaxis | 16 × 64 | 389.6 | 113.7 | 3.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,354.5 | 1,270.5 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| full | 1,024 elements | 633.3 | 184.6 | 3.43× faster |
| trace | 32 × 32 | 689.0 | 200.8 | 3.43× faster |
| all | 1,024 elements | 1,483.5 | 432.3 | 3.43× faster |
| operator.matmul | 1,024 elements | 651.7 | 189.6 | 3.44× faster |
| int64 | scalar 3 | 190.2 | 55.2 | 3.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,760.5 | 2,539.6 | 3.45× faster |
| intp | scalar 1,024 | 187.9 | 54.4 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.5 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 625.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,720.6 | 496.2 | 3.47× faster |
| eye | 2 × 2 | 675.0 | 194.6 | 3.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,204.2 | 345.8 | 3.48× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 129.1 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 209.0 | 3.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.5 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 875.0 | 3.50× faster |
| intp | scalar 3 | 189.2 | 54.0 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 272.9 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,291.7 | 652.1 | 3.51× faster |
| logical or | 1,024 elements | 1,073.9 | 305.0 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 421.0 | 119.4 | 3.53× faster |
| Output reuse: stack | 8 × 3, float64 | 1,543.7 | 437.5 | 3.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,333.0 | 1,792.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,729.0 | 3,020.5 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.9 | 266.7 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 562.5 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,270.5 | 917.0 | 3.57× faster |
| Array method: any | 3 elements | 714.2 | 200.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 542.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 709.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,305.4 | 1,753.8 | 3.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,004.2 | 279.2 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 834.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,416.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| full like | 1,024 elements | 730.8 | 202.5 | 3.61× faster |
| divmod | 3 elements | 615.3 | 170.4 | 3.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,958.0 | 542.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 875.0 | 3.62× faster |
| diff | 3 elements | 1,115.8 | 307.7 | 3.63× faster |
| where | 1,024 elements | 1,044.3 | 287.8 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.0 | 1,709.0 | 3.63× faster |
| take | 3 elements | 574.6 | 158.1 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,758.3 | 1,308.3 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,218.8 | 1,983.4 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,041.5 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.5 | 1,687.5 | 3.64× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 804.2 | 220.8 | 3.64× faster |
| array equal | 1,024 elements | 1,221.0 | 335.2 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,039.6 | 6,593.8 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,987.5 | 6,577.1 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,225.1 | 1,979.2 | 3.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,229.5 | 3.66× faster |
| trace | 1 × 3 | 684.0 | 186.2 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.2 | 422.9 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 220.9 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,656.3 | 1,808.4 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 520.5 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,833.4 | 495.9 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,583.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 833.5 | 3.70× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,693.7 | 456.3 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,485.5 | 6,585.4 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,187.5 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,416.0 | 917.0 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,229.5 | 1,666.0 | 3.74× faster |
| Output reuse: less | 8 × 3, float64 | 420.8 | 112.5 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 420.8 | 112.5 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,516.7 | 6,552.1 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 709.0 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.8 | 237.5 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,097.9 | 1,881.2 | 3.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,291.5 | 1,667.0 | 3.77× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 110.4 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 916.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,541.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,937.5 | 1,562.5 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 791.0 | 208.0 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 875.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,129.2 | 6,591.6 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,270.5 | 854.5 | 3.83× faster |
| stack | 3 elements | 1,234.9 | 322.4 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,917.0 | 1,541.0 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,316.7 | 6,577.1 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,937.5 | 1,541.5 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.0 | 1,708.0 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,875.0 | 1,004.2 | 3.86× faster |
| ones | 1,024 elements | 704.6 | 182.4 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 522.7 | 135.3 | 3.86× faster |
| around | 1,024 elements | 764.2 | 197.7 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 916.0 | 3.87× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 562.5 | 145.5 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 916.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,431.2 | 6,577.1 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,687.5 | 3.88× faster |
| identity | 32 × 32 | 1,230.0 | 317.1 | 3.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 875.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,514.5 | 1,420.8 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,416.7 | 3.88× faster |
| expand dims | 1,024 elements | 894.2 | 230.0 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,539.5 | 6,566.7 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| isneginf | 1,024 elements | 1,131.3 | 290.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.0 | 135.3 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,875.0 | 1,500.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.3 | 129.8 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,459.0 | 1,645.5 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,562.5 | 1,416.5 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,895.5 | 1,500.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,563.0 | 1,666.5 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 531.9 | 135.0 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,593.7 | 404.2 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,917.0 | 1,500.0 | 3.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.8 | 245.8 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 458.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 500.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,395.5 | 3.97× faster |
| ravel multi index | 3 elements | 587.5 | 147.9 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,537.5 | 3.97× faster |
| expand dims | 3 elements | 907.7 | 228.3 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,145.5 | 1,042.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,666.0 | 417.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,375.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.7 | 136.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,520.5 | 875.0 | 4.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 875.0 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,562.5 | 1,375.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,541.0 | 4.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 461.3 | 113.7 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.9 | 136.0 | 4.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,020.5 | 4.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 553.4 | 136.1 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,154.1 | 283.4 | 4.07× faster |
| in-place mod | 1,024 elements | 2,041.0 | 500.0 | 4.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| round | 1,024 elements | 803.5 | 196.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,812.5 | 1,417.0 | 4.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 237.5 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,679.2 | 408.3 | 4.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 542.0 | 4.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,041.5 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,270.5 | 1,520.5 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.9 | 129.7 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 531.3 | 128.6 | 4.13× faster |
| Arguments: searchsorted right | 8 elements | 654.2 | 158.3 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,706.2 | 412.5 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 525.2 | 126.8 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 528.7 | 127.6 | 4.14× faster |
| broadcast shapes | 3 elements | 761.5 | 183.3 | 4.15× faster |
| broadcast shapes | 1,024 elements | 761.5 | 183.3 | 4.15× faster |
| argmax | 1,024 elements | 1,271.3 | 305.8 | 4.16× faster |
| fromiter | 1,024 elements | 11,812.7 | 2,839.6 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 233.4 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,618.7 | 4,689.9 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 458.0 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 667.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,380.0 | 1,045.2 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,291.5 | 1,500.0 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.5 | 4.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.5 | 834.0 | 4.20× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.8 | 131.6 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 231.3 | 4.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 834.0 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 518.3 | 122.7 | 4.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 542.0 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,363.3 | 322.5 | 4.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,410.4 | 333.4 | 4.23× faster |
| interp.unordered | 3 elements | 497.1 | 117.5 | 4.23× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 708.0 | 4.24× faster |
| ptp | 1,024 elements | 1,459.6 | 344.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 795.9 | 4.26× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,220.8 | 756.3 | 4.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.1 | 112.5 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 549.6 | 128.9 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 708.0 | 166.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 708.0 | 166.0 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 459.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,666.5 | 625.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,248.0 | 758.3 | 4.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 895.5 | 209.0 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 553.3 | 128.9 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,917.0 | 1,375.0 | 4.30× faster |
| integer divide | 3 elements, int64 | 550.1 | 127.7 | 4.31× faster |
| integer true divide | 3 elements, int64 | 549.7 | 127.6 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 19,901.7 | 4,617.3 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,291.5 | 1,458.0 | 4.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,158.3 | 500.0 | 4.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.4 | 181.2 | 4.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,170.9 | 270.8 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,459.0 | 2,187.5 | 4.32× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| array split | 1,024 elements | 3,425.6 | 791.3 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 487.5 | 4.34× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,158.3 | 266.7 | 4.34× faster |
| bincount | 1,024 elements | 1,526.5 | 350.6 | 4.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.6 | 187.5 | 4.36× faster |
| interp | 3 elements | 496.7 | 114.0 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 542.9 | 124.6 | 4.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,813.0 | 875.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 183.3 | 4.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 917.0 | 4.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.0 | 604.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 500.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,191.7 | 947.9 | 4.42× faster |
| Array method: sum | 3 elements | 391.8 | 88.6 | 4.42× faster |
| identity | 2 × 2 | 920.8 | 208.1 | 4.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 875.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,541.5 | 1,250.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| split | 1,024 elements | 3,769.2 | 846.7 | 4.45× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 612.5 | 137.5 | 4.45× faster |
| meshgrid | two 3-element vectors | 5,760.2 | 1,290.4 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,977.1 | 1,112.5 | 4.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 470.9 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 542.0 | 4.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 917.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 916.5 | 4.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.0 | 875.0 | 4.52× faster |
| integer operator.true divide | 3 elements, int64 | 552.3 | 121.9 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 542.0 | 4.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.0 | 917.0 | 4.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,208.5 | 4.55× faster |
| array split | 3 elements | 2,963.8 | 650.2 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,667.0 | 584.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.0 | 584.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,369.2 | 299.6 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 583.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.5 | 291.5 | 4.57× faster |
| broadcast to | 3 elements | 1,361.7 | 297.3 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,385.4 | 302.1 | 4.59× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 312.5 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 458.6 | 99.6 | 4.60× faster |
| prod | 1,024 elements | 2,114.4 | 458.3 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 459.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| full | 3 elements | 470.4 | 101.5 | 4.63× faster |
| indices | 32 × 32 | 2,025.6 | 436.7 | 4.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 2,208.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 625.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| split | 3 elements | 3,292.3 | 705.0 | 4.67× faster |
| ones like | 1,024 elements | 854.2 | 182.5 | 4.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,595.8 | 554.2 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 333.5 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,147.9 | 458.3 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D vector addition | existing row, tuple as left operand | 463.3 | 98.5 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 461.0 | 98.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,333.0 | 708.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,750.0 | 584.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 687.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 792.0 | 167.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 958.0 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,262.5 | 475.0 | 4.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,868.7 | 1,441.7 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.5 | 958.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 500.0 | 4.79× faster |
| vecdot | 3 elements | 459.2 | 95.8 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,158.3 | 450.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,733.3 | 6,795.9 | 4.82× faster |
| zeros like | 1,024 elements | 796.3 | 165.2 | 4.82× faster |
| full like | 3 elements | 574.8 | 119.2 | 4.82× faster |
| matmul | 3 elements | 520.4 | 107.9 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 448.2 | 92.9 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 500.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 806.3 | 166.7 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| where | 3 elements | 520.7 | 107.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.1 | 591.7 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,887.5 | 1,004.1 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 483.1 | 98.9 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,630.0 | 537.9 | 4.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,885.5 | 589.5 | 4.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| nonzero | 1,024 elements | 2,382.5 | 486.0 | 4.90× faster |
| 2D vector addition | existing row, tuple as right operand | 461.0 | 94.0 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,029.1 | 6,729.2 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.5 | 541.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 917.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 484.8 | 98.3 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 625.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 450.0 | 90.7 | 4.96× faster |
| repeat | 3 elements | 554.2 | 111.5 | 4.97× faster |
| 2D vector subtraction | existing row, tuple as right operand | 456.0 | 91.7 | 4.97× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 162.5 | 4.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,556.2 | 312.5 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 472.3 | 94.7 | 4.99× faster |
| std | 1,024 elements | 5,317.3 | 1,066.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 312.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| remainder | 1,024 elements | 5,199.5 | 1,036.9 | 5.01× faster |
| 3D vector addition | existing row, tuple as left operand | 487.3 | 97.0 | 5.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 458.2 | 91.0 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,689.6 | 5,881.3 | 5.05× faster |
| mod | 1,024 elements | 5,236.4 | 1,036.8 | 5.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 625.0 | 5.07× faster |
| sum | 1,024 elements | 1,070.1 | 211.1 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 541.5 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| Arguments: take clip | 512 × 3, float64 | 4,472.9 | 879.2 | 5.09× faster |
| 3D vector addition | existing row, tuple as right operand | 483.7 | 94.9 | 5.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 787.5 | 154.1 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,862.5 | 558.3 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 473.5 | 92.3 | 5.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,266.7 | 441.7 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 479.3 | 93.2 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 1,917.0 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,937.5 | 1,917.0 | 5.18× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 583.5 | 5.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 482.3 | 92.5 | 5.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,310.4 | 5,775.0 | 5.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,662.5 | 316.6 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 458.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 303.4 | 57.5 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| integer operator.matmul | 3 elements, int64 | 503.3 | 95.2 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 542.0 | 5.30× faster |
| amin | 1,024 elements | 930.7 | 175.4 | 5.31× faster |
| clip | 1,024 elements | 1,890.4 | 356.1 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,438.0 | 459.0 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.5 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| Output reuse: stack | 512 × 3, float64 | 6,166.7 | 1,154.1 | 5.34× faster |
| amax | 1,024 elements | 938.8 | 175.5 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,856.3 | 533.3 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,459.0 | 459.0 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,792.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 291.5 | 5.36× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,854.2 | 345.8 | 5.36× faster |
| rad2deg | 1,024 elements | 1,280.8 | 238.6 | 5.37× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.8 | 283.3 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,354.5 | 250.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.5 | 291.5 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 291.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 834.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,459.0 | 1,000.0 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 542.0 | 5.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 542.0 | 5.46× faster |
| degrees | 1,024 elements | 1,283.2 | 235.0 | 5.46× faster |
| Array method: any | 1,024 elements | 1,095.0 | 200.2 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 708.4 | 129.2 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.1 | 5.49× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,510.4 | 275.0 | 5.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,444.0 | 1,533.3 | 5.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,875.0 | 1,792.0 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.1 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 437.5 | 5.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 437.5 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 625.0 | 5.53× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,525.0 | 275.0 | 5.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 417.0 | 5.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,479.5 | 625.0 | 5.57× faster |
| interp.unordered | 1,024 elements | 51,930.0 | 9,322.5 | 5.57× faster |
| Array method: all | 3 elements | 678.3 | 121.5 | 5.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.8 | 316.7 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| ravel multi index | 1,024 elements | 3,565.4 | 635.8 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 541.5 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 133.4 | 5.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,433.4 | 431.3 | 5.64× faster |
| linspace: dtype=float64 | 512 samples | 3,033.4 | 537.5 | 5.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 542.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: sum | 8 × 3, float64 | 1,187.5 | 208.4 | 5.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 708.0 | 5.71× faster |
| Output reuse: amin | 512 × 3, float64 | 6,666.7 | 1,162.5 | 5.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 250.0 | 5.75× faster |
| Array method: mean | 3 elements | 1,169.0 | 202.9 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.0 | 5.77× faster |
| deg2rad | 1,024 elements | 1,257.8 | 217.6 | 5.78× faster |
| argmax | 3 elements | 598.3 | 103.5 | 5.78× faster |
| radians | 1,024 elements | 1,280.0 | 221.4 | 5.78× faster |
| argmin | 3 elements | 597.7 | 103.3 | 5.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,431.2 | 762.5 | 5.81× faster |
| tile | 1,024 elements | 1,846.0 | 317.5 | 5.81× faster |
| fabs | 1,024 elements | 1,261.0 | 216.5 | 5.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,125.0 | 708.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.5 | 417.0 | 5.90× faster |
| argwhere | 1,024 elements | 3,768.2 | 638.3 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,458.0 | 416.0 | 5.91× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,139.6 | 529.2 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 667.0 | 5.93× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| inner | 3 elements | 460.6 | 76.9 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| searchsorted | 3 elements | 558.3 | 93.1 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 458.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 541.0 | 6.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.8 | 193.8 | 6.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 417.0 | 6.04× faster |
| unique: return index | 512 elements | 13,627.1 | 2,254.1 | 6.05× faster |
| operator.matmul | 3 elements | 503.1 | 83.1 | 6.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,195.8 | 362.5 | 6.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 500.0 | 6.08× faster |
| hstack | 3 elements | 829.9 | 136.0 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.0 | 1,000.0 | 6.10× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.8 | 200.0 | 6.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 8,008.4 | 1,308.3 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,558.4 | 416.6 | 6.14× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,229.2 | 362.5 | 6.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,425.0 | 391.7 | 6.19× faster |
| in-place bitwise or | 3 elements | 520.5 | 84.0 | 6.20× faster |
| around | 3 elements | 605.8 | 97.7 | 6.20× faster |
| argsort | 3 elements, non-monotonic | 735.4 | 118.5 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 154.2 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 417.0 | 6.25× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.8 | 283.4 | 6.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,959.0 | 792.0 | 6.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,645.8 | 262.5 | 6.27× faster |
| Output reuse: amax | 8 × 3, float64 | 1,256.2 | 200.0 | 6.28× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 162.5 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,104.1 | 175.0 | 6.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 458.0 | 6.37× faster |
| mean | 1,024 elements | 1,532.1 | 240.2 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.5 | 209.0 | 6.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 229.5 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 416.5 | 6.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,341.6 | 6.48× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 864.6 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,250.0 | 191.6 | 6.52× faster |
| Output reuse: all | 8 × 3, float64 | 1,197.9 | 183.3 | 6.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 229.5 | 6.54× faster |
| linspace: dtype=int64 | 512 samples | 3,795.8 | 579.2 | 6.55× faster |
| unique: return index | 8 elements | 2,595.9 | 395.9 | 6.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,204.2 | 183.4 | 6.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 625.0 | 6.57× faster |
| dot | 3 elements | 362.6 | 55.2 | 6.57× faster |
| 3D vector dot product | pre-existing rows | 364.3 | 55.2 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,896.0 | 437.5 | 6.62× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 54.5 | 6.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 792.0 | 6.71× faster |
| ones | 3 elements | 538.4 | 80.2 | 6.71× faster |
| diagflat | 32 elements | 2,515.4 | 372.5 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,531.2 | 666.7 | 6.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 416.0 | 6.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 937.5 | 137.5 | 6.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 250.0 | 6.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,145.5 | 458.0 | 6.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.9 | 137.5 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,383.3 | 2,937.5 | 6.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 254.2 | 6.97× faster |
| ones like | 3 elements | 688.3 | 98.5 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.5 | 7.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.0 | 458.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| 3D vector squared length | pre-existing rows | 380.4 | 54.1 | 7.03× faster |
| squared length | 3 elements | 381.4 | 54.1 | 7.05× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.0 | 209.0 | 7.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 459.0 | 7.08× faster |
| isclose | 1,024 elements | 9,467.9 | 1,335.4 | 7.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,881.3 | 1,816.7 | 7.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.9 | 133.4 | 7.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| round | 3 elements | 610.5 | 85.8 | 7.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,164.6 | 304.2 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 379.5 | 53.3 | 7.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| argmin | 1,024 elements | 1,269.0 | 176.5 | 7.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,625.0 | 1,754.1 | 7.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 459.0 | 7.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,637.5 | 1,750.0 | 7.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,125.0 | 292.0 | 7.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,770.5 | 792.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,125.0 | 291.5 | 7.29× faster |
| linspace: dtype=bool | 512 samples | 3,435.4 | 470.8 | 7.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,523.0 | 341.7 | 7.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 270.5 | 7.39× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,472.9 | 333.3 | 7.42× faster |
| outer | 3 elements | 1,062.1 | 142.5 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,854.5 | 1,583.0 | 7.49× faster |
| allclose | 1,024 elements | 10,471.9 | 1,398.1 | 7.49× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,543.7 | 204.2 | 7.56× faster |
| ptp | 3 elements | 1,279.8 | 168.8 | 7.58× faster |
| linspace: dtype=int64 | 8 samples | 3,033.3 | 400.0 | 7.58× faster |
| isposinf | 1,024 elements | 1,446.2 | 190.2 | 7.60× faster |
| linspace: dtype=float64 | 8 samples | 2,602.1 | 341.7 | 7.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 459.0 | 7.63× faster |
| cumsum | 3 elements | 828.1 | 108.5 | 7.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,543.8 | 202.0 | 7.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,417.0 | 708.0 | 7.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,856.2 | 372.9 | 7.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,900.0 | 2,691.7 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,087.9 | 522.9 | 7.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 458.0 | 7.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,173.5 | 149.3 | 7.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,292.0 | 416.5 | 7.90× faster |
| Output reuse: isneginf | 8 × 3, float64 | 825.0 | 104.1 | 7.93× faster |
| Arguments: interp period | 8 elements | 5,556.3 | 698.0 | 7.96× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 120.9 | 7.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 417.0 | 7.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.8 | 8.07× faster |
| random.uniform | 3 elements | 1,072.9 | 132.5 | 8.10× faster |
| outer | 1,024 elements | 8,507.1 | 1,050.6 | 8.10× faster |
| squared distance | 3 elements | 627.8 | 77.4 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 626.8 | 77.2 | 8.12× faster |
| isneginf | 3 elements | 781.2 | 95.6 | 8.17× faster |
| zeros like | 3 elements | 635.4 | 77.6 | 8.19× faster |
| prod | 3 elements | 826.2 | 100.6 | 8.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,677.1 | 204.2 | 8.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,210.4 | 510.4 | 8.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 292.0 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.5 | 209.0 | 8.28× faster |
| indices | 2 × 2 | 1,456.0 | 174.0 | 8.37× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,712.5 | 204.1 | 8.39× faster |
| cross | 1,024 × 3 | 15,023.5 | 1,789.1 | 8.40× faster |
| 2D vector squared distance | pre-existing rows | 624.0 | 74.2 | 8.41× faster |
| linspace: retstep=True | 512 samples | 2,850.0 | 337.5 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| diagflat | 3 elements | 2,232.3 | 264.2 | 8.45× faster |
| linspace: endpoint=False | 512 samples | 2,645.8 | 312.5 | 8.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.5 | 375.0 | 8.50× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,493.8 | 645.9 | 8.51× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 458.4 | 8.51× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,135.4 | 133.4 | 8.51× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,245.8 | 145.8 | 8.54× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,112.5 | 129.2 | 8.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,875.0 | 1,375.0 | 8.64× faster |
| linspace: dtype=bool | 8 samples | 2,777.1 | 320.8 | 8.66× faster |
| any | 3 elements | 1,077.5 | 123.8 | 8.70× faster |
| cumprod | 3 elements | 819.1 | 94.1 | 8.70× faster |
| linspace: retstep=True | 8 samples | 2,429.1 | 272.9 | 8.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,150.0 | 348.0 | 9.05× faster |
| linspace: endpoint=False | 8 samples | 2,233.4 | 245.9 | 9.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 458.0 | 9.10× faster |
| interp.periodic | 3 elements | 5,171.5 | 564.4 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 459.0 | 9.17× faster |
| 3D vector distance | pre-existing rows | 956.9 | 103.3 | 9.26× faster |
| distance | 3 elements | 965.6 | 103.7 | 9.31× faster |
| amax | 3 elements | 834.2 | 88.0 | 9.48× faster |
| sum | 3 elements | 861.2 | 90.5 | 9.52× faster |
| 2D vector distance | pre-existing rows | 952.8 | 100.1 | 9.52× faster |
| linspace | 1,024 elements | 3,000.6 | 311.8 | 9.62× faster |
| amin | 3 elements | 834.5 | 86.7 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,204.1 | 225.0 | 9.80× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,187.5 | 222.9 | 9.81× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,227.0 | 125.0 | 9.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.5 | 250.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,167.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.5 | 625.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,209.0 | 625.0 | 9.93× faster |
| clip | 3 elements | 1,168.2 | 116.9 | 9.99× faster |
| Output reuse: mean | 8 × 3, float64 | 2,129.2 | 212.5 | 10.02× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,841.7 | 183.4 | 10.04× faster |
| roll | 1,024 elements | 3,440.6 | 341.0 | 10.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 292.0 | 10.13× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,066.7 | 104.2 | 10.24× faster |
| isposinf | 3 elements | 992.5 | 95.6 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,542.0 | 625.0 | 10.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 167.0 | 10.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,562.5 | 625.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,625.0 | 625.0 | 10.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,735.4 | 158.3 | 10.96× faster |
| mean | 3 elements | 1,331.9 | 121.3 | 10.98× faster |
| linalg.norm | 3 elements | 680.1 | 61.7 | 11.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,350.0 | 666.7 | 11.02× faster |
| 3D vector length (norm) | pre-existing rows | 681.7 | 61.7 | 11.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.5 | 292.0 | 11.13× faster |
| 2D vector length (norm) | pre-existing rows | 680.9 | 60.7 | 11.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,583.5 | 584.0 | 11.27× faster |
| nansum | 3 elements, finite/NaN | 2,109.0 | 184.4 | 11.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,416.0 | 209.0 | 11.56× faster |
| interp | 1,024 elements | 4,847.9 | 416.9 | 11.63× faster |
| random.randint | 3 elements | 2,172.9 | 186.5 | 11.65× faster |
| any | 1,024 elements | 1,453.5 | 123.7 | 11.75× faster |
| all | 3 elements | 1,072.4 | 86.0 | 12.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,158.3 | 1,208.4 | 12.54× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,518.8 | 120.8 | 12.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,622.9 | 208.4 | 12.59× faster |
| unique: return counts | 8 elements | 4,387.5 | 345.8 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,834.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.5 | 12.81× faster |
| Output reuse: var | 8 × 3, float64 | 5,183.4 | 404.2 | 12.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,896.0 | 459.0 | 12.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,896.0 | 458.0 | 12.87× faster |
| linalg.det | 3 × 3 | 1,450.3 | 111.2 | 13.04× faster |
| determinant | 3 × 3 | 1,452.0 | 111.2 | 13.06× faster |
| roll | 3 elements | 3,235.4 | 245.2 | 13.19× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,700.0 | 2,323.0 | 13.22× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,675.0 | 575.0 | 13.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,470.9 | 408.4 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,209.0 | 459.0 | 13.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,209.0 | 458.0 | 13.56× faster |
| argwhere | 3 elements | 1,256.7 | 92.2 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,270.5 | 458.0 | 13.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,302.1 | 2,254.2 | 13.89× faster |
| tile | 3 elements | 1,589.8 | 114.4 | 13.90× faster |
| normalize | 3 elements | 1,074.3 | 76.4 | 14.06× faster |
| linspace | 3 elements | 2,266.4 | 160.5 | 14.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,312.5 | 375.0 | 14.17× faster |
| Arguments: unique equal nan | 8 elements | 4,395.9 | 306.3 | 14.35× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,683.3 | 2,320.9 | 14.51× faster |
| 3D vector normalization | pre-existing rows | 1,114.7 | 76.5 | 14.57× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,970.8 | 2,295.8 | 14.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,914.6 | 129.2 | 14.82× faster |
| 2D vector normalization | pre-existing rows | 1,114.4 | 74.9 | 14.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,304.2 | 356.3 | 14.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,302.9 | 1,831.3 | 14.91× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 333.0 | 15.20× faster |
| Arguments: unique options | 8 elements | 7,687.5 | 495.8 | 15.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,850.0 | 441.6 | 15.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,814.6 | 825.0 | 15.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,854.5 | 375.0 | 15.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,896.0 | 375.0 | 15.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,160.4 | 1,708.3 | 15.90× faster |
| Arguments: var correction | 8 × 3, float64 | 5,247.9 | 329.2 | 15.94× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,272.9 | 1,704.2 | 16.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 145.8 | 16.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 312.5 | 16.13× faster |
| nanmax | 3 elements, finite/NaN | 1,480.6 | 90.8 | 16.31× faster |
| nanmin | 3 elements, finite/NaN | 1,477.7 | 90.6 | 16.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.5 | 334.0 | 16.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,216.7 | 316.7 | 16.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,775.1 | 1,683.3 | 16.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,868.8 | 1,683.3 | 16.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,520.5 | 333.0 | 16.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,633.3 | 337.5 | 16.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.5 | 333.0 | 16.83× faster |
| Arguments: std correction | 8 × 3, float64 | 5,541.7 | 320.8 | 17.27× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,770.5 | 333.0 | 17.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,512.5 | 316.7 | 17.41× faster |
| random.seed | seed value | 1,513.1 | 86.7 | 17.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,839.5 | 1,445.9 | 17.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,895.8 | 1,439.6 | 17.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,225.1 | 1,412.5 | 18.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,437.5 | 1,412.5 | 18.72× faster |
| Array protocol: contains | 3 int64 elements | 972.5 | 50.4 | 19.30× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,793.7 | 691.7 | 19.94× faster |
| unique | 3 elements | 3,833.0 | 182.9 | 20.96× faster |
| unique | 1,024 elements | 13,601.3 | 521.3 | 26.09× faster |
| std | 3 elements | 4,613.3 | 172.1 | 26.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,008.3 | 579.2 | 27.64× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,203.5 | 1,304.0 | 28.53× faster |
| unique: axis=0, return index | 8 × 2 | 12,983.3 | 437.5 | 29.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,164.6 | 600.0 | 30.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,002.1 | 5,410.4 | 31.79× faster |
| unique: axis=0, return counts | 512 × 2 | 126,875.0 | 3,902.0 | 32.52× faster |
| unique: axis=0, return counts | 8 × 2 | 14,695.9 | 441.7 | 33.27× faster |
| isclose | 3 elements | 7,205.4 | 209.8 | 34.34× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,512.5 | 3,998.0 | 35.40× faster |
| unique: axis=0, return index | 512 × 2 | 134,477.1 | 3,391.7 | 39.65× faster |
| allclose | 3 elements | 8,142.1 | 120.2 | 67.74× faster |
| 3D vector cross product | pre-existing rows | 9,580.3 | 81.2 | 117.98× faster |
| cross | 3 elements | 9,575.5 | 81.1 | 118.07× faster |
| Array protocol: repr | 3 int64 elements | 9,985.8 | 81.8 | 122.08× faster |
| coplanar | 4 points | 11,535.8 | 48.5 | 237.85× faster |
| coplanar | 1,024 points | 680,344.6 | 1,061.5 | 640.93× faster |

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

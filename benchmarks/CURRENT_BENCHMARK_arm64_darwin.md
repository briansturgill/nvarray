# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:28 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 58.5 | 60.6 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,754.0 | 2,834.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,975.0 | 4,016.7 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 59.4 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 58.5 | 58.5 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,837.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 213.1 | 208.2 | 1.02× faster |
| Output reuse: exp | 8 × 3, float64 | 312.5 | 304.2 | 1.03× faster |
| Array method: reshape | 1,024 elements | 148.8 | 143.8 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 205.9 | 195.9 | 1.05× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 112.9 | 103.3 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,708.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,760.8 | 10,596.7 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.5 | 6,875.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,222.3 | 46,432.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,468.1 | 51,218.1 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,601.0 | 58,053.7 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,539.6 | 38,209.8 | 1.17× faster |
| Array method: transpose | 1,024 elements | 154.0 | 131.9 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,254.3 | 1,073.9 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 6,417.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 153.5 | 129.8 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,271.0 | 18,792.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 18,625.0 | 1.19× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,687.5 | 8,725.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,350.0 | 5,137.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,271.5 | 5,861.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 166.9 | 133.5 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.7 | 333.3 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 1,353.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,825.0 | 5,362.5 | 1.27× faster |
| Array method: reshape | 3 elements | 149.1 | 117.1 | 1.27× faster |
| Array method: ravel | 3 elements | 102.3 | 79.4 | 1.29× faster |
| Array method: ravel | 1,024 elements | 102.3 | 79.4 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.0 | 103.3 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 7,416.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 577.1 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 245.0 | 181.8 | 1.35× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 729.5 | 541.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,391.6 | 11,337.5 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,418.7 | 11,337.5 | 1.36× faster |
| Output reuse: cos | 512 × 3, float64 | 3,777.1 | 2,777.1 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,602.0 | 11,441.7 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,667.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,833.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,000.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,482.7 | 1,077.3 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 6,791.0 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 7,417.0 | 1.39× faster |
| float64 | scalar 1,024 | 86.7 | 62.1 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,250.0 | 1.40× faster |
| float64 | scalar 3 | 87.3 | 61.7 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,787.5 | 2,666.7 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,070.7 | 1,439.1 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 6,208.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 417.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,166.0 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 4,716.7 | 3,214.6 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 354.5 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 829.2 | 564.6 | 1.47× faster |
| empty | 1,024 elements | 151.2 | 102.8 | 1.47× faster |
| Output reuse: log10 | 8 × 3, float64 | 331.2 | 225.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 792.0 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,333.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,600.8 | 1,080.6 | 1.48× faster |
| log | 1,024 elements | 3,250.8 | 2,184.4 | 1.49× faster |
| atleast 1d | 3 elements | 160.2 | 107.3 | 1.49× faster |
| true divide | 1,024 elements | 499.1 | 333.5 | 1.50× faster |
| frombuffer.writable | 3 elements | 139.4 | 93.1 | 1.50× faster |
| divide | 1,024 elements | 500.3 | 333.7 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,614.2 | 1,076.6 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 8,187.5 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.2 | 550.0 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.4 | 220.9 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,748.0 | 2,483.3 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 220.8 | 1.51× faster |
| atleast 1d | 1,024 elements | 160.8 | 106.5 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 140.4 | 92.9 | 1.51× faster |
| Output reuse: log2 | 8 × 3, float64 | 329.1 | 216.6 | 1.52× faster |
| cos | 1,024 elements | 2,853.1 | 1,872.2 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,762.5 | 3,116.6 | 1.53× faster |
| sqrt | 1,024 elements | 600.4 | 392.4 | 1.53× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 179.2 | 1.53× faster |
| nvarray | 1,024 elements | 250.1 | 162.8 | 1.54× faster |
| logical xor | 1,024 elements | 991.1 | 644.7 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,125.0 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,896.0 | 8,375.0 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,375.0 | 891.7 | 1.54× faster |
| flip | 1,024 elements | 272.7 | 176.2 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 417.0 | 1.55× faster |
| sin | 1,024 elements | 2,785.5 | 1,798.3 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 7,625.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 7,792.0 | 1.56× faster |
| repeat | 1,024 elements | 1,280.8 | 822.5 | 1.56× faster |
| flip | 3 elements | 273.8 | 175.8 | 1.56× faster |
| log2 | 1,024 elements | 3,301.2 | 2,115.6 | 1.56× faster |
| iterable | 3 elements | 92.5 | 59.2 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| iterable | 1,024 elements | 92.7 | 59.2 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 216.7 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 208.4 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 395.5 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.8 | 218.8 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 6,187.5 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,187.5 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 316.7 | 200.0 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 204.2 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.4 | 566.7 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,208.0 | 2,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,333.0 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 279.2 | 1.61× faster |
| isnan | 1,024 elements | 379.8 | 235.6 | 1.61× faster |
| Output reuse: sign | 512 × 3, float64 | 1,050.0 | 650.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,166.0 | 1,958.0 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,202.1 | 3,212.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,333.5 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| var | 1,024 elements | 5,093.3 | 3,116.5 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 6,333.5 | 1.63× faster |
| Output reuse: sin | 8 × 3, float64 | 320.8 | 195.9 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,584.0 | 8,292.0 | 1.64× faster |
| log10 | 1,024 elements | 3,575.2 | 2,181.5 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,762.5 | 1.64× faster |
| maximum | 1,024 elements | 510.5 | 311.2 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,125.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 362.5 | 220.8 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,204.1 | 733.4 | 1.64× faster |
| isinf | 1,024 elements | 385.0 | 234.0 | 1.65× faster |
| pow | 3 elements | 277.3 | 167.7 | 1.65× faster |
| power | 3 elements | 277.3 | 167.7 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.4 | 2,841.6 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.3 | 1,270.8 | 1.66× faster |
| var | 3 elements | 4,335.2 | 2,611.5 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 1,938.9 | 1,167.1 | 1.66× faster |
| array | 3 elements | 229.2 | 137.8 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| expm1 | 1,024 elements | 3,232.7 | 1,935.8 | 1.67× faster |
| Array method: flatten | 1,024 elements | 346.6 | 207.5 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 445.8 | 266.7 | 1.67× faster |
| minimum | 1,024 elements | 512.7 | 306.2 | 1.67× faster |
| sqrt out | 512 elements | 433.3 | 258.3 | 1.68× faster |
| sinh | 1,024 elements | 3,498.5 | 2,085.2 | 1.68× faster |
| zeros | 3 elements | 130.3 | 77.3 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 433.3 | 256.3 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 541.5 | 1.69× faster |
| Array method: copy | 1,024 elements | 343.3 | 202.4 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| nvarray | 3 elements | 129.5 | 76.1 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,604.0 | 6,208.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.2 | 162.5 | 1.72× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.3 | 208.3 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 452.1 | 262.5 | 1.72× faster |
| ndim | 1,024 elements | 121.7 | 70.4 | 1.73× faster |
| trunc | 1,024 elements | 408.5 | 235.4 | 1.74× faster |
| ndim | 3 elements | 121.7 | 70.0 | 1.74× faster |
| round.decimals | 1,024 elements | 1,934.8 | 1,109.6 | 1.74× faster |
| around.decimals | 1,024 elements | 1,931.9 | 1,105.4 | 1.75× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 250.0 | 1.75× faster |
| arccos | 1,024 elements | 4,179.0 | 2,385.8 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.8 | 425.0 | 1.75× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 658.4 | 375.0 | 1.76× faster |
| empty | 3 elements | 124.0 | 70.6 | 1.76× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,233.3 | 3,545.9 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.1 | 370.9 | 1.76× faster |
| trunc | 3 elements | 237.1 | 134.4 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,067.5 | 1,733.8 | 1.77× faster |
| Array method: flatten | 3 elements | 178.7 | 101.0 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.0 | 6,208.0 | 1.77× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 666.7 | 375.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,066.6 | 5,652.1 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,604.5 | 2,583.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 439.6 | 245.9 | 1.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,485.4 | 3,066.7 | 1.79× faster |
| mod | 3 elements | 287.5 | 160.5 | 1.79× faster |
| logical not | 1,024 elements | 646.2 | 360.5 | 1.79× faster |
| sin out | 512 elements | 1,787.5 | 995.9 | 1.79× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,814.5 | 3,237.5 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| remainder | 3 elements | 288.0 | 160.0 | 1.80× faster |
| isfinite | 1,024 elements | 368.1 | 203.8 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,583.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,771.0 | 979.0 | 1.81× faster |
| Array method: copy | 3 elements | 175.1 | 96.6 | 1.81× faster |
| arctan | 1,024 elements | 3,983.7 | 2,196.3 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 583.4 | 320.9 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 375.0 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| where(condition): 1d | 8 elements | 266.7 | 145.8 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| concatenate | 1,024 elements | 697.1 | 380.2 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 352.1 | 191.7 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 383.3 | 208.3 | 1.84× faster |
| Output reuse: floor | 512 × 3, float64 | 445.8 | 241.7 | 1.84× faster |
| add | 1,024 elements | 464.0 | 251.2 | 1.85× faster |
| fmax | 1,024 elements | 505.0 | 273.1 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 166.6 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| fmin | 1,024 elements | 508.5 | 273.1 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 162.5 | 1.87× faster |
| diagonal | 1 × 3 | 404.4 | 215.0 | 1.88× faster |
| diagonal | 32 × 32 | 404.2 | 214.6 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 612.5 | 325.0 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| fromiter | 3 elements | 341.3 | 180.8 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 300.0 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.5 | 375.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.5 | 375.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.9 | 433.4 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.2 | 437.5 | 1.90× faster |
| multiply | 1,024 elements | 466.9 | 246.2 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 433.4 | 1.90× faster |
| subtract | 1,024 elements | 468.3 | 245.7 | 1.91× faster |
| square | 1,024 elements | 404.4 | 212.1 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 6,916.0 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 461.8 | 241.8 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,583.5 | 7,104.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,375.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 279.2 | 145.9 | 1.91× faster |
| tan | 1,024 elements | 3,564.9 | 1,862.6 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,416.0 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,666.6 | 3,481.2 | 1.92× faster |
| fmin.different | 1,024 elements | 484.0 | 251.5 | 1.92× faster |
| bincount | 3 elements | 235.0 | 122.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| rint | 1,024 elements | 401.5 | 207.7 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 323.0 | 166.7 | 1.94× faster |
| atleast 2d | 1,024 elements | 307.3 | 158.5 | 1.94× faster |
| log1p | 1,024 elements | 4,582.5 | 2,359.0 | 1.94× faster |
| right shift | 1,024 elements | 501.5 | 258.0 | 1.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,552.1 | 795.9 | 1.95× faster |
| Output reuse: concatenate | 8 × 3, float64 | 577.1 | 295.8 | 1.95× faster |
| atleast 2d | 3 elements | 302.9 | 155.2 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 846.2 | 432.6 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 531.3 | 270.8 | 1.96× faster |
| empty like | 3 elements | 178.3 | 90.8 | 1.96× faster |
| operator.right shift | 1,024 elements | 522.0 | 265.2 | 1.97× faster |
| sin out | 8 elements | 270.8 | 137.5 | 1.97× faster |
| bitwise or | 1,024 elements | 461.5 | 233.9 | 1.97× faster |
| size | 1,024 elements | 146.3 | 74.0 | 1.98× faster |
| bitwise and | 1,024 elements | 462.8 | 233.6 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,125.0 | 1.98× faster |
| left shift | 1,024 elements | 471.7 | 238.0 | 1.98× faster |
| size | 3 elements | 146.3 | 73.8 | 1.98× faster |
| fabs | 3 elements | 230.6 | 115.8 | 1.99× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 473.0 | 237.5 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| arcsinh | 3 elements | 251.0 | 125.8 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 354.5 | 2.00× faster |
| bitwise xor | 1,024 elements | 466.4 | 233.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 408.3 | 204.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,770.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 875.0 | 437.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 187.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 458.4 | 229.2 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 237.5 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 237.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,020.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| operator.left shift | 1,024 elements | 490.1 | 244.7 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| integer operator.subtract | 1,024 elements, int64 | 474.9 | 237.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 834.0 | 416.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| fmax | 3 elements | 267.3 | 133.1 | 2.01× faster |
| integer multiply | 1,024 elements, int64 | 739.8 | 366.9 | 2.02× faster |
| fmin | 3 elements | 268.8 | 133.1 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,248.1 | 1,111.7 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 1,500.0 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,445.9 | 2,191.7 | 2.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 422.9 | 208.3 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,233.7 | 1,099.7 | 2.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 262.5 | 129.2 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 266.6 | 2.03× faster |
| signbit | 1,024 elements | 348.3 | 170.8 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 425.0 | 208.4 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| copy | 1,024 elements | 445.8 | 217.7 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 170.8 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,622.7 | 789.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,627.5 | 790.0 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 411.7 | 199.5 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 410.3 | 198.2 | 2.07× faster |
| rad2deg | 3 elements | 229.2 | 110.5 | 2.07× faster |
| Array method: astype | 3 elements | 214.2 | 103.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,871.6 | 1,380.5 | 2.08× faster |
| degrees | 3 elements | 231.1 | 110.8 | 2.09× faster |
| power | 1,024 elements | 7,694.2 | 3,688.4 | 2.09× faster |
| pow | 1,024 elements | 7,696.8 | 3,688.1 | 2.09× faster |
| square | 3 elements | 232.1 | 111.0 | 2.09× faster |
| abs | 1,024 elements | 412.5 | 197.2 | 2.09× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.5 | 228.7 | 2.09× faster |
| absolute | 1,024 elements | 411.4 | 196.4 | 2.09× faster |
| arange | 1,024 elements | 437.9 | 209.0 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| reshape | 1,024 elements | 407.7 | 194.2 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 442.9 | 210.9 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 758.0 | 360.9 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 287.5 | 2.10× faster |
| arctan2 | 1,024 elements | 6,844.0 | 3,256.6 | 2.10× faster |
| divmod | 1,024 elements | 5,280.8 | 2,510.8 | 2.10× faster |
| radians | 3 elements | 229.5 | 109.0 | 2.11× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.5 | 228.1 | 2.11× faster |
| sqrt out | 8 elements | 245.9 | 116.7 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 375.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,459.0 | 2.11× faster |
| integer less equal | 1,024 elements, int64 | 445.8 | 210.9 | 2.11× faster |
| deg2rad | 3 elements | 230.6 | 109.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,292.0 | 1,083.0 | 2.12× faster |
| operator.xor | 1,024 elements | 483.1 | 228.2 | 2.12× faster |
| integer positive | 1,024 elements, int64 | 406.6 | 192.0 | 2.12× faster |
| integer greater | 1,024 elements, int64 | 448.3 | 211.6 | 2.12× faster |
| add | 3 elements | 273.8 | 129.2 | 2.12× faster |
| integer less | 1,024 elements, int64 | 446.8 | 210.8 | 2.12× faster |
| frombuffer | 3 elements | 156.9 | 73.8 | 2.13× faster |
| integer greater equal | 1,024 elements, int64 | 447.6 | 210.5 | 2.13× faster |
| arcsin | 3 elements | 242.1 | 113.8 | 2.13× faster |
| negative | 1,024 elements | 412.9 | 194.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,850.0 | 7,914.6 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| frombuffer | 1,024 elements | 157.1 | 73.7 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,625.0 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 236.7 | 110.5 | 2.14× faster |
| integer not equal | 1,024 elements, int64 | 452.7 | 211.0 | 2.15× faster |
| expm1 | 3 elements | 238.3 | 111.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,208.0 | 2.15× faster |
| rint | 3 elements | 231.5 | 107.5 | 2.15× faster |
| log1p | 3 elements | 240.6 | 111.7 | 2.15× faster |
| arctan | 3 elements | 240.8 | 111.7 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 602.0 | 279.1 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,584.0 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,268.7 | 1,977.1 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,837.5 | 850.0 | 2.16× faster |
| log | 3 elements | 241.5 | 111.7 | 2.16× faster |
| sinh | 3 elements | 240.2 | 111.0 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 422.0 | 195.0 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 766.6 | 354.2 | 2.16× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 279.1 | 2.16× faster |
| invert | 1,024 elements | 403.7 | 186.5 | 2.16× faster |
| bitwise not | 1,024 elements | 403.8 | 186.4 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer negative | 1,024 elements, int64 | 411.7 | 189.7 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 243.8 | 2.17× faster |
| ceil | 1,024 elements | 404.7 | 186.2 | 2.17× faster |
| subtract | 3 elements | 270.9 | 124.5 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,812.5 | 2,208.0 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 183.4 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,584.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 334.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.5 | 2.19× faster |
| sign | 1,024 elements | 982.2 | 448.1 | 2.19× faster |
| log2 | 3 elements | 237.9 | 108.5 | 2.19× faster |
| multiply | 3 elements | 272.9 | 124.3 | 2.20× faster |
| concatenate | 3 elements | 394.0 | 179.0 | 2.20× faster |
| integer add | 1,024 elements, int64 | 461.6 | 209.7 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 199.6 | 90.6 | 2.20× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.6 | 208.3 | 2.21× faster |
| integer operator.equal | 1,024 elements, int64 | 459.6 | 208.3 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,520.5 | 4,312.5 | 2.21× faster |
| bitwise invert | 1,024 elements | 411.8 | 186.4 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 454.2 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 368.7 | 166.6 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,292.0 | 2.21× faster |
| integer operator.less | 1,024 elements, int64 | 461.4 | 208.4 | 2.21× faster |
| floor divide | 3 elements | 284.6 | 128.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,875.0 | 4,458.0 | 2.22× faster |
| log10 | 3 elements | 241.0 | 108.7 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,334.0 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 479.8 | 216.3 | 2.22× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.5 | 189.1 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| fmin.different | 3 elements | 244.8 | 110.2 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.7 | 412.5 | 2.22× faster |
| floor | 1,024 elements | 405.3 | 182.3 | 2.22× faster |
| exp | 3 elements | 237.9 | 106.9 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,604.5 | 5,208.5 | 2.23× faster |
| empty like | 1,024 elements | 206.7 | 92.7 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,895.5 | 4,437.5 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,625.0 | 5,208.5 | 2.23× faster |
| Output reuse: negative | 8 × 3, float64 | 260.4 | 116.6 | 2.23× faster |
| integer operator.greater | 1,024 elements, int64 | 465.3 | 208.3 | 2.23× faster |
| random.rand | 1,024 elements | 3,769.6 | 1,687.5 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| integer operator.greater equal | 1,024 elements, int64 | 466.2 | 208.3 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,289.6 | 9,012.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 333.0 | 2.25× faster |
| logical xor | 3 elements | 274.1 | 121.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,292.0 | 2.26× faster |
| integer maximum | 1,024 elements, int64 | 522.6 | 231.4 | 2.26× faster |
| copysign | 3 elements | 259.8 | 115.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,125.0 | 2.26× faster |
| integer minimum | 1,024 elements, int64 | 523.8 | 231.8 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.9 | 127.3 | 2.26× faster |
| shape | 3 elements | 135.2 | 59.6 | 2.27× faster |
| shape | 1,024 elements | 134.8 | 59.4 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 459.0 | 2.27× faster |
| Array method: min | 1,024 elements | 479.8 | 211.2 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,833.5 | 5,208.0 | 2.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.3 | 208.6 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,834.0 | 5,187.5 | 2.28× faster |
| logical or | 3 elements | 276.3 | 121.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 266.7 | 116.7 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,506.9 | 1,968.5 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 423.0 | 184.7 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 1,292.0 | 2.29× faster |
| 2D vector addition | pre-existing rows | 284.3 | 124.1 | 2.29× faster |
| Array method: all | 1,024 elements | 1,072.7 | 467.9 | 2.29× faster |
| Array method: max | 1,024 elements | 478.9 | 208.7 | 2.29× faster |
| integer add | 3 elements, int64 | 268.7 | 117.0 | 2.30× faster |
| 3D vector addition | pre-existing rows | 285.1 | 124.0 | 2.30× faster |
| Output reuse: var | 512 × 3, float64 | 13,168.7 | 5,716.7 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,520.5 | 5,000.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 750.0 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| logical and | 1,024 elements | 1,079.6 | 467.6 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 333.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,208.0 | 2.31× faster |
| operator.divmod | 3 elements | 615.6 | 266.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,541.0 | 4,979.5 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 421.0 | 181.6 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,042.0 | 2.32× faster |
| signbit | 3 elements | 226.3 | 97.5 | 2.32× faster |
| Output reuse: sign | 8 × 3, float64 | 270.8 | 116.6 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.8 | 116.6 | 2.32× faster |
| isnan | 3 elements | 234.0 | 100.6 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,054.2 | 452.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.5 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D vector subtraction | pre-existing rows | 281.3 | 120.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 292.0 | 125.0 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,766.6 | 2,895.8 | 2.34× faster |
| divide | 3 elements | 267.0 | 114.1 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,958.0 | 5,104.5 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,208.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| 3D vector subtraction | pre-existing rows | 283.6 | 120.7 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 354.5 | 2.35× faster |
| vstack | 1,024 elements | 1,487.9 | 632.7 | 2.35× faster |
| true divide | 3 elements | 265.3 | 112.8 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,601.0 | 680.0 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,601.0 | 680.0 | 2.35× faster |
| isinf | 3 elements | 234.4 | 99.4 | 2.36× faster |
| isfinite | 3 elements | 235.4 | 99.8 | 2.36× faster |
| copy | 3 elements | 282.7 | 119.8 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 1,042.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,200.0 | 5,575.0 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 334.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.8 | 119.2 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,000.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,327.1 | 5,598.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 895.5 | 375.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,541.5 | 4,833.0 | 2.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,672.9 | 5,725.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,629.0 | 9,051.7 | 2.39× faster |
| arctan2 | 3 elements | 271.8 | 113.7 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.4 | 537.5 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,603.3 | 670.3 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,625.0 | 4,854.5 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| normalize | 1,024 elements | 1,467.6 | 611.9 | 2.40× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,202.1 | 5,504.2 | 2.40× faster |
| 3D vector component-wise multiplication | pre-existing rows | 288.6 | 120.3 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.4 | 108.3 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,750.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 604.0 | 250.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,000.0 | 2.42× faster |
| Output reuse: floor | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| integer multiply | 3 elements, int64 | 268.2 | 110.6 | 2.42× faster |
| unravel index | 3 elements | 465.4 | 191.9 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| integer subtract | 3 elements, int64 | 265.8 | 109.4 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 597.9 | 245.9 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,729.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| integer divmod | 3 elements, int64 | 609.1 | 249.9 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,145.5 | 3,750.0 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 333.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 245.8 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 104.1 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 264.6 | 108.3 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 916.5 | 375.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 834.0 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,404.1 | 573.0 | 2.45× faster |
| copysign | 1,024 elements | 705.8 | 287.3 | 2.46× faster |
| tan | 3 elements | 236.1 | 96.1 | 2.46× faster |
| reshape | 3 elements | 421.0 | 171.2 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 256.3 | 104.2 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,125.0 | 3,708.5 | 2.46× faster |
| Output reuse: signbit | 8 × 3, float64 | 256.2 | 104.1 | 2.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,917.0 | 4,833.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,729.5 | 1,917.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,791.5 | 3,562.5 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,745.8 | 5,566.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,812.5 | 5,581.3 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 254.2 | 2.48× faster |
| transpose | 16 × 64 | 239.0 | 96.5 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.0 | 4,625.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,833.5 | 3,562.5 | 2.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| transpose | 1 × 3 | 239.6 | 96.5 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,710.4 | 5,518.7 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,420.9 | 570.8 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,295.9 | 920.8 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,958.5 | 4,792.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 166.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.0 | 4,583.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| arccos | 3 elements | 239.6 | 95.7 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 166.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,875.0 | 2.51× faster |
| right shift | 3 elements | 265.7 | 105.8 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 433.4 | 2.52× faster |
| integer power | 3 elements, int64 | 265.0 | 105.2 | 2.52× faster |
| Output reuse: isnan | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Output reuse: isinf | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| column stack | 1,024 elements | 1,869.0 | 741.7 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,556.3 | 3,791.7 | 2.52× faster |
| sin | 3 elements | 235.3 | 93.3 | 2.52× faster |
| integer positive | 3 elements, int64 | 233.1 | 92.2 | 2.53× faster |
| unique: return counts | 512 elements | 7,564.6 | 2,987.5 | 2.53× faster |
| isscalar | 3 elements | 470.0 | 185.6 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 312.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 312.5 | 2.53× faster |
| integer pow | 3 elements, int64 | 265.8 | 104.9 | 2.53× faster |
| cos | 3 elements | 239.2 | 94.4 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| positive | 3 elements | 233.8 | 92.1 | 2.54× faster |
| Output reuse: isfinite | 8 × 3, float64 | 264.6 | 104.2 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 229.5 | 2.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,000.0 | 2,754.2 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,262.5 | 887.5 | 2.55× faster |
| left shift | 3 elements | 272.3 | 106.7 | 2.55× faster |
| integer operator.add | 3 elements, int64 | 282.5 | 110.3 | 2.56× faster |
| integer floor divide | 3 elements, int64 | 264.4 | 103.2 | 2.56× faster |
| logical not | 3 elements | 238.9 | 93.1 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,104.5 | 2,375.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| isscalar | 1,024 elements | 471.0 | 183.1 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.5 | 2.57× faster |
| count nonzero | 3 elements | 169.4 | 65.8 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.3 | 275.0 | 2.58× faster |
| squared distance | 1,024 elements | 985.7 | 382.7 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 252.1 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| integer mod | 1,024 elements, int64 | 1,841.9 | 710.7 | 2.59× faster |
| sign | 3 elements | 236.7 | 91.2 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 312.5 | 2.60× faster |
| arange | 3 elements | 268.8 | 103.3 | 2.60× faster |
| integer remainder | 1,024 elements, int64 | 1,837.0 | 705.4 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 141.7 | 2.62× faster |
| integer absolute | 3 elements, int64 | 233.3 | 89.1 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,416.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| integer remainder | 3 elements, int64 | 263.9 | 100.7 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 270.5 | 2.62× faster |
| integer mod | 3 elements, int64 | 263.5 | 100.4 | 2.62× faster |
| hypot | 3 elements | 276.1 | 105.2 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| result type | 3 elements | 134.5 | 51.1 | 2.63× faster |
| bitwise invert | 3 elements | 232.6 | 88.3 | 2.63× faster |
| integer abs | 3 elements, int64 | 235.3 | 89.3 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 917.0 | 2.64× faster |
| bitwise and | 3 elements | 265.3 | 100.6 | 2.64× faster |
| result type | 1,024 elements | 134.8 | 51.1 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,750.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 875.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 875.0 | 2.64× faster |
| unravel index | 1,024 elements | 1,879.6 | 710.6 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,583.0 | 4,000.0 | 2.65× faster |
| 3D vector component-wise division | pre-existing rows | 277.3 | 104.8 | 2.65× faster |
| integer negative | 3 elements, int64 | 231.4 | 87.4 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| logical and | 3 elements | 273.8 | 103.4 | 2.65× faster |
| linalg.norm | 1,024 elements | 821.4 | 310.1 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 154.1 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 254.1 | 95.9 | 2.65× faster |
| invert | 3 elements | 233.7 | 88.2 | 2.65× faster |
| nonzero | 3 elements | 354.8 | 133.7 | 2.65× faster |
| bitwise or | 3 elements | 267.5 | 100.7 | 2.66× faster |
| integer operator.multiply | 3 elements, int64 | 281.4 | 105.8 | 2.66× faster |
| bitwise xor | 3 elements | 267.9 | 100.7 | 2.66× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.4 | 154.2 | 2.66× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,852.7 | 696.0 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 3,833.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.5 | 1,750.0 | 2.67× faster |
| 2D vector component-wise division | pre-existing rows | 274.0 | 102.7 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| searchsorted | 1,024 elements | 8,117.5 | 3,033.7 | 2.68× faster |
| integer minimum | 3 elements, int64 | 266.5 | 99.5 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.2 | 104.2 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 334.0 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,312.5 | 1,981.3 | 2.68× faster |
| bitwise not | 3 elements | 232.5 | 86.7 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 281.2 | 104.7 | 2.69× faster |
| integer maximum | 3 elements, int64 | 266.3 | 99.1 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.0 | 3,791.5 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,667.0 | 3,959.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 959.0 | 2.69× faster |
| count nonzero | 1,024 elements | 516.5 | 191.5 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| operator.right shift | 3 elements | 281.2 | 103.7 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| sqrt | 3 elements | 226.8 | 83.6 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.5 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 273.4 | 100.5 | 2.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 358.4 | 2.72× faster |
| ix  | 1,024 elements | 1,304.4 | 479.4 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,818.4 | 667.4 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,208.0 | 3,375.0 | 2.73× faster |
| integer power | 1,024 elements, int64 | 1,817.4 | 666.1 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 4,333.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,333.0 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,741.7 | 635.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,166.5 | 3,333.0 | 2.75× faster |
| minimum | 3 elements | 274.1 | 99.6 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,829.3 | 663.1 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,739.6 | 629.2 | 2.76× faster |
| maximum | 3 elements | 273.5 | 98.8 | 2.77× faster |
| operator.left shift | 3 elements | 283.5 | 102.4 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 244.0 | 88.1 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,083.0 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,083.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| integer less | 3 elements, int64 | 266.1 | 95.8 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.0 | 792.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,833.5 | 3,166.5 | 2.79× faster |
| integer equal | 3 elements, int64 | 267.3 | 95.8 | 2.79× faster |
| negative | 3 elements | 235.3 | 84.3 | 2.79× faster |
| Array method: sum | 1,024 elements | 583.9 | 209.0 | 2.79× faster |
| round.decimals | 3 elements | 1,444.2 | 516.5 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 312.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,771.0 | 4,917.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| integer greater equal | 3 elements, int64 | 268.8 | 95.9 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,792.0 | 4,917.0 | 2.80× faster |
| around.decimals | 3 elements | 1,441.5 | 513.3 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 770.5 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| integer less equal | 3 elements, int64 | 269.3 | 95.5 | 2.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.3 | 312.5 | 2.82× faster |
| column stack | 3 elements | 1,080.0 | 382.9 | 2.82× faster |
| integer not equal | 3 elements, int64 | 270.2 | 95.7 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.6 | 2,866.7 | 2.83× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.1 | 495.8 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 575.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,854.5 | 3,125.0 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 248.8 | 87.8 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 249.8 | 88.1 | 2.84× faster |
| vstack | 3 elements | 1,162.7 | 410.0 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,042.0 | 2.84× faster |
| Output reuse: add | 8 × 3, float64 | 402.0 | 141.6 | 2.84× faster |
| integer greater | 3 elements, int64 | 273.7 | 96.4 | 2.84× faster |
| absolute | 3 elements | 238.4 | 83.9 | 2.84× faster |
| operator.floordiv | 3 elements | 284.8 | 100.2 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 237.2 | 83.4 | 2.84× faster |
| integer operator.remainder | 3 elements, int64 | 274.2 | 96.4 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,521.0 | 4,750.0 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 362.5 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 997.9 | 350.0 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 141.7 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,437.0 | 4,709.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,209.0 | 2.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.2 | 333.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| abs | 3 elements | 239.8 | 83.7 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 770.5 | 2.87× faster |
| less equal | 3 elements | 274.4 | 95.6 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 242.0 | 84.3 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 241.6 | 84.1 | 2.87× faster |
| bool | scalar 1,024 | 163.5 | 56.9 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,108.3 | 733.4 | 2.87× faster |
| stack | 1,024 elements | 1,584.0 | 550.6 | 2.88× faster |
| greater | 3 elements | 277.5 | 96.4 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| less | 3 elements | 277.3 | 96.2 | 2.88× faster |
| greater equal | 3 elements | 276.9 | 96.0 | 2.88× faster |
| floor divide | 1,024 elements | 5,181.9 | 1,795.9 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,167.0 | 750.0 | 2.89× faster |
| not equal | 3 elements | 276.9 | 95.8 | 2.89× faster |
| diag | 32 elements | 925.2 | 320.0 | 2.89× faster |
| bool | scalar 3 | 162.9 | 56.3 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| Arguments: index range | 8 × 3, float64 | 1,266.7 | 437.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.3 | 82.1 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| take | 1,024 elements | 2,904.8 | 998.8 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| matmul | 1,024 elements | 660.6 | 227.0 | 2.91× faster |
| equal | 3 elements | 278.6 | 95.7 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 625.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,208.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 750.0 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,464.6 | 1,187.5 | 2.92× faster |
| operator.xor | 3 elements | 285.8 | 97.9 | 2.92× faster |
| ix  | 3 elements | 1,308.0 | 446.2 | 2.93× faster |
| squeeze | 1 × 3 | 195.0 | 66.5 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| Arguments: ones like shape | 512 × 3, float64 | 985.5 | 335.5 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 244.9 | 83.3 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| integer operator.greater equal | 3 elements, int64 | 284.0 | 96.4 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,485.5 | 504.2 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 283.5 | 96.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 833.0 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 283.1 | 95.9 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 283.8 | 96.1 | 2.95× faster |
| Array method: astype | 1,024 elements | 657.2 | 222.5 | 2.95× faster |
| random.uniform | 1,024 elements | 5,100.8 | 1,725.6 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.7 | 95.6 | 2.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 320.8 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 285.7 | 96.4 | 2.96× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,854.0 | 2.97× faster |
| fliplr | 1,024 elements | 228.5 | 76.9 | 2.97× faster |
| integer operator.not equal | 3 elements, int64 | 286.0 | 96.1 | 2.98× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 558.4 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,062.5 | 2.98× faster |
| integer operator.greater | 3 elements, int64 | 286.5 | 95.8 | 2.99× faster |
| fliplr | 3 elements | 229.4 | 76.7 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 245.4 | 82.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,479.5 | 4,500.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,679.2 | 560.4 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 625.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,521.0 | 4,500.0 | 3.00× faster |
| dot | 1,024 elements | 509.3 | 169.5 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,034.4 | 6,662.5 | 3.01× faster |
| ceil | 3 elements | 234.0 | 77.7 | 3.01× faster |
| determinant | 32 × 32 | 4,817.6 | 1,599.1 | 3.01× faster |
| floor | 3 elements | 233.9 | 77.6 | 3.01× faster |
| Output reuse: minimum | 8 × 3, float64 | 414.6 | 137.5 | 3.02× faster |
| linalg.det | 32 × 32 | 4,829.7 | 1,598.3 | 3.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,145.5 | 3,021.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,167.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.9 | 245.8 | 3.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 3,000.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,747.9 | 1,560.4 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 958.0 | 3.04× faster |
| sort | 3 elements, non-monotonic | 518.3 | 170.2 | 3.05× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,520.5 | 1,812.5 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,952.1 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,771.0 | 4,521.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: searchsorted right | 512 elements | 675.0 | 220.9 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,146.0 | 4,292.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,792.0 | 4,500.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 625.0 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 583.5 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,437.5 | 792.0 | 3.08× faster |
| diff | 1,024 elements | 1,331.9 | 432.7 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 500.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,166.5 | 4,271.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 810.5 | 262.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| array equiv | 3 elements | 934.2 | 301.7 | 3.10× faster |
| diag | 3 elements | 659.6 | 212.9 | 3.10× faster |
| in-place bitwise xor | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| Arguments: full like shape | 512 × 3, float64 | 995.8 | 320.8 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,193.7 | 706.3 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 750.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,334.0 | 750.0 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 804.1 | 258.3 | 3.11× faster |
| random.rand | 3 elements | 343.7 | 110.4 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 235.4 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,437.5 | 4,312.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 4,312.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,458.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 958.0 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 1,083.0 | 3.16× faster |
| broadcast arrays | 3 elements | 767.7 | 243.1 | 3.16× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 356.2 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,198.0 | 695.9 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| flatnonzero | 3 elements | 587.9 | 185.8 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,256.2 | 712.5 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| inner | 1,024 elements | 611.5 | 192.9 | 3.17× faster |
| broadcast arrays | 1,024 elements | 770.8 | 243.1 | 3.17× faster |
| hypot | 1,024 elements | 2,290.8 | 722.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 310.8 | 97.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| Array method: max | 3 elements | 384.4 | 121.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 583.0 | 3.18× faster |
| Array method: min | 3 elements | 385.3 | 121.1 | 3.18× faster |
| in-place right shift | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 310.4 | 3.19× faster |
| Output reuse: clip | 8 × 3, float64 | 1,225.0 | 383.3 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 958.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,325.0 | 1,975.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| positive | 1,024 elements | 636.6 | 198.2 | 3.21× faster |
| eye | 32 × 32 | 984.0 | 306.3 | 3.21× faster |
| Arguments: unique equal nan | 512 elements | 7,620.8 | 2,370.9 | 3.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| hstack | 1,024 elements | 1,163.8 | 361.2 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,125.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 625.0 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,302.1 | 1,020.8 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| not equal | 1,024 elements | 684.4 | 211.3 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,662.5 | 820.8 | 3.24× faster |
| frombuffer.offset | 3 elements | 317.1 | 97.7 | 3.25× faster |
| distance | 1,024 elements | 1,333.9 | 410.9 | 3.25× faster |
| moveaxis | 16 × 64 | 1,551.2 | 477.7 | 3.25× faster |
| 3D vector negation | pre-existing rows | 250.1 | 77.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| moveaxis | 1 × 3 | 1,554.4 | 477.3 | 3.26× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.6 | 1,585.4 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 166.0 | 3.26× faster |
| greater | 1,024 elements | 690.4 | 211.8 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 542.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| less | 1,024 elements | 688.6 | 210.7 | 3.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.7 | 387.5 | 3.27× faster |
| equal | 1,024 elements | 690.2 | 210.9 | 3.27× faster |
| less equal | 1,024 elements | 691.2 | 210.7 | 3.28× faster |
| greater equal | 1,024 elements | 691.4 | 210.7 | 3.28× faster |
| Array method: prod | 3 elements | 432.3 | 131.7 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.5 | 3.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 209.0 | 3.29× faster |
| 2D vector negation | pre-existing rows | 250.1 | 76.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 854.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,125.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| cumprod | 1,024 elements | 4,510.5 | 1,367.9 | 3.30× faster |
| squared length | 1,024 elements | 529.3 | 160.1 | 3.31× faster |
| array equal | 3 elements | 775.0 | 234.4 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,083.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,542.0 | 4,084.0 | 3.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 227.1 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 250.0 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,229.0 | 4,260.7 | 3.34× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,183.3 | 354.1 | 3.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,083.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,292.0 | 3.35× faster |
| full | 1,024 elements | 623.7 | 185.6 | 3.36× faster |
| array equiv | 1,024 elements | 1,396.0 | 414.6 | 3.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,521.0 | 4,000.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| rollaxis | 16 × 64 | 388.8 | 114.8 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,258.4 | 666.6 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,020.5 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,733.3 | 1,395.9 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| intp | scalar 1,024 | 188.7 | 55.6 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,167.0 | 3,875.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,541.0 | 1,042.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 625.0 | 3.40× faster |
| rollaxis | 1 × 3 | 390.4 | 114.8 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,529.2 | 3.41× faster |
| int64 | scalar 3 | 189.4 | 55.4 | 3.42× faster |
| all | 1,024 elements | 1,485.8 | 434.5 | 3.42× faster |
| intp | scalar 3 | 190.4 | 55.6 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 291.0 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,154.1 | 335.5 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,766.7 | 2,545.8 | 3.44× faster |
| int64 | scalar 1,024 | 189.4 | 55.0 | 3.44× faster |
| trace | 32 × 32 | 691.9 | 200.8 | 3.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,209.0 | 3,833.0 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| vecdot | 1,024 elements | 625.0 | 180.6 | 3.46× faster |
| Array method: any | 3 elements | 714.8 | 206.3 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 625.0 | 3.47× faster |
| Output reuse: stack | 8 × 3, float64 | 1,537.5 | 441.6 | 3.48× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,510.5 | 1,579.2 | 3.49× faster |
| eye | 2 × 2 | 678.3 | 194.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 2,833.5 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 6,307.1 | 1,797.1 | 3.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 966.7 | 275.0 | 3.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,375.0 | 1,812.5 | 3.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 520.5 | 3.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 520.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| Array method: prod | 1,024 elements | 1,749.6 | 494.6 | 3.54× faster |
| logical or | 1,024 elements | 1,083.0 | 306.1 | 3.54× faster |
| Array protocol: iter | 3 int64 elements | 430.7 | 121.6 | 3.54× faster |
| divmod | 3 elements | 615.1 | 173.6 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.2 | 177.1 | 3.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 937.5 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 562.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,229.5 | 1,750.0 | 3.56× faster |
| operator.matmul | 1,024 elements | 676.7 | 190.0 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.9 | 279.2 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| array equal | 1,024 elements | 1,240.0 | 346.5 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 291.0 | 3.58× faster |
| full like | 1,024 elements | 731.3 | 204.2 | 3.58× faster |
| diff | 3 elements | 1,130.8 | 315.6 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,416.5 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,416.0 | 3.59× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,250.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 520.5 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,854.5 | 1,625.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 854.5 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,756.3 | 1,312.5 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 966.6 | 266.7 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,175.0 | 1,975.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,208.5 | 1,708.0 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,179.2 | 1,972.9 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 708.5 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 834.0 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| where | 1,024 elements | 1,053.5 | 288.6 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 833.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 833.0 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,160.4 | 6,610.5 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 241.7 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,729.5 | 2,375.0 | 3.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,204.2 | 6,581.2 | 3.68× faster |
| trace | 1 × 3 | 687.1 | 186.5 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 541.5 | 3.69× faster |
| in-place mod | 1,024 elements | 2,000.0 | 541.5 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.9 | 425.0 | 3.70× faster |
| Output reuse: amax | 512 × 3, float64 | 6,668.8 | 1,804.2 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 417.0 | 3.70× faster |
| Output reuse: less | 8 × 3, float64 | 416.6 | 112.5 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 1,687.5 | 3.70× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,856.2 | 500.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,896.0 | 1,584.0 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 520.5 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,208.0 | 1,667.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,542.0 | 3.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 110.5 | 3.73× faster |
| take | 3 elements | 590.4 | 157.7 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,823.0 | 6,600.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| identity | 32 × 32 | 1,208.7 | 321.3 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.5 | 1,750.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.4 | 1,887.5 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 833.4 | 220.8 | 3.77× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.9 | 204.2 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 375.0 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 187.5 | 3.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,716.6 | 454.1 | 3.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,825.0 | 6,566.7 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.1 | 137.0 | 3.79× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 837.5 | 220.8 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,541.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,521.0 | 1,709.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,979.5 | 2,875.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 108.4 | 3.82× faster |
| ones | 1,024 elements | 715.7 | 187.1 | 3.83× faster |
| stack | 3 elements | 1,227.8 | 320.9 | 3.83× faster |
| isneginf | 1,024 elements | 1,132.3 | 295.8 | 3.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,366.7 | 6,625.0 | 3.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 252.1 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 584.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.5 | 1,416.5 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 420.9 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,792.0 | 1,500.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 916.0 | 3.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,547.9 | 6,606.2 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,417.0 | 3.88× faster |
| expand dims | 1,024 elements | 909.4 | 234.2 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,833.5 | 1,500.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 526.0 | 135.2 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,870.8 | 993.7 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.6 | 130.0 | 3.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,537.5 | 1,420.8 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.5 | 135.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,666.5 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,725.0 | 6,589.6 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 458.0 | 3.91× faster |
| expand dims | 3 elements | 911.0 | 232.7 | 3.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 854.5 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.2 | 287.5 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,896.0 | 1,500.0 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,887.5 | 6,583.3 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| ravel multi index | 3 elements | 598.5 | 151.7 | 3.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 457.6 | 115.8 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,583.5 | 1,666.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.3 | 137.4 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,120.8 | 1,545.8 | 3.96× faster |
| around | 1,024 elements | 782.7 | 197.3 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,666.0 | 417.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 816.7 | 204.2 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,375.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,687.5 | 420.8 | 4.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,041.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.0 | 136.2 | 4.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,681.2 | 416.7 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.0 | 135.8 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.5 | 1,541.0 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,562.5 | 1,375.0 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.7 | 128.1 | 4.05× faster |
| broadcast shapes | 1,024 elements | 758.1 | 186.9 | 4.06× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.8 | 129.6 | 4.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,083.0 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.4 | 128.5 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 516.7 | 4.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 167.0 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.2 | 129.2 | 4.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 834.0 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 687.5 | 166.0 | 4.14× faster |
| round | 1,024 elements | 788.5 | 190.3 | 4.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 834.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 542.0 | 4.15× faster |
| broadcast shapes | 3 elements | 781.2 | 188.1 | 4.15× faster |
| fromiter | 1,024 elements | 11,799.6 | 2,835.6 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.8 | 275.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| argmax | 1,024 elements | 1,293.1 | 310.2 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.2 | 123.1 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 459.0 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,833.0 | 1,395.5 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,270.5 | 1,500.0 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,620.0 | 4,690.5 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.4 | 497.9 | 4.18× faster |
| integer divide | 3 elements, int64 | 535.9 | 127.8 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,291.0 | 1,500.0 | 4.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,308.4 | 787.5 | 4.20× faster |
| integer true divide | 3 elements, int64 | 539.8 | 128.0 | 4.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 854.5 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 834.0 | 4.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,345.9 | 791.7 | 4.23× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 275.0 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 195.8 | 4.23× faster |
| Output reuse: less | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 708.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 167.0 | 4.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.0 | 1,375.0 | 4.24× faster |
| interp.unordered | 3 elements | 497.1 | 117.1 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,383.1 | 325.6 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.5 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 795.8 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.8 | 127.8 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.8 | 128.8 | 4.26× faster |
| cumsum | 1,024 elements | 4,459.8 | 1,046.2 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| ptp | 1,024 elements | 1,468.1 | 344.0 | 4.27× faster |
| Arguments: searchsorted right | 8 elements | 658.3 | 154.1 | 4.27× faster |
| array split | 1,024 elements | 3,507.5 | 820.0 | 4.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.7 | 128.0 | 4.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 608.3 | 141.7 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.2 | 125.2 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 895.5 | 208.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,081.2 | 483.3 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 19,894.6 | 4,610.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,425.0 | 329.2 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.5 | 125.0 | 4.33× faster |
| identity | 2 × 2 | 902.5 | 208.3 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| bincount | 1,024 elements | 1,551.5 | 357.9 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| in-place left shift | 3 elements | 542.0 | 125.0 | 4.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 108.4 | 4.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 108.4 | 4.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,375.0 | 1,458.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| interp | 3 elements | 497.1 | 113.3 | 4.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| meshgrid | two 3-element vectors | 5,711.0 | 1,300.8 | 4.39× faster |
| Array method: sum | 3 elements | 388.9 | 88.4 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,167.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 208.0 | 4.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| split | 1,024 elements | 3,830.8 | 867.7 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.0 | 102.3 | 4.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,791.5 | 1,084.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 334.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| integer operator.true divide | 3 elements, int64 | 538.3 | 121.1 | 4.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 834.0 | 4.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,281.2 | 962.5 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 542.0 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.5 | 4.46× faster |
| array split | 3 elements | 3,030.8 | 677.7 | 4.47× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 708.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,645.5 | 583.0 | 4.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.6 | 99.8 | 4.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,208.0 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.5 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,016.7 | 1,100.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 708.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.5 | 875.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.0 | 500.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 291.0 | 4.58× faster |
| 2D vector addition | existing row, tuple as left operand | 453.6 | 98.9 | 4.59× faster |
| prod | 1,024 elements | 2,152.1 | 468.8 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 562.5 | 4.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,021.0 | 875.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,135.4 | 464.6 | 4.60× faster |
| broadcast to | 1,024 elements | 1,396.5 | 303.8 | 4.60× faster |
| full | 3 elements | 469.4 | 102.1 | 4.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.0 | 1,042.0 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| indices | 32 × 32 | 2,052.7 | 445.2 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 770.5 | 167.0 | 4.61× faster |
| ones like | 1,024 elements | 855.2 | 185.2 | 4.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 875.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,312.5 | 500.0 | 4.62× faster |
| split | 3 elements | 3,371.5 | 728.3 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 458.3 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,383.3 | 295.8 | 4.68× faster |
| broadcast to | 3 elements | 1,420.8 | 303.7 | 4.68× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 479.2 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 542.0 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,837.6 | 1,458.3 | 4.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.4 | 93.8 | 4.70× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,883.3 | 1,039.6 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,167.0 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 583.5 | 4.71× faster |
| full like | 3 elements | 573.8 | 121.7 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.3 | 101.1 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 459.0 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 450.6 | 95.4 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 458.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 458.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 958.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,591.7 | 545.9 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 2,208.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| zeros like: dtype=float | 512 elements | 814.6 | 170.8 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 270.5 | 4.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.5 | 99.5 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 583.0 | 4.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 917.0 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.8 | 93.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| matmul | 3 elements | 520.7 | 108.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,600.0 | 333.3 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 170.9 | 4.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 625.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.4 | 92.9 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 709.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 473.9 | 97.7 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 270.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 477.2 | 98.3 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.6 | 95.7 | 4.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,112.5 | 6,818.8 | 4.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.5 | 625.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.8 | 90.5 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| where | 3 elements | 526.9 | 108.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| nonzero | 1,024 elements | 2,382.7 | 488.1 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,638.5 | 539.8 | 4.89× faster |
| zeros like | 1,024 elements | 824.7 | 168.3 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,885.4 | 587.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| std | 1,024 elements | 5,345.8 | 1,086.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 541.5 | 4.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 875.0 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 470.5 | 95.4 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 625.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| repeat | 3 elements | 561.0 | 113.3 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,891.7 | 583.3 | 4.96× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,916.0 | 2,000.0 | 4.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 562.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 292.0 | 4.99× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,862.5 | 573.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 917.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| vecdot | 3 elements | 470.8 | 94.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.7 | 92.6 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.4 | 93.9 | 5.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 916.0 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,666.7 | 329.2 | 5.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.5 | 292.0 | 5.07× faster |
| remainder | 1,024 elements | 5,275.4 | 1,040.7 | 5.07× faster |
| sum | 1,024 elements | 1,062.8 | 209.6 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| mod | 1,024 elements | 5,301.4 | 1,040.6 | 5.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,808.3 | 354.2 | 5.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 541.0 | 5.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 541.0 | 5.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,970.8 | 5,850.0 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,289.5 | 445.9 | 5.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.5 | 917.0 | 5.13× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,896.0 | 562.5 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.5 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| rad2deg | 1,024 elements | 1,274.8 | 247.1 | 5.16× faster |
| Arguments: take clip | 512 × 3, float64 | 4,454.2 | 862.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 500.0 | 5.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 150.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 500.8 | 96.7 | 5.18× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,167.0 | 1,958.0 | 5.19× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 145.8 | 5.20× faster |
| argsort | 3 elements, non-monotonic | 738.5 | 141.9 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,820.8 | 541.7 | 5.21× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 137.5 | 5.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,137.5 | 1,177.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 583.0 | 5.22× faster |
| degrees | 1,024 elements | 1,273.5 | 243.9 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 375.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,791.5 | 917.0 | 5.23× faster |
| zeros like: dtype=float | 8 elements | 720.8 | 137.5 | 5.24× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 287.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,608.4 | 5,791.6 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 875.0 | 5.29× faster |
| clip | 1,024 elements | 1,893.9 | 358.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 302.4 | 57.1 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.5 | 5.31× faster |
| amax | 1,024 elements | 933.4 | 174.9 | 5.34× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.4 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| Array method: any | 1,024 elements | 1,116.3 | 207.9 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| amin | 1,024 elements | 940.1 | 174.9 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 542.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Array method: all | 3 elements | 647.9 | 119.5 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 583.0 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,518.7 | 279.2 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 437.5 | 5.48× faster |
| random.randint | 1,024 elements | 8,395.6 | 1,531.3 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,792.0 | 5.49× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,533.3 | 279.2 | 5.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| linspace: dtype=float64 | 512 samples | 3,010.5 | 545.8 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 791.5 | 5.53× faster |
| interp.unordered | 1,024 elements | 52,049.8 | 9,395.0 | 5.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,448.0 | 441.6 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,617.1 | 650.4 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,775.0 | 316.7 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 542.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,402.1 | 779.1 | 5.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 604.5 | 5.69× faster |
| fabs | 1,024 elements | 1,261.9 | 221.9 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| tile | 1,024 elements | 1,861.5 | 324.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 416.5 | 5.75× faster |
| argmin | 3 elements | 606.9 | 105.4 | 5.76× faster |
| deg2rad | 1,024 elements | 1,273.1 | 220.7 | 5.77× faster |
| radians | 1,024 elements | 1,274.8 | 220.9 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,664.6 | 1,154.1 | 5.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,212.5 | 208.3 | 5.82× faster |
| argmax | 3 elements | 609.0 | 104.4 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,197.9 | 204.2 | 5.87× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,210.4 | 375.0 | 5.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,177.1 | 368.7 | 5.90× faster |
| searchsorted | 3 elements | 565.8 | 95.8 | 5.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,062.5 | 687.5 | 5.91× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,785.4 | 1,316.6 | 5.91× faster |
| hstack | 3 elements | 838.7 | 141.2 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 417.0 | 5.95× faster |
| argwhere | 1,024 elements | 3,847.3 | 646.9 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,408.3 | 404.2 | 5.96× faster |
| Array method: mean | 3 elements | 1,191.7 | 199.8 | 5.96× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 667.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| unique: return index | 512 elements | 13,745.8 | 2,277.1 | 6.04× faster |
| inner | 3 elements | 466.9 | 77.1 | 6.06× faster |
| operator.matmul | 3 elements | 515.8 | 85.0 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,597.9 | 425.0 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,637.5 | 266.7 | 6.14× faster |
| around | 3 elements | 605.4 | 98.3 | 6.16× faster |
| Output reuse: radians | 512 × 3, float64 | 1,775.0 | 287.5 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 417.0 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.7 | 179.2 | 6.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 966.6 | 154.2 | 6.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,400.0 | 541.7 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 162.5 | 6.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 229.5 | 6.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| linspace: dtype=int64 | 512 samples | 3,762.5 | 587.5 | 6.40× faster |
| mean | 1,024 elements | 1,560.0 | 242.9 | 6.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,181.3 | 183.4 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,959.0 | 458.0 | 6.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 541.0 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,337.5 | 6.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.9 | 141.7 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,254.1 | 191.7 | 6.54× faster |
| unique: return index | 8 elements | 2,647.9 | 404.1 | 6.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 850.0 | 6.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 208.5 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 416.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 417.0 | 6.70× faster |
| diagflat | 32 elements | 2,529.4 | 377.7 | 6.70× faster |
| dot | 3 elements | 371.8 | 55.5 | 6.70× faster |
| 3D vector dot product | pre-existing rows | 372.6 | 55.6 | 6.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 792.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| ones like | 3 elements | 689.8 | 102.5 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| Output reuse: all | 8 × 3, float64 | 1,183.3 | 175.0 | 6.76× faster |
| ones | 3 elements | 547.9 | 80.9 | 6.77× faster |
| Output reuse: any | 8 × 3, float64 | 1,185.4 | 175.0 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.4 | 137.5 | 6.79× faster |
| 2D vector dot product | pre-existing rows | 371.6 | 54.6 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.5 | 687.5 | 6.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 137.5 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,520.9 | 662.5 | 6.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,254.2 | 183.3 | 6.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,598.0 | 1,829.2 | 6.89× faster |
| Arguments: unique options | 512 elements | 20,379.2 | 2,958.4 | 6.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,458.5 | 792.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 458.5 | 6.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.0 | 625.0 | 6.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 209.0 | 6.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,170.8 | 310.4 | 6.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,209.0 | 458.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,358.3 | 1,762.5 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,443.7 | 1,768.8 | 7.04× faster |
| isclose | 1,024 elements | 9,642.1 | 1,366.0 | 7.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 250.0 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,062.5 | 291.0 | 7.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 417.0 | 7.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.5 | 292.0 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,506.2 | 350.0 | 7.16× faster |
| 3D vector squared length | pre-existing rows | 387.5 | 54.1 | 7.16× faster |
| argmin | 1,024 elements | 1,296.7 | 181.0 | 7.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| linspace: dtype=bool | 512 samples | 3,420.9 | 475.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,104.5 | 292.0 | 7.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 500.0 | 7.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,470.8 | 341.7 | 7.23× faster |
| squared length | 3 elements | 390.1 | 53.9 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,854.0 | 1,625.0 | 7.29× faster |
| round | 3 elements | 622.1 | 85.2 | 7.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,354.5 | 459.0 | 7.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,791.5 | 791.0 | 7.32× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,529.2 | 208.3 | 7.34× faster |
| 2D vector squared length | pre-existing rows | 392.4 | 53.3 | 7.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,868.7 | 389.6 | 7.36× faster |
| linspace: dtype=float64 | 8 samples | 2,593.7 | 352.1 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 209.0 | 7.38× faster |
| cumsum | 3 elements | 828.3 | 112.1 | 7.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| outer | 3 elements | 1,072.5 | 144.2 | 7.44× faster |
| isposinf | 1,024 elements | 1,435.2 | 191.9 | 7.48× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,500.0 | 6,752.1 | 7.48× faster |
| allclose | 1,024 elements | 10,669.4 | 1,426.2 | 7.48× faster |
| linspace: dtype=int64 | 8 samples | 3,008.3 | 400.0 | 7.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,535.5 | 202.1 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 416.0 | 7.61× faster |
| ptp | 3 elements | 1,278.7 | 167.5 | 7.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 500.0 | 7.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 991.7 | 129.2 | 7.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 964.6 | 125.0 | 7.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,108.4 | 2,716.7 | 7.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 458.0 | 7.78× faster |
| nansum | 1,024 elements, finite/NaN | 4,092.5 | 521.0 | 7.86× faster |
| Arguments: interp period | 8 elements | 5,541.7 | 704.2 | 7.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.0 | 417.0 | 7.89× faster |
| isneginf | 3 elements | 786.5 | 99.6 | 7.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,154.1 | 145.8 | 7.92× faster |
| Array protocol: contains | 1,024 int64 elements | 1,183.3 | 149.2 | 7.93× faster |
| zeros like | 3 elements | 651.3 | 82.1 | 7.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 829.1 | 104.1 | 7.96× faster |
| cumprod | 3 elements | 827.8 | 103.8 | 7.97× faster |
| random.uniform | 3 elements | 1,059.8 | 132.1 | 8.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,354.5 | 417.0 | 8.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| outer | 1,024 elements | 8,710.0 | 1,072.1 | 8.12× faster |
| linspace: endpoint=False | 512 samples | 2,675.0 | 329.2 | 8.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 292.0 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 633.4 | 77.1 | 8.22× faster |
| prod | 3 elements | 845.8 | 102.7 | 8.24× faster |
| linspace: retstep=True | 512 samples | 2,847.9 | 345.8 | 8.24× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,243.8 | 150.0 | 8.29× faster |
| squared distance | 3 elements | 636.7 | 76.6 | 8.31× faster |
| indices | 2 × 2 | 1,486.7 | 178.5 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,200.0 | 504.2 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,666.7 | 200.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,672.9 | 200.0 | 8.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 458.0 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,116.7 | 133.3 | 8.38× faster |
| cross | 1,024 × 3 | 15,048.8 | 1,789.1 | 8.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 208.0 | 8.41× faster |
| diagflat | 3 elements | 2,227.9 | 264.6 | 8.42× faster |
| linspace: dtype=bool | 8 samples | 2,791.7 | 331.2 | 8.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,770.5 | 1,395.5 | 8.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,504.2 | 650.0 | 8.47× faster |
| 2D vector squared distance | pre-existing rows | 631.0 | 74.1 | 8.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 375.0 | 8.55× faster |
| linspace: endpoint=False | 8 samples | 2,252.1 | 262.5 | 8.58× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,897.9 | 450.0 | 8.66× faster |
| any | 3 elements | 1,090.0 | 124.6 | 8.75× faster |
| linspace: retstep=True | 8 samples | 2,448.0 | 279.2 | 8.77× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,916.5 | 667.0 | 8.87× faster |
| interp.periodic | 3 elements | 5,188.5 | 569.2 | 9.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 458.0 | 9.19× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.7 | 129.2 | 9.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 459.0 | 9.26× faster |
| distance | 3 elements | 972.8 | 104.9 | 9.27× faster |
| 3D vector distance | pre-existing rows | 974.7 | 103.3 | 9.44× faster |
| linspace | 1,024 elements | 3,015.2 | 317.3 | 9.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,408.3 | 358.3 | 9.51× faster |
| sum | 3 elements | 861.9 | 89.0 | 9.68× faster |
| amax | 3 elements | 842.7 | 86.4 | 9.75× faster |
| 2D vector distance | pre-existing rows | 971.9 | 99.6 | 9.76× faster |
| clip | 3 elements | 1,165.5 | 118.8 | 9.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 625.0 | 9.87× faster |
| amin | 3 elements | 842.0 | 85.2 | 9.88× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,233.3 | 225.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,209.0 | 625.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,229.5 | 625.0 | 9.97× faster |
| roll | 1,024 elements | 3,436.3 | 343.7 | 10.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,100.0 | 208.3 | 10.08× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,233.3 | 220.9 | 10.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,054.1 | 104.1 | 10.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 292.0 | 10.13× faster |
| isposinf | 3 elements | 997.9 | 96.5 | 10.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,562.5 | 625.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,583.0 | 625.0 | 10.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,679.2 | 158.4 | 10.60× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,872.9 | 175.0 | 10.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,383.3 | 679.2 | 10.87× faster |
| mean | 3 elements | 1,360.8 | 123.5 | 11.02× faster |
| linalg.norm | 3 elements | 680.9 | 61.7 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,479.5 | 584.0 | 11.10× faster |
| 3D vector length (norm) | pre-existing rows | 690.0 | 61.7 | 11.18× faster |
| 2D vector length (norm) | pre-existing rows | 687.5 | 60.7 | 11.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,395.5 | 208.0 | 11.52× faster |
| random.randint | 3 elements | 2,145.0 | 185.4 | 11.57× faster |
| nansum | 3 elements, finite/NaN | 2,090.4 | 179.4 | 11.65× faster |
| any | 1,024 elements | 1,460.2 | 124.6 | 11.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 209.0 | 11.76× faster |
| interp | 1,024 elements | 4,857.9 | 400.8 | 12.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 292.0 | 12.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,895.8 | 1,225.0 | 12.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,527.1 | 125.0 | 12.22× faster |
| all | 3 elements | 1,060.9 | 84.6 | 12.54× faster |
| unique: return counts | 8 elements | 4,450.0 | 354.1 | 12.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.5 | 459.0 | 12.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,583.4 | 202.1 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 458.0 | 12.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,875.0 | 458.0 | 12.83× faster |
| Output reuse: var | 8 × 3, float64 | 5,152.1 | 395.9 | 13.01× faster |
| roll | 3 elements | 3,224.6 | 247.5 | 13.03× faster |
| argwhere | 3 elements | 1,314.4 | 100.2 | 13.12× faster |
| linalg.det | 3 × 3 | 1,457.4 | 110.4 | 13.20× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,852.1 | 2,333.3 | 13.22× faster |
| determinant | 3 × 3 | 1,470.6 | 110.4 | 13.32× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,700.0 | 573.0 | 13.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,456.2 | 404.2 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,209.0 | 458.0 | 13.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.5 | 13.63× faster |
| tile | 3 elements | 1,610.4 | 118.1 | 13.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,291.0 | 458.0 | 13.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,437.5 | 395.5 | 13.75× faster |
| normalize | 3 elements | 1,089.6 | 79.2 | 13.76× faster |
| linspace | 3 elements | 2,284.4 | 166.0 | 13.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,431.3 | 2,262.5 | 13.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,933.4 | 137.5 | 14.06× faster |
| Arguments: unique equal nan | 8 elements | 4,435.4 | 308.4 | 14.38× faster |
| 3D vector normalization | pre-existing rows | 1,132.8 | 78.0 | 14.52× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,912.5 | 2,333.4 | 14.53× faster |
| Arguments: unique options | 8 elements | 7,666.7 | 520.9 | 14.72× faster |
| 2D vector normalization | pre-existing rows | 1,138.4 | 76.7 | 14.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,877.1 | 454.2 | 15.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,314.5 | 152.1 | 15.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,104.5 | 333.0 | 15.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,833.5 | 375.0 | 15.56× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,187.0 | 333.0 | 15.58× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,275.0 | 337.5 | 15.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,831.2 | 816.7 | 15.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,506.3 | 1,716.6 | 16.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,396.0 | 334.0 | 16.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,862.4 | 1,716.6 | 16.23× faster |
| Arguments: var correction | 8 × 3, float64 | 5,212.5 | 320.8 | 16.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,427.1 | 1,687.5 | 16.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 333.0 | 16.27× faster |
| nanmax | 3 elements, finite/NaN | 1,522.9 | 92.7 | 16.43× faster |
| nanmin | 3 elements, finite/NaN | 1,523.5 | 92.5 | 16.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,156.2 | 1,695.8 | 16.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,369.2 | 1,641.5 | 16.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,125.0 | 306.3 | 16.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,631.2 | 329.1 | 17.11× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,729.0 | 334.0 | 17.15× faster |
| random.seed | seed value | 1,512.1 | 87.9 | 17.20× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,750.0 | 333.0 | 17.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,456.2 | 1,454.1 | 17.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,916.5 | 333.0 | 17.77× faster |
| Arguments: std correction | 8 × 3, float64 | 5,556.3 | 312.5 | 17.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,868.7 | 1,452.0 | 17.82× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,525.0 | 308.3 | 17.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,443.8 | 1,425.0 | 18.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,745.9 | 1,420.8 | 18.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,631.3 | 706.2 | 19.30× faster |
| Array protocol: contains | 3 int64 elements | 977.0 | 50.5 | 19.35× faster |
| unique | 3 elements | 4,000.0 | 195.3 | 20.48× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,904.1 | 2,312.5 | 22.45× faster |
| unique | 1,024 elements | 13,661.7 | 536.4 | 25.47× faster |
| std | 3 elements | 4,607.5 | 175.2 | 26.30× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,025.0 | 587.5 | 27.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,184.8 | 1,297.1 | 28.67× faster |
| unique: axis=0, return index | 8 × 2 | 13,104.1 | 437.5 | 29.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,177.1 | 604.2 | 30.08× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,775.0 | 5,550.0 | 30.95× faster |
| unique: axis=0, return counts | 512 × 2 | 126,154.2 | 3,933.3 | 32.07× faster |
| unique: axis=0, return counts | 8 × 2 | 14,829.2 | 450.0 | 32.95× faster |
| isclose | 3 elements | 7,347.5 | 218.7 | 33.60× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,708.3 | 3,995.8 | 35.46× faster |
| unique: axis=0, return index | 512 × 2 | 134,041.7 | 3,422.9 | 39.16× faster |
| allclose | 3 elements | 8,238.1 | 125.2 | 65.80× faster |
| cross | 3 elements | 9,608.4 | 81.9 | 117.32× faster |
| 3D vector cross product | pre-existing rows | 9,701.5 | 81.9 | 118.46× faster |
| Array protocol: repr | 3 int64 elements | 10,035.6 | 81.5 | 123.14× faster |
| coplanar | 4 points | 11,714.4 | 49.4 | 237.13× faster |
| coplanar | 1,024 points | 696,297.7 | 1,082.9 | 642.99× faster |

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

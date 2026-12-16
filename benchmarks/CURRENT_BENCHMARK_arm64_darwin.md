# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:34 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **4.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,754.0 | 2,834.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 4,016.7 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.8 | 60.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 59.8 | 59.6 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,925.0 | 1.01× faster |
| Output reuse: exp | 8 × 3, float64 | 308.4 | 302.1 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,837.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 217.5 | 208.4 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 200.6 | 191.8 | 1.05× faster |
| Array method: reshape | 1,024 elements | 144.9 | 136.6 | 1.06× faster |
| Array method: tolist | 3 elements | 110.3 | 102.4 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,780.8 | 10,643.7 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,667.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,667.0 | 6,875.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,639.6 | 46,693.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,622.7 | 58,520.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,955.0 | 51,564.0 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.5 | 1,075.6 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,785.6 | 38,458.7 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,458.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 149.0 | 127.1 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 6,625.0 | 1.18× faster |
| Array method: transpose | 3 elements | 148.3 | 125.8 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.0 | 18,854.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 18,625.0 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,672.9 | 8,733.3 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,283.3 | 5,137.5 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.3 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,268.7 | 5,861.3 | 1.24× faster |
| Array method: reshape | 3 elements | 144.3 | 114.9 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,745.9 | 5,362.5 | 1.26× faster |
| Array method: ravel | 3 elements | 97.8 | 76.8 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.8 | 76.8 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.8 | 133.5 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.9 | 102.1 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 7,417.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 575.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 7,729.5 | 1.34× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,166.0 | 1.34× faster |
| zeros | 1,024 elements | 239.8 | 178.1 | 1.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,500.0 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,916.0 | 1.36× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 2,779.2 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.8 | 1,079.3 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,667.0 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,527.0 | 11,339.6 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,833.5 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,589.5 | 11,304.2 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,804.1 | 11,402.0 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| float64 | scalar 3 | 85.2 | 60.8 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 416.0 | 1.40× faster |
| float64 | scalar 1,024 | 85.4 | 60.8 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,032.6 | 1,442.5 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,768.7 | 2,668.7 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 6,208.0 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,187.5 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| divide | 1,024 elements | 484.2 | 333.4 | 1.45× faster |
| true divide | 1,024 elements | 485.1 | 333.3 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.6 | 216.7 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 3,216.7 | 1.47× faster |
| log | 1,024 elements | 3,197.3 | 2,181.2 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.5 | 1.48× faster |
| atleast 1d | 3 elements | 158.8 | 107.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,575.2 | 1,062.1 | 1.48× faster |
| atleast 1d | 1,024 elements | 159.2 | 107.3 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 816.6 | 550.0 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 1,146.0 | 1.49× faster |
| nvarray | 1,024 elements | 240.5 | 160.8 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,608.5 | 1,075.4 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 142.7 | 95.4 | 1.50× faster |
| frombuffer.writable | 3 elements | 143.5 | 95.8 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,731.3 | 2,479.1 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,312.5 | 8,167.0 | 1.51× faster |
| sqrt | 1,024 elements | 594.1 | 393.3 | 1.51× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 179.2 | 1.51× faster |
| flip | 3 elements | 266.9 | 176.0 | 1.52× faster |
| logical xor | 1,024 elements | 977.0 | 643.6 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| cos | 1,024 elements | 2,848.4 | 1,873.1 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,350.0 | 887.5 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 8,375.0 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,118.7 | 1.52× faster |
| flip | 1,024 elements | 268.3 | 175.6 | 1.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.0 | 7,875.0 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| sin | 1,024 elements | 2,769.4 | 1,799.1 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.5 | 204.2 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 417.0 | 1.55× faster |
| repeat | 1,024 elements | 1,270.6 | 820.8 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 7,625.0 | 1.55× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| log2 | 1,024 elements | 3,306.3 | 2,116.9 | 1.56× faster |
| iterable | 1,024 elements | 93.1 | 59.6 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 220.8 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,208.0 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,208.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 2,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,959.0 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 208.4 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 279.2 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 667.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.5 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 647.9 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 195.9 | 1.60× faster |
| maximum | 1,024 elements | 499.0 | 311.2 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.8 | 200.0 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 560.4 | 1.61× faster |
| iterable | 3 elements | 94.8 | 59.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.1 | 733.4 | 1.61× faster |
| empty | 1,024 elements | 145.4 | 90.1 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,083.5 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,216.7 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 8,334.0 | 1.62× faster |
| minimum | 1,024 elements | 499.9 | 306.1 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,334.0 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,762.5 | 1.64× faster |
| log10 | 1,024 elements | 3,578.1 | 2,180.6 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,125.0 | 1.64× faster |
| pow | 3 elements | 275.4 | 167.5 | 1.64× faster |
| power | 3 elements | 275.4 | 167.4 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,847.9 | 1.65× faster |
| sqrt out | 512 elements | 427.1 | 258.3 | 1.65× faster |
| zeros | 3 elements | 123.7 | 74.8 | 1.65× faster |
| isnan | 1,024 elements | 386.3 | 233.5 | 1.65× faster |
| nvarray | 3 elements | 123.6 | 74.7 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,861.1 | 1,124.4 | 1.66× faster |
| empty | 3 elements | 117.4 | 70.6 | 1.66× faster |
| array | 3 elements | 222.2 | 133.6 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.7 | 206.3 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| var | 1,024 elements | 5,040.4 | 3,020.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 264.6 | 1.67× faster |
| isinf | 1,024 elements | 390.2 | 233.7 | 1.67× faster |
| expm1 | 1,024 elements | 3,237.9 | 1,933.5 | 1.67× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,031.1 | 1,808.9 | 1.68× faster |
| sinh | 1,024 elements | 3,502.3 | 2,084.8 | 1.68× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,104.1 | 1,250.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.0 | 6,208.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,667.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 337.2 | 199.7 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,708.0 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,583.5 | 6,208.0 | 1.70× faster |
| ndim | 3 elements | 120.4 | 70.2 | 1.72× faster |
| ndim | 1,024 elements | 120.2 | 70.0 | 1.72× faster |
| var | 3 elements | 4,415.8 | 2,566.7 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 443.8 | 254.2 | 1.75× faster |
| trunc | 1,024 elements | 408.8 | 232.5 | 1.76× faster |
| arccos | 1,024 elements | 4,196.9 | 2,385.6 | 1.76× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,241.7 | 3,545.9 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 245.9 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| logical not | 1,024 elements | 636.0 | 360.0 | 1.77× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 325.0 | 1.77× faster |
| round.decimals | 1,024 elements | 1,950.8 | 1,099.6 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,604.5 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 150.0 | 1.78× faster |
| sin out | 512 elements | 1,770.9 | 995.8 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| trunc | 3 elements | 239.2 | 134.2 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| around.decimals | 1,024 elements | 1,960.4 | 1,098.7 | 1.78× faster |
| Array method: flatten | 1,024 elements | 359.3 | 201.2 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 979.5 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,043.8 | 5,608.3 | 1.79× faster |
| Array method: flatten | 3 elements | 173.1 | 96.6 | 1.79× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.9 | 3,239.6 | 1.80× faster |
| concatenate | 1,024 elements | 684.0 | 378.5 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 375.0 | 1.81× faster |
| arctan | 1,024 elements | 3,987.9 | 2,195.0 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| Array method: copy | 3 elements | 169.9 | 93.4 | 1.82× faster |
| isfinite | 1,024 elements | 371.5 | 203.7 | 1.82× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,631.2 | 3,087.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,208.0 | 1.83× faster |
| add | 1,024 elements | 456.4 | 249.5 | 1.83× faster |
| fmax | 1,024 elements | 502.3 | 274.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| where(condition): 1d | 8 elements | 260.5 | 141.7 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.4 | 400.0 | 1.84× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,209.0 | 1.86× faster |
| multiply | 1,024 elements | 455.8 | 244.9 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 451.8 | 242.0 | 1.87× faster |
| subtract | 1,024 elements | 455.6 | 243.6 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 166.7 | 1.87× faster |
| remainder | 3 elements | 271.5 | 144.5 | 1.88× faster |
| fmin | 1,024 elements | 512.3 | 271.7 | 1.89× faster |
| mod | 3 elements | 272.4 | 144.4 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 7,125.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.7 | 433.3 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 375.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 816.6 | 429.2 | 1.90× faster |
| right shift | 1,024 elements | 490.7 | 257.9 | 1.90× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.4 | 320.8 | 1.90× faster |
| operator.right shift | 1,024 elements | 505.2 | 265.2 | 1.90× faster |
| diagonal | 32 × 32 | 399.0 | 209.4 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 459.0 | 1.91× faster |
| tan | 1,024 elements | 3,557.6 | 1,863.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 6,916.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,479.2 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 500.0 | 1.92× faster |
| diagonal | 1 × 3 | 400.0 | 207.3 | 1.93× faster |
| atleast 2d | 3 elements | 302.3 | 156.2 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| operator.left shift | 1,024 elements | 474.7 | 244.7 | 1.94× faster |
| left shift | 1,024 elements | 460.6 | 237.4 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 291.7 | 1.94× faster |
| bitwise xor | 1,024 elements | 449.7 | 231.3 | 1.94× faster |
| log1p | 1,024 elements | 4,586.0 | 2,358.7 | 1.94× faster |
| atleast 2d | 1,024 elements | 302.9 | 155.6 | 1.95× faster |
| bitwise and | 1,024 elements | 449.1 | 230.6 | 1.95× faster |
| fmin.different | 1,024 elements | 486.0 | 249.4 | 1.95× faster |
| rint | 1,024 elements | 398.8 | 204.6 | 1.95× faster |
| bitwise or | 1,024 elements | 449.4 | 230.5 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.1 | 237.8 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,558.3 | 798.0 | 1.95× faster |
| square | 1,024 elements | 403.5 | 206.3 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.6 | 430.6 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.5 | 1,042.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 225.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,125.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,125.0 | 1.96× faster |
| fromiter | 3 elements | 351.5 | 178.7 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| bincount | 3 elements | 235.8 | 119.8 | 1.97× faster |
| size | 3 elements | 145.4 | 73.8 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 723.3 | 366.4 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 158.3 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,625.0 | 1.97× faster |
| size | 1,024 elements | 146.9 | 74.0 | 1.99× faster |
| abs | 1,024 elements | 407.5 | 205.1 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 459.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,604.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,583.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 395.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| empty like | 3 elements | 182.1 | 90.8 | 2.01× faster |
| add | 3 elements | 258.8 | 129.0 | 2.01× faster |
| fmax | 3 elements | 262.9 | 130.8 | 2.01× faster |
| integer absolute | 1,024 elements, int64 | 402.8 | 200.1 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,479.5 | 2.01× faster |
| absolute | 1,024 elements | 404.9 | 200.4 | 2.02× faster |
| fabs | 3 elements | 231.0 | 114.2 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,234.7 | 1,104.6 | 2.02× faster |
| arcsinh | 3 elements | 250.6 | 123.7 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,219.1 | 1,094.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 1,458.0 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 264.6 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,750.0 | 2.04× faster |
| integer positive | 1,024 elements, int64 | 401.0 | 196.9 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.7 | 227.9 | 2.04× faster |
| fmin | 3 elements | 267.7 | 131.2 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.1 | 363.0 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.5 | 227.4 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 162.5 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,618.1 | 788.8 | 2.05× faster |
| copy | 1,024 elements | 450.8 | 219.6 | 2.05× faster |
| integer less | 1,024 elements, int64 | 428.9 | 208.9 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.5 | 1,500.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,621.5 | 788.3 | 2.06× faster |
| operator.xor | 1,024 elements | 467.3 | 227.1 | 2.06× faster |
| signbit | 1,024 elements | 352.3 | 171.2 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 429.9 | 208.9 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.3 | 283.4 | 2.06× faster |
| where(condition): 2d | 512 × 2 | 4,462.5 | 2,164.6 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| subtract | 3 elements | 256.4 | 124.3 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 254.1 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 432.1 | 209.1 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 2,841.7 | 1,374.0 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.7 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 432.9 | 208.9 | 2.07× faster |
| frombuffer | 3 elements | 159.4 | 76.9 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 433.5 | 209.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| frombuffer | 1,024 elements | 159.8 | 76.9 | 2.08× faster |
| multiply | 3 elements | 258.0 | 124.1 | 2.08× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.8 | 154.2 | 2.08× faster |
| power | 1,024 elements | 7,681.8 | 3,687.9 | 2.08× faster |
| pow | 1,024 elements | 7,682.7 | 3,688.3 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| negative | 1,024 elements | 408.8 | 195.9 | 2.09× faster |
| divmod | 1,024 elements | 5,251.9 | 2,516.2 | 2.09× faster |
| floor divide | 3 elements | 268.9 | 128.8 | 2.09× faster |
| rad2deg | 3 elements | 226.5 | 108.4 | 2.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 418.8 | 200.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 402.2 | 191.9 | 2.10× faster |
| reshape | 1,024 elements | 408.3 | 194.8 | 2.10× faster |
| degrees | 3 elements | 227.7 | 108.6 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 439.6 | 209.3 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.5 | 2.10× faster |
| arange | 1,024 elements | 425.3 | 202.4 | 2.10× faster |
| deg2rad | 3 elements | 227.7 | 108.3 | 2.10× faster |
| arcsin | 3 elements | 240.8 | 114.4 | 2.10× faster |
| integer operator.positive | 1,024 elements, int64 | 407.5 | 193.4 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 403.8 | 191.6 | 2.11× faster |
| radians | 3 elements | 226.2 | 107.3 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| arctan2 | 1,024 elements | 6,875.0 | 3,256.0 | 2.11× faster |
| Array method: astype | 3 elements | 211.6 | 100.2 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 258.7 | 122.4 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| floor | 1,024 elements | 400.9 | 189.5 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,841.7 | 7,943.8 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 602.1 | 283.3 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 443.2 | 208.5 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.9 | 1,973.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.0 | 107.6 | 2.13× faster |
| integer add | 1,024 elements, int64 | 447.9 | 210.4 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 461.6 | 216.0 | 2.14× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 179.2 | 2.14× faster |
| logical or | 3 elements | 262.0 | 122.2 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.0 | 5,458.0 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 447.6 | 208.5 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 625.0 | 291.0 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.3 | 208.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,209.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 5,479.5 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,395.5 | 5,292.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.2 | 208.4 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 449.6 | 208.5 | 2.16× faster |
| Output reuse: add | 512 × 3, float64 | 602.1 | 279.2 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.5 | 2.16× faster |
| bitwise invert | 1,024 elements | 403.3 | 186.8 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,820.8 | 841.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 250.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| ceil | 1,024 elements | 401.3 | 185.3 | 2.17× faster |
| square | 3 elements | 233.3 | 107.7 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| integer maximum | 1,024 elements, int64 | 504.3 | 232.5 | 2.17× faster |
| integer minimum | 1,024 elements, int64 | 504.5 | 232.5 | 2.17× faster |
| invert | 1,024 elements | 405.2 | 186.6 | 2.17× faster |
| log2 | 3 elements | 238.7 | 109.8 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,270.5 | 2.17× faster |
| log1p | 3 elements | 241.3 | 110.8 | 2.18× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 201.5 | 92.5 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 160.5 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| concatenate | 3 elements | 382.7 | 175.4 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| sign | 1,024 elements | 975.7 | 446.8 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,479.5 | 5,250.0 | 2.19× faster |
| bitwise not | 1,024 elements | 407.8 | 186.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,334.0 | 2.19× faster |
| integer add | 3 elements, int64 | 253.9 | 116.1 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.9 | 209.0 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.0 | 127.7 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 208.0 | 2.20× faster |
| arctan | 3 elements | 241.9 | 109.8 | 2.20× faster |
| expm1 | 3 elements | 238.7 | 108.3 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.0 | 5,208.0 | 2.20× faster |
| rint | 3 elements | 229.8 | 104.2 | 2.21× faster |
| 2D vector addition | pre-existing rows | 272.2 | 123.2 | 2.21× faster |
| 3D vector addition | pre-existing rows | 272.9 | 123.5 | 2.21× faster |
| sinh | 3 elements | 240.2 | 108.5 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| divide | 3 elements | 250.1 | 112.9 | 2.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 766.6 | 345.9 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,417.0 | 2.22× faster |
| true divide | 3 elements | 251.2 | 113.3 | 2.22× faster |
| log10 | 3 elements | 239.8 | 108.1 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| fmin.different | 3 elements | 243.8 | 109.4 | 2.23× faster |
| log | 3 elements | 236.5 | 106.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,812.5 | 4,395.5 | 2.23× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.5 | 116.6 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,250.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,767.9 | 1,683.1 | 2.24× faster |
| integer operator.absolute | 1,024 elements, int64 | 412.4 | 184.1 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.0 | 4,229.5 | 2.24× faster |
| exp | 3 elements | 236.5 | 105.4 | 2.24× faster |
| Array method: max | 1,024 elements | 471.9 | 210.3 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Array method: min | 1,024 elements | 472.6 | 209.8 | 2.25× faster |
| 3D vector subtraction | pre-existing rows | 270.5 | 119.9 | 2.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,006.3 | 445.8 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 418.9 | 184.9 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,929.2 | 5,704.2 | 2.27× faster |
| 2D vector subtraction | pre-existing rows | 268.2 | 118.3 | 2.27× faster |
| copysign | 3 elements | 260.4 | 114.8 | 2.27× faster |
| shape | 3 elements | 134.8 | 59.4 | 2.27× faster |
| shape | 1,024 elements | 134.4 | 59.2 | 2.27× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.1 | 119.9 | 2.28× faster |
| Array method: all | 1,024 elements | 1,061.9 | 466.0 | 2.28× faster |
| logical and | 1,024 elements | 1,063.2 | 465.7 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 413.1 | 180.9 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,312.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.5 | 1,292.0 | 2.29× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.0 | 118.3 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,515.0 | 1,968.5 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,312.5 | 8,841.7 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.2 | 404.2 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 334.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,833.5 | 5,125.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,208.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 4,895.5 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 5,083.0 | 2.32× faster |
| signbit | 3 elements | 226.7 | 97.5 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,396.0 | 4,895.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| arctan2 | 3 elements | 266.3 | 114.3 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,004.2 | 5,579.1 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 2,895.9 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,854.0 | 5,083.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| copy | 3 elements | 279.8 | 119.8 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,104.5 | 2.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,095.8 | 5,591.7 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,208.0 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,414.6 | 5,708.4 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,187.5 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,854.0 | 5,041.0 | 2.35× faster |
| vstack | 1,024 elements | 1,464.2 | 621.5 | 2.36× faster |
| integer multiply | 3 elements, int64 | 260.0 | 110.3 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,991.6 | 5,500.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,521.0 | 4,875.0 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 250.0 | 2.37× faster |
| integer subtract | 3 elements, int64 | 258.6 | 109.2 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| unique: return counts | 512 elements | 7,531.2 | 3,170.8 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| integer true divide | 1,024 elements, int64 | 1,588.0 | 667.7 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| isnan | 3 elements | 236.0 | 99.2 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,833.0 | 2.38× faster |
| isfinite | 3 elements | 234.4 | 98.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,750.0 | 2.38× faster |
| left shift | 3 elements | 254.7 | 106.8 | 2.38× faster |
| right shift | 3 elements | 254.4 | 106.6 | 2.39× faster |
| integer divide | 1,024 elements, int64 | 1,593.3 | 667.2 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,627.1 | 9,052.5 | 2.39× faster |
| empty like | 1,024 elements | 216.5 | 90.6 | 2.39× faster |
| operator.divmod | 3 elements | 612.4 | 255.6 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,608.9 | 671.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 1,958.0 | 2.40× faster |
| isinf | 3 elements | 236.5 | 98.3 | 2.41× faster |
| integer power | 3 elements, int64 | 249.5 | 103.7 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.3 | 427.0 | 2.42× faster |
| normalize | 1,024 elements | 1,464.5 | 604.5 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,470.8 | 5,558.3 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,225.0 | 916.7 | 2.43× faster |
| reshape | 3 elements | 417.3 | 171.9 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| integer pow | 3 elements, int64 | 254.0 | 104.4 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,585.4 | 5,579.2 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.8 | 562.5 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| integer divmod | 3 elements, int64 | 598.3 | 245.1 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.3 | 525.0 | 2.44× faster |
| integer operator.add | 3 elements, int64 | 269.4 | 110.2 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,450.0 | 5,500.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,042.0 | 3,687.5 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 593.8 | 241.7 | 2.46× faster |
| integer floor divide | 3 elements, int64 | 249.8 | 101.6 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 256.3 | 104.2 | 2.46× faster |
| Output reuse: isinf | 8 × 3, float64 | 256.3 | 104.2 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,666.5 | 1,895.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,041.5 | 3,667.0 | 2.47× faster |
| unravel index | 3 elements | 458.8 | 186.0 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 834.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,709.0 | 3,520.5 | 2.47× faster |
| copysign | 1,024 elements | 708.1 | 286.0 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| arccos | 3 elements | 234.0 | 94.3 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.5 | 3,500.0 | 2.48× faster |
| hypot | 3 elements | 257.9 | 103.8 | 2.48× faster |
| transpose | 1 × 3 | 238.1 | 95.8 | 2.49× faster |
| logical not | 3 elements | 230.8 | 92.8 | 2.49× faster |
| sin | 3 elements | 232.0 | 93.2 | 2.49× faster |
| transpose | 16 × 64 | 238.5 | 95.8 | 2.49× faster |
| tan | 3 elements | 232.8 | 93.4 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| count nonzero | 3 elements | 164.2 | 65.6 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.5 | 2,375.0 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,470.8 | 3,770.8 | 2.51× faster |
| column stack | 1,024 elements | 1,854.4 | 736.0 | 2.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.9 | 256.2 | 2.52× faster |
| cos | 3 elements | 234.3 | 92.9 | 2.52× faster |
| integer maximum | 3 elements, int64 | 253.3 | 100.4 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,443.7 | 570.8 | 2.53× faster |
| sign | 3 elements | 233.3 | 92.2 | 2.53× faster |
| bitwise and | 3 elements | 253.4 | 100.1 | 2.53× faster |
| integer remainder | 3 elements, int64 | 254.4 | 100.4 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 312.5 | 2.53× faster |
| bitwise xor | 3 elements | 255.0 | 100.6 | 2.53× faster |
| logical and | 3 elements | 261.2 | 103.0 | 2.54× faster |
| bitwise or | 3 elements | 255.2 | 100.5 | 2.54× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 100.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| integer positive | 3 elements, int64 | 227.7 | 89.1 | 2.56× faster |
| integer minimum | 3 elements, int64 | 255.1 | 99.8 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,584.0 | 1,791.0 | 2.56× faster |
| integer negative | 3 elements, int64 | 226.1 | 88.3 | 2.56× faster |
| isscalar | 1,024 elements | 471.9 | 184.2 | 2.56× faster |
| 3D vector component-wise division | pre-existing rows | 266.3 | 103.9 | 2.56× faster |
| squared distance | 1,024 elements | 981.5 | 382.3 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.5 | 2.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 252.1 | 2.58× faster |
| Output reuse: clip | 512 × 3, float64 | 2,248.0 | 870.9 | 2.58× faster |
| integer abs | 3 elements, int64 | 227.8 | 88.1 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 271.0 | 104.8 | 2.59× faster |
| integer absolute | 3 elements, int64 | 228.6 | 88.3 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.3 | 254.2 | 2.59× faster |
| positive | 3 elements | 231.0 | 89.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 541.0 | 208.5 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 274.7 | 105.8 | 2.60× faster |
| nonzero | 3 elements | 333.1 | 128.1 | 2.60× faster |
| 2D vector component-wise division | pre-existing rows | 265.0 | 101.7 | 2.61× faster |
| bitwise not | 3 elements | 232.0 | 88.9 | 2.61× faster |
| bitwise invert | 3 elements | 231.8 | 88.7 | 2.61× faster |
| isscalar | 3 elements | 469.4 | 179.6 | 2.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| invert | 3 elements | 232.4 | 88.8 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 141.6 | 2.62× faster |
| Output reuse: fabs | 8 × 3, float64 | 272.9 | 104.2 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,209.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| linalg.norm | 1,024 elements | 813.5 | 310.5 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,972.9 | 2,660.4 | 2.62× faster |
| unravel index | 1,024 elements | 1,848.5 | 705.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 154.1 | 2.62× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 93.7 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 333.0 | 2.63× faster |
| integer mod | 3 elements, int64 | 258.9 | 98.5 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 792.0 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.1 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.7 | 262.5 | 2.64× faster |
| operator.right shift | 3 elements | 269.0 | 102.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 916.0 | 2.64× faster |
| maximum | 3 elements | 262.0 | 99.3 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| integer operator.power | 3 elements, int64 | 264.7 | 100.1 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 291.0 | 2.65× faster |
| integer equal | 3 elements, int64 | 253.3 | 95.6 | 2.65× faster |
| minimum | 3 elements | 262.2 | 98.9 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,237.5 | 1,975.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 3,958.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| integer less | 3 elements, int64 | 255.8 | 95.9 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 256.3 | 96.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 3,917.0 | 2.67× faster |
| integer not equal | 3 elements, int64 | 255.5 | 95.5 | 2.68× faster |
| count nonzero | 1,024 elements | 504.4 | 188.5 | 2.68× faster |
| operator.left shift | 3 elements | 271.4 | 101.4 | 2.68× faster |
| integer remainder | 1,024 elements, int64 | 1,826.2 | 681.6 | 2.68× faster |
| searchsorted | 1,024 elements | 7,979.0 | 2,976.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,709.0 | 2.68× faster |
| integer mod | 1,024 elements, int64 | 1,833.0 | 683.4 | 2.68× faster |
| integer greater | 3 elements, int64 | 256.5 | 95.3 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 3,750.0 | 2.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| sqrt | 3 elements | 224.5 | 83.2 | 2.70× faster |
| integer less equal | 3 elements, int64 | 259.0 | 95.6 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 3,750.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.5 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,167.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,814.3 | 668.2 | 2.72× faster |
| integer power | 1,024 elements, int64 | 1,814.4 | 668.2 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,770.5 | 4,333.0 | 2.72× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,871.2 | 688.8 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 358.4 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 229.5 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.3 | 625.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,125.0 | 3,333.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 620.9 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| operator.floordiv | 3 elements | 270.9 | 98.4 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.5 | 663.4 | 2.75× faster |
| greater equal | 3 elements | 264.0 | 95.8 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,666.0 | 4,958.0 | 2.76× faster |
| less equal | 3 elements | 263.1 | 95.4 | 2.76× faster |
| Array method: sum | 1,024 elements | 576.2 | 208.8 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 862.5 | 312.5 | 2.76× faster |
| less | 3 elements | 264.2 | 95.7 | 2.76× faster |
| equal | 3 elements | 263.1 | 95.3 | 2.76× faster |
| column stack | 3 elements | 1,052.1 | 381.0 | 2.76× faster |
| arange | 3 elements | 257.7 | 93.2 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,250.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,895.5 | 4,292.0 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 833.0 | 2.78× faster |
| not equal | 3 elements | 264.6 | 95.3 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,667.0 | 4,916.5 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,666.0 | 959.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 959.0 | 2.78× faster |
| greater | 3 elements | 264.4 | 95.0 | 2.78× faster |
| negative | 3 elements | 231.1 | 82.8 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.9 | 141.7 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,083.0 | 3,250.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 267.5 | 95.7 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| absolute | 3 elements | 233.4 | 83.0 | 2.81× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.6 | 96.2 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 233.0 | 82.8 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 270.5 | 96.1 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.5 | 4,729.5 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 270.1 | 95.8 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.0 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 270.2 | 95.8 | 2.82× faster |
| diag | 32 elements | 917.3 | 325.2 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.0 | 3,084.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 3,083.5 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| abs | 3 elements | 234.2 | 82.9 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 271.5 | 96.1 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 240.3 | 85.0 | 2.83× faster |
| vstack | 3 elements | 1,131.5 | 399.6 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 270.5 | 95.5 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.1 | 2,858.4 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,354.0 | 4,708.5 | 2.84× faster |
| stack | 1,024 elements | 1,563.8 | 550.9 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.2 | 95.4 | 2.84× faster |
| ix  | 1,024 elements | 1,294.3 | 454.8 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 238.2 | 83.6 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 236.9 | 83.0 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,093.7 | 733.4 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 993.8 | 348.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 750.0 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 570.8 | 2.86× faster |
| operator.xor | 3 elements | 274.5 | 95.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 291.0 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 274.5 | 95.8 | 2.87× faster |
| floor divide | 1,024 elements | 5,140.6 | 1,793.1 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,291.0 | 2.87× faster |
| Array method: astype | 1,024 elements | 648.8 | 225.5 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.3 | 487.5 | 2.89× faster |
| bool | scalar 1,024 | 160.4 | 55.4 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,895.5 | 1,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.5 | 791.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 84.7 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 246.5 | 85.0 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.1 | 81.9 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| bool | scalar 3 | 160.6 | 55.2 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| take | 1,024 elements | 2,861.9 | 981.7 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 750.0 | 2.92× faster |
| round.decimals | 3 elements | 1,413.5 | 484.6 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,312.5 | 791.0 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 431.3 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 242.9 | 82.7 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| around.decimals | 3 elements | 1,420.6 | 483.3 | 2.94× faster |
| integer operator.absolute | 3 elements, int64 | 241.3 | 82.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| matmul | 1,024 elements | 653.6 | 221.9 | 2.95× faster |
| squeeze | 1 × 3 | 195.6 | 66.3 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,175.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,459.0 | 833.0 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 612.5 | 2.96× faster |
| fliplr | 1,024 elements | 228.3 | 77.1 | 2.96× faster |
| fliplr | 3 elements | 228.5 | 77.1 | 2.96× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 354.2 | 2.96× faster |
| dot | 1,024 elements | 505.2 | 170.4 | 2.96× faster |
| random.uniform | 1,024 elements | 5,102.9 | 1,720.6 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 813.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| Arguments: searchsorted right | 512 elements | 658.4 | 220.8 | 2.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.3 | 320.8 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| ix  | 3 elements | 1,295.7 | 432.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| determinant | 32 × 32 | 4,784.8 | 1,595.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,458.5 | 3.00× faster |
| floor | 3 elements | 232.2 | 77.4 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 4,458.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,541.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,375.0 | 791.0 | 3.00× faster |
| ceil | 3 elements | 232.4 | 77.4 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,497.9 | 497.9 | 3.01× faster |
| array | 1,024 elements | 20,034.2 | 6,656.5 | 3.01× faster |
| linalg.det | 32 × 32 | 4,805.2 | 1,595.5 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,042.0 | 4,292.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,729.2 | 1,554.2 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,062.5 | 4,292.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,039.5 | 3,954.2 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,145.5 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,652.1 | 541.6 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.5 | 3.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 133.4 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.3 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 625.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,687.5 | 4,459.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| Array method: max | 3 elements | 377.5 | 122.6 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 270.5 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 258.4 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| diff | 1,024 elements | 1,339.6 | 434.6 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 537.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,645.5 | 1,500.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,312.5 | 4,291.0 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 704.1 | 3.10× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,770.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,333.0 | 4,291.0 | 3.11× faster |
| inner | 1,024 elements | 602.3 | 193.8 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 972.9 | 312.5 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,209.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,896.0 | 1,250.0 | 3.12× faster |
| Output reuse: round | 512 × 3, float64 | 818.8 | 262.5 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 304.2 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 500.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| Array method: prod | 3 elements | 444.4 | 141.7 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| Array method: min | 3 elements | 378.4 | 120.4 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 308.3 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| random.rand | 3 elements | 345.4 | 109.6 | 3.15× faster |
| diag | 3 elements | 665.2 | 211.0 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 762.5 | 241.6 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,470.8 | 2,366.7 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| hypot | 1,024 elements | 2,275.5 | 719.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 500.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| array equiv | 3 elements | 925.8 | 292.3 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 687.5 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,247.9 | 1,970.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 959.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,243.7 | 704.2 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 511.0 | 160.0 | 3.19× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| distance | 1,024 elements | 1,313.0 | 410.5 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| eye | 32 × 32 | 989.8 | 309.0 | 3.20× faster |
| positive | 1,024 elements | 629.3 | 196.4 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 314.6 | 98.1 | 3.21× faster |
| hstack | 1,024 elements | 1,151.9 | 359.1 | 3.21× faster |
| flatnonzero | 3 elements | 576.9 | 179.8 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,104.5 | 2,834.0 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.0 | 479.5 | 3.21× faster |
| frombuffer.offset | 3 elements | 318.3 | 99.0 | 3.22× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 229.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| 3D vector negation | pre-existing rows | 247.1 | 76.6 | 3.23× faster |
| not equal | 1,024 elements | 674.7 | 208.8 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 625.0 | 3.23× faster |
| less equal | 1,024 elements | 674.2 | 208.5 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,133.4 | 350.0 | 3.24× faster |
| greater equal | 1,024 elements | 676.2 | 208.7 | 3.24× faster |
| greater | 1,024 elements | 676.0 | 208.6 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 1,016.7 | 3.24× faster |
| less | 1,024 elements | 675.9 | 208.5 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,187.5 | 2,834.0 | 3.24× faster |
| equal | 1,024 elements | 675.1 | 208.2 | 3.24× faster |
| 2D vector negation | pre-existing rows | 247.1 | 76.1 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 3,041.0 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,645.9 | 814.6 | 3.25× faster |
| broadcast arrays | 1,024 elements | 775.2 | 238.5 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 979.5 | 3.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 308.4 | 3.26× faster |
| broadcast arrays | 3 elements | 776.0 | 238.3 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,125.0 | 959.0 | 3.26× faster |
| squared length | 1,024 elements | 522.2 | 160.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 917.0 | 3.27× faster |
| moveaxis | 1 × 3 | 1,562.1 | 477.1 | 3.27× faster |
| moveaxis | 16 × 64 | 1,572.3 | 479.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 584.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 13,995.0 | 4,261.2 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,564.6 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,062.5 | 625.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 4,042.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,333.0 | 4,020.5 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 562.5 | 3.33× faster |
| int64 | scalar 1,024 | 185.0 | 55.4 | 3.34× faster |
| cumprod | 1,024 elements | 4,482.8 | 1,341.3 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 959.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 379.1 | 3.36× faster |
| all | 1,024 elements | 1,467.0 | 434.0 | 3.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.5 | 542.0 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 358.4 | 3.38× faster |
| rollaxis | 16 × 64 | 387.9 | 114.6 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,391.7 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.2 | 333.3 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,243.7 | 660.4 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 1,529.2 | 3.41× faster |
| intp | scalar 1,024 | 185.0 | 54.2 | 3.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,104.5 | 3,833.5 | 3.42× faster |
| array equiv | 1,024 elements | 1,385.2 | 405.2 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 3,833.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| vecdot | 1,024 elements | 607.9 | 177.5 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.0 | 958.0 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,726.3 | 501.7 | 3.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,177.0 | 341.7 | 3.44× faster |
| rollaxis | 1 × 3 | 392.9 | 114.0 | 3.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 2,537.5 | 3.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 917.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| operator.matmul | 1,024 elements | 657.3 | 190.0 | 3.46× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,464.6 | 1,579.2 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,250.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| array equal | 3 elements | 767.7 | 221.0 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,522.9 | 437.5 | 3.48× faster |
| full | 1,024 elements | 639.0 | 183.5 | 3.48× faster |
| logical or | 1,024 elements | 1,063.9 | 305.3 | 3.48× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 167.0 | 3.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.4 | 216.7 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.3 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 208.0 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,291.0 | 1,792.0 | 3.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 937.5 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 584.0 | 166.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 917.0 | 3.52× faster |
| eye | 2 × 2 | 679.4 | 192.9 | 3.52× faster |
| trace | 32 × 32 | 686.9 | 195.0 | 3.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 125.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 618.7 | 175.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,062.5 | 583.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 917.0 | 3.54× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.9 | 266.6 | 3.55× faster |
| Array method: any | 3 elements | 719.8 | 202.3 | 3.56× faster |
| diff | 3 elements | 1,120.8 | 315.0 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 854.5 | 3.56× faster |
| where | 1,024 elements | 1,040.8 | 292.4 | 3.56× faster |
| int64 | scalar 3 | 196.5 | 55.2 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| Array protocol: iter | 3 int64 elements | 426.3 | 119.2 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,709.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 1,416.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,229.5 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,347.5 | 1,765.0 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,937.5 | 3,041.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 834.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,146.0 | 1,708.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,687.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.2 | 264.6 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,706.3 | 1,304.2 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 958.0 | 3.61× faster |
| divmod | 3 elements | 612.9 | 169.7 | 3.61× faster |
| intp | scalar 3 | 195.8 | 54.2 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 541.5 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 437.5 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 541.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,950.0 | 6,564.6 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,666.0 | 2,375.0 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,012.5 | 6,579.2 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,195.8 | 1,970.8 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,583.5 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 834.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,541.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,650.0 | 1,804.1 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,268.8 | 1,970.8 | 3.69× faster |
| array equal | 1,024 elements | 1,226.0 | 332.3 | 3.69× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 110.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 625.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 418.7 | 3.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 562.5 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,708.5 | 1,541.0 | 3.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.2 | 237.5 | 3.71× faster |
| full like | 1,024 elements | 748.5 | 201.7 | 3.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,208.0 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,864.6 | 500.0 | 3.73× faster |
| trace | 1 × 3 | 674.0 | 180.6 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,525.0 | 6,570.9 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 110.4 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.5 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| take | 3 elements | 582.1 | 155.0 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,531.2 | 6,527.1 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,677.0 | 445.8 | 3.76× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,542.0 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 216.6 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,093.7 | 1,881.3 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.0 | 458.0 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 804.2 | 212.5 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 417.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 916.0 | 3.80× faster |
| identity | 32 × 32 | 1,230.8 | 323.7 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 791.0 | 208.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.5 | 750.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,131.3 | 6,589.6 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.5 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.5 | 1,500.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,520.5 | 917.0 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,291.6 | 6,581.3 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,381.3 | 6,587.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,459.0 | 1,416.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 519.0 | 134.5 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.9 | 133.6 | 3.86× faster |
| stack | 3 elements | 1,231.5 | 318.3 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.8 | 1,412.5 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 987.5 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,666.5 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,542.0 | 1,687.5 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.5 | 1,375.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,500.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.5 | 1,500.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.6 | 133.6 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,666.0 | 3.90× faster |
| isneginf | 1,024 elements | 1,134.6 | 290.8 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 875.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 896.0 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 245.9 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,600.0 | 6,535.4 | 3.92× faster |
| expand dims | 1,024 elements | 917.7 | 234.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,667.0 | 3.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 583.0 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 400.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,375.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,375.0 | 3.94× faster |
| ones | 1,024 elements | 714.8 | 181.2 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| round | 1,024 elements | 781.8 | 197.7 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| expand dims | 3 elements | 918.7 | 231.7 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.9 | 135.9 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,145.5 | 1,041.5 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 167.0 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 167.0 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 542.8 | 136.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.3 | 127.1 | 3.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.5 | 113.3 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,667.0 | 417.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.5 | 875.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,166.0 | 1,041.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 333.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 583.0 | 145.5 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 145.5 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 145.5 | 4.01× faster |
| ravel multi index | 3 elements | 592.1 | 147.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,041.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,209.0 | 1,541.0 | 4.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 543.6 | 134.9 | 4.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.4 | 410.4 | 4.04× faster |
| around | 1,024 elements | 801.7 | 197.7 | 4.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,083.0 | 4.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.4 | 408.3 | 4.06× faster |
| broadcast shapes | 1,024 elements | 775.4 | 190.8 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 542.0 | 4.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,520.5 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 158.4 | 4.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 235.4 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 521.9 | 127.0 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 334.0 | 4.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 833.0 | 4.13× faster |
| fromiter | 1,024 elements | 11,798.7 | 2,856.9 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.0 | 125.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.5 | 1,500.0 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.1 | 127.8 | 4.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| broadcast shapes | 3 elements | 786.3 | 189.0 | 4.16× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.9 | 124.9 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.5 | 1,375.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.2 | 270.9 | 4.17× faster |
| integer divide | 3 elements, int64 | 535.5 | 128.2 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 187.5 | 4.18× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 231.3 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,270.5 | 1,500.0 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,375.0 | 4.18× faster |
| integer true divide | 3 elements, int64 | 537.1 | 128.4 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 667.0 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,191.7 | 762.5 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,617.9 | 4,686.3 | 4.19× faster |
| argmax | 1,024 elements | 1,299.8 | 310.4 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,392.3 | 1,045.2 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.6 | 129.4 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.3 | 121.7 | 4.21× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,770.5 | 1,125.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.4 | 127.6 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 795.9 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.6 | 504.2 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.5 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 758.4 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 708.0 | 166.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 708.0 | 166.0 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.0 | 127.5 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,459.0 | 4.28× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.1 | 187.5 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,091.6 | 487.5 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.9 | 325.0 | 4.30× faster |
| ptp | 1,024 elements | 1,488.1 | 345.6 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 19,872.1 | 4,612.5 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 541.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 498.3 | 115.4 | 4.32× faster |
| Array method: sum | 3 elements | 381.6 | 88.3 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.8 | 124.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 625.0 | 4.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,156.3 | 266.6 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,367.9 | 315.0 | 4.34× faster |
| identity | 2 × 2 | 908.5 | 209.2 | 4.34× faster |
| array split | 1,024 elements | 3,502.1 | 805.6 | 4.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 541.0 | 4.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,160.5 | 266.6 | 4.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,459.0 | 2,167.0 | 4.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.9 | 187.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 209.0 | 4.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 917.0 | 4.38× faster |
| interp | 3 elements | 500.2 | 114.0 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 625.0 | 4.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 916.5 | 4.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,077.1 | 470.8 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,173.0 | 943.8 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| bincount | 1,024 elements | 1,548.8 | 349.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| integer operator.true divide | 3 elements, int64 | 537.7 | 121.2 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 833.0 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| meshgrid | two 3-element vectors | 5,808.5 | 1,301.5 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 541.0 | 4.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 834.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| split | 1,024 elements | 3,806.7 | 846.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,312.5 | 291.0 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.5 | 1,209.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,187.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 584.0 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,979.2 | 1,093.7 | 4.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.5 | 4.56× faster |
| broadcast to | 1,024 elements | 1,390.4 | 304.8 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.0 | 625.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| broadcast to | 3 elements | 1,391.5 | 304.2 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| array split | 3 elements | 3,004.0 | 654.4 | 4.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.5 | 1,041.5 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| prod | 1,024 elements | 2,122.5 | 458.3 | 4.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 625.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 458.3 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| where | 3 elements | 520.9 | 112.2 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 291.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,354.5 | 291.0 | 4.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 750.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 875.0 | 187.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.9 | 96.5 | 4.67× faster |
| indices | 32 × 32 | 2,034.8 | 435.2 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector addition | existing row, tuple as right operand | 448.7 | 95.2 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,816.7 | 1,445.8 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| split | 3 elements | 3,421.0 | 723.8 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.4 | 541.7 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.8 | 93.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 458.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 458.0 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.7 | 94.8 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,437.5 | 937.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 541.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.5 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as left operand | 451.8 | 95.3 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,256.3 | 475.0 | 4.75× faster |
| full | 3 elements | 476.0 | 100.2 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,879.1 | 1,025.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| ones like | 1,024 elements | 872.5 | 182.9 | 4.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 917.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,352.1 | 283.4 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.0 | 93.3 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,131.2 | 445.8 | 4.78× faster |
| zeros like | 1,024 elements | 805.1 | 168.4 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,395.5 | 291.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,396.0 | 291.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.5 | 667.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 333.5 | 4.81× faster |
| matmul | 3 elements | 514.1 | 106.8 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,833.3 | 6,812.5 | 4.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 473.4 | 98.2 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 458.0 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.0 | 604.5 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.3 | 92.4 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,554.2 | 320.9 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 833.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.6 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| full like | 3 elements | 582.5 | 119.6 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 875.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,646.0 | 542.0 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.9 | 96.7 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 475.8 | 97.2 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.5 | 94.8 | 4.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.0 | 89.8 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,666.5 | 2,167.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| flatnonzero | 1,024 elements | 2,589.2 | 525.8 | 4.92× faster |
| 3D vector addition | existing row, tuple as right operand | 472.6 | 95.8 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| nonzero | 1,024 elements | 2,349.0 | 475.4 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,645.5 | 333.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 395.5 | 4.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 562.5 | 4.96× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 875.0 | 4.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 916.0 | 4.98× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,885.4 | 579.2 | 4.98× faster |
| sum | 1,024 elements | 1,052.9 | 211.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 542.0 | 5.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,374.5 | 875.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 470.1 | 94.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,338.3 | 1,063.8 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.7 | 93.9 | 5.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.0 | 916.5 | 5.02× faster |
| vecdot | 3 elements | 461.7 | 91.9 | 5.02× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 542.0 | 5.04× faster |
| repeat | 3 elements | 564.8 | 112.1 | 5.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 541.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,479.5 | 292.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 583.5 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.7 | 91.7 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,083.0 | 1,979.5 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,743.8 | 5,833.3 | 5.10× faster |
| mod | 1,024 elements | 5,304.7 | 1,038.2 | 5.11× faster |
| remainder | 1,024 elements | 5,309.3 | 1,038.0 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,862.5 | 558.3 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,958.0 | 5.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.5 | 750.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.4 | 437.5 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 154.2 | 5.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,464.6 | 858.3 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 833.0 | 5.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.8 | 320.9 | 5.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| amin | 1,024 elements | 912.7 | 175.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| amax | 1,024 elements | 913.5 | 174.8 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,396.0 | 458.0 | 5.23× faster |
| integer operator.matmul | 3 elements, int64 | 495.5 | 94.7 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 875.0 | 5.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.0 | 875.0 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,383.3 | 5,787.5 | 5.25× faster |
| rad2deg | 1,024 elements | 1,268.4 | 241.0 | 5.26× faster |
| clip | 1,024 elements | 1,881.2 | 357.1 | 5.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 116.7 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 302.3 | 57.2 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 333.3 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 542.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,866.7 | 350.0 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 283.4 | 5.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,850.0 | 533.3 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 708.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.5 | 459.0 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,792.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 291.0 | 5.37× faster |
| degrees | 1,024 elements | 1,270.9 | 236.5 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 812.5 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 270.5 | 5.39× faster |
| Array method: all | 3 elements | 638.9 | 118.4 | 5.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,854.5 | 1,812.5 | 5.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,518.8 | 279.2 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.0 | 375.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,000.0 | 5.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 625.0 | 5.47× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 1,118.8 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 584.0 | 5.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 687.5 | 125.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| Array method: any | 1,024 elements | 1,116.0 | 201.9 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 135.4 | 5.54× faster |
| random.randint | 1,024 elements | 8,498.3 | 1,530.8 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,527.0 | 275.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,550.8 | 636.3 | 5.58× faster |
| interp.unordered | 1,024 elements | 51,932.1 | 9,286.9 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,412.5 | 429.2 | 5.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 541.0 | 5.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,520.5 | 625.0 | 5.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| linspace: dtype=float64 | 512 samples | 2,995.9 | 529.2 | 5.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,395.9 | 766.6 | 5.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| radians | 1,024 elements | 1,268.7 | 219.5 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 1,834.0 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,150.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 417.0 | 5.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,183.3 | 204.2 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| deg2rad | 1,024 elements | 1,270.7 | 219.1 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| inner | 3 elements | 463.1 | 79.4 | 5.83× faster |
| Array method: mean | 3 elements | 1,153.5 | 197.7 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 520.5 | 5.84× faster |
| argmax | 3 elements | 616.2 | 105.0 | 5.87× faster |
| fabs | 1,024 elements | 1,266.0 | 215.4 | 5.88× faster |
| argwhere | 1,024 elements | 3,757.4 | 637.7 | 5.89× faster |
| tile | 1,024 elements | 1,908.8 | 322.7 | 5.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 541.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.5 | 667.0 | 5.93× faster |
| argmin | 3 elements | 614.6 | 103.5 | 5.94× faster |
| searchsorted | 3 elements | 563.7 | 94.8 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,789.5 | 1,295.8 | 6.01× faster |
| unique: return index | 512 elements | 13,737.5 | 2,279.2 | 6.03× faster |
| hstack | 3 elements | 822.6 | 136.1 | 6.04× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,212.5 | 200.0 | 6.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 179.1 | 6.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,404.2 | 395.8 | 6.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,191.6 | 360.4 | 6.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 417.0 | 6.10× faster |
| operator.matmul | 3 elements | 509.2 | 83.5 | 6.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,541.7 | 416.7 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,245.8 | 366.7 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 154.2 | 6.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 283.4 | 6.23× faster |
| around | 3 elements | 614.2 | 97.7 | 6.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.9 | 533.3 | 6.32× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 417.0 | 6.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.2 | 254.1 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,152.1 | 179.2 | 6.43× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 191.6 | 6.44× faster |
| argsort | 3 elements, non-monotonic | 737.1 | 114.2 | 6.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 914.6 | 141.6 | 6.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,354.5 | 209.0 | 6.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,337.5 | 6.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,146.0 | 792.0 | 6.50× faster |
| mean | 1,024 elements | 1,556.7 | 239.0 | 6.51× faster |
| linspace: dtype=int64 | 512 samples | 3,745.8 | 575.0 | 6.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 625.0 | 6.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 417.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,021.0 | 458.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 479.5 | 6.60× faster |
| dot | 3 elements | 363.0 | 54.9 | 6.61× faster |
| diagflat | 32 elements | 2,485.4 | 375.6 | 6.62× faster |
| unique: return index | 8 elements | 2,620.9 | 395.9 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 54.9 | 6.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 845.8 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.5 | 458.5 | 6.63× faster |
| ones | 3 elements | 540.0 | 80.9 | 6.67× faster |
| 2D vector dot product | pre-existing rows | 361.8 | 54.2 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 416.5 | 6.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| Output reuse: all | 8 × 3, float64 | 1,158.3 | 170.9 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.9 | 150.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 658.3 | 6.83× faster |
| Output reuse: any | 8 × 3, float64 | 1,166.7 | 170.8 | 6.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,281.3 | 2,950.0 | 6.88× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.4 | 179.2 | 6.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,458.5 | 791.0 | 6.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 133.3 | 6.94× faster |
| isclose | 1,024 elements | 9,555.0 | 1,366.9 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.0 | 417.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| ones like | 3 elements | 695.2 | 99.4 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 417.0 | 7.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.5 | 458.0 | 7.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,802.0 | 1,818.8 | 7.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.5 | 458.0 | 7.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 459.0 | 7.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.5 | 500.0 | 7.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 417.0 | 7.10× faster |
| 3D vector squared length | pre-existing rows | 381.1 | 53.7 | 7.10× faster |
| round | 3 elements | 602.1 | 84.8 | 7.10× faster |
| squared length | 3 elements | 381.1 | 53.6 | 7.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,518.7 | 1,754.1 | 7.14× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,172.9 | 304.1 | 7.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,483.4 | 1,745.8 | 7.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.5 | 792.0 | 7.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 375.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,104.5 | 292.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D vector squared length | pre-existing rows | 382.4 | 53.0 | 7.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 458.0 | 7.23× faster |
| linspace: dtype=bool | 512 samples | 3,406.3 | 470.9 | 7.23× faster |
| argmin | 1,024 elements | 1,304.6 | 179.6 | 7.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,495.9 | 341.7 | 7.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,483.4 | 337.5 | 7.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 208.5 | 7.39× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,212.5 | 6,745.8 | 7.44× faster |
| outer | 3 elements | 1,054.0 | 141.0 | 7.48× faster |
| allclose | 1,024 elements | 10,661.7 | 1,425.0 | 7.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,854.0 | 1,583.0 | 7.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 458.5 | 7.54× faster |
| linspace: dtype=int64 | 8 samples | 2,983.3 | 393.7 | 7.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,516.7 | 200.0 | 7.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,491.7 | 195.9 | 7.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 377.0 | 7.63× faster |
| isposinf | 1,024 elements | 1,452.5 | 190.4 | 7.63× faster |
| linspace: dtype=float64 | 8 samples | 2,608.3 | 341.7 | 7.63× faster |
| cumsum | 3 elements | 830.2 | 108.5 | 7.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,879.1 | 2,710.4 | 7.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 416.0 | 7.71× faster |
| ptp | 3 elements | 1,303.7 | 168.8 | 7.72× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 122.9 | 7.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,156.0 | 149.0 | 7.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 458.0 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,104.6 | 522.5 | 7.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 417.0 | 7.89× faster |
| isneginf | 3 elements | 770.0 | 96.5 | 7.98× faster |
| Arguments: interp period | 8 elements | 5,495.8 | 687.5 | 7.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.7 | 120.8 | 8.00× faster |
| zeros like | 3 elements | 641.1 | 79.5 | 8.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.3 | 100.0 | 8.08× faster |
| squared distance | 3 elements | 621.1 | 76.8 | 8.09× faster |
| outer | 1,024 elements | 8,499.8 | 1,050.6 | 8.09× faster |
| random.uniform | 3 elements | 1,067.5 | 131.7 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 625.1 | 77.0 | 8.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,708.5 | 209.0 | 8.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 208.0 | 8.21× faster |
| linspace: endpoint=False | 512 samples | 2,616.7 | 316.6 | 8.27× faster |
| prod | 3 elements | 827.5 | 99.8 | 8.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,173.0 | 502.0 | 8.31× faster |
| cumprod | 3 elements | 804.0 | 96.7 | 8.31× faster |
| linspace: retstep=True | 512 samples | 2,845.9 | 341.6 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,975.8 | 1,795.4 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 622.4 | 74.3 | 8.38× faster |
| indices | 2 × 2 | 1,461.2 | 173.8 | 8.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 195.9 | 8.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 375.0 | 8.44× faster |
| linspace: dtype=bool | 8 samples | 2,750.0 | 325.0 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.0 | 645.9 | 8.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,102.1 | 129.2 | 8.53× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,683.3 | 195.9 | 8.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,254.2 | 145.9 | 8.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,833.5 | 1,375.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 667.0 | 8.62× faster |
| diagflat | 3 elements | 2,234.2 | 258.1 | 8.66× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,156.3 | 133.4 | 8.67× faster |
| any | 3 elements | 1,062.1 | 121.9 | 8.71× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 254.1 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,893.7 | 441.6 | 8.82× faster |
| linspace: retstep=True | 8 samples | 2,420.9 | 270.9 | 8.94× faster |
| interp.periodic | 3 elements | 5,152.5 | 574.0 | 8.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,270.5 | 250.0 | 9.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 458.5 | 9.09× faster |
| distance | 3 elements | 955.4 | 103.2 | 9.26× faster |
| 3D vector distance | pre-existing rows | 958.9 | 103.2 | 9.29× faster |
| sum | 3 elements | 845.1 | 90.3 | 9.36× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,358.3 | 358.4 | 9.37× faster |
| amax | 3 elements | 819.7 | 86.4 | 9.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,187.5 | 125.0 | 9.50× faster |
| linspace | 1,024 elements | 2,974.9 | 313.0 | 9.50× faster |
| 2D vector distance | pre-existing rows | 956.8 | 100.3 | 9.54× faster |
| amin | 3 elements | 816.2 | 85.5 | 9.55× faster |
| clip | 3 elements | 1,148.3 | 119.2 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,177.1 | 225.0 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,172.9 | 222.9 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.5 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,448.1 | 348.3 | 9.90× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 102.1 | 10.20× faster |
| Output reuse: mean | 8 × 3, float64 | 2,093.8 | 204.2 | 10.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,806.2 | 175.0 | 10.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 584.0 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,520.5 | 625.0 | 10.43× faster |
| isposinf | 3 elements | 1,001.0 | 95.8 | 10.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,542.0 | 625.0 | 10.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.0 | 584.0 | 10.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 583.0 | 10.58× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,645.8 | 154.2 | 10.67× faster |
| linalg.norm | 3 elements | 670.8 | 61.7 | 10.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,310.4 | 670.8 | 10.90× faster |
| 3D vector length (norm) | pre-existing rows | 682.6 | 61.7 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,479.5 | 583.0 | 11.11× faster |
| 2D vector length (norm) | pre-existing rows | 680.5 | 60.7 | 11.21× faster |
| mean | 3 elements | 1,352.1 | 120.4 | 11.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,071.5 | 180.4 | 11.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 208.0 | 11.62× faster |
| interp | 1,024 elements | 4,870.8 | 417.5 | 11.67× faster |
| any | 1,024 elements | 1,455.4 | 122.3 | 11.90× faster |
| random.randint | 3 elements | 2,213.7 | 184.4 | 12.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,927.1 | 1,208.3 | 12.35× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.8 | 120.8 | 12.38× faster |
| all | 3 elements | 1,059.3 | 84.6 | 12.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 458.5 | 12.77× faster |
| linalg.det | 3 × 3 | 1,408.4 | 110.3 | 12.77× faster |
| determinant | 3 × 3 | 1,418.3 | 110.4 | 12.85× faster |
| Output reuse: var | 8 × 3, float64 | 5,075.0 | 393.8 | 12.89× faster |
| unique: return counts | 8 elements | 4,464.6 | 345.8 | 12.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,917.0 | 458.0 | 12.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,591.6 | 200.0 | 12.96× faster |
| roll | 3 elements | 3,266.2 | 248.3 | 13.15× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,683.3 | 2,325.0 | 13.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,577.1 | 570.8 | 13.27× faster |
| Output reuse: std | 8 × 3, float64 | 5,364.6 | 400.0 | 13.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,263.1 | 92.1 | 13.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,323.0 | 2,256.2 | 13.88× faster |
| normalize | 3 elements | 1,076.5 | 77.1 | 13.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,875.0 | 133.3 | 14.07× faster |
| linspace | 3 elements | 2,274.7 | 161.2 | 14.11× faster |
| tile | 3 elements | 1,627.5 | 115.2 | 14.13× faster |
| Arguments: unique equal nan | 8 elements | 4,370.9 | 308.3 | 14.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| 3D vector normalization | pre-existing rows | 1,119.4 | 77.1 | 14.52× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,700.0 | 2,320.9 | 14.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,464.6 | 1,879.2 | 14.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,606.2 | 1,875.0 | 14.72× faster |
| 2D vector normalization | pre-existing rows | 1,119.0 | 75.7 | 14.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,166.5 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,187.5 | 417.0 | 14.84× faster |
| Arguments: unique options | 8 elements | 7,525.0 | 504.1 | 14.93× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 333.0 | 15.02× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,935.4 | 1,850.0 | 15.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,056.2 | 1,850.0 | 15.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,084.0 | 333.0 | 15.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 375.0 | 15.33× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,781.2 | 441.6 | 15.36× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,766.7 | 816.7 | 15.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,545.8 | 1,612.5 | 15.84× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,239.6 | 329.2 | 15.92× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.4 | 145.8 | 16.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,879.2 | 1,604.2 | 16.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,235.0 | 1,667.7 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,150.0 | 314.6 | 16.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,459.0 | 333.0 | 16.39× faster |
| nanmax | 3 elements, finite/NaN | 1,521.0 | 91.9 | 16.55× faster |
| nanmin | 3 elements, finite/NaN | 1,519.8 | 90.8 | 16.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,604.2 | 1,583.3 | 16.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,550.0 | 329.1 | 16.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,893.7 | 1,583.3 | 16.99× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,114.6 | 300.0 | 17.05× faster |
| random.seed | seed value | 1,486.9 | 86.5 | 17.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,770.5 | 334.0 | 17.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,425.0 | 304.2 | 17.83× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,418.7 | 295.9 | 18.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 187.5 | 18.55× faster |
| Array protocol: contains | 3 int64 elements | 957.8 | 50.5 | 18.97× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,643.8 | 695.8 | 19.61× faster |
| unique | 3 elements | 3,959.0 | 183.5 | 21.57× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,439.5 | 2,300.0 | 22.36× faster |
| unique | 1,024 elements | 13,585.8 | 521.9 | 26.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,816.7 | 598.0 | 26.45× faster |
| std | 3 elements | 4,598.3 | 169.4 | 27.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,227.5 | 1,302.1 | 28.59× faster |
| unique: axis=0, return index | 8 × 2 | 12,923.0 | 433.4 | 29.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,943.8 | 600.0 | 29.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,202.1 | 5,450.0 | 31.96× faster |
| unique: axis=0, return counts | 512 × 2 | 129,491.7 | 3,933.3 | 32.92× faster |
| unique: axis=0, return counts | 8 × 2 | 14,708.3 | 441.7 | 33.30× faster |
| isclose | 3 elements | 7,221.2 | 213.5 | 33.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,650.0 | 3,993.7 | 36.22× faster |
| unique: axis=0, return index | 512 × 2 | 137,222.9 | 3,408.3 | 40.26× faster |
| allclose | 3 elements | 8,305.4 | 123.5 | 67.25× faster |
| cross | 3 elements | 9,461.5 | 81.1 | 116.66× faster |
| 3D vector cross product | pre-existing rows | 9,636.4 | 81.2 | 118.67× faster |
| Array protocol: repr | 3 int64 elements | 9,916.0 | 80.8 | 122.72× faster |
| coplanar | 4 points | 11,462.7 | 47.9 | 239.30× faster |
| coplanar | 1,024 points | 694,039.0 | 1,082.3 | 641.26× faster |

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

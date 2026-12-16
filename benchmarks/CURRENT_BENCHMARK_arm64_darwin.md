# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:48 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,752.7 | 2,834.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.6 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 300.0 | 304.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,018.8 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 58.7 | 58.7 | same speed |
| asarray | 1,024 elements | 58.8 | 58.3 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,041.6 | 9,920.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,831.2 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.1 | 135.9 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 220.0 | 208.1 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 204.1 | 192.6 | 1.06× faster |
| Array method: tolist | 3 elements | 110.4 | 102.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,687.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,743.8 | 10,561.7 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 6,833.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,695.6 | 46,836.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,999.6 | 58,919.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,923.1 | 51,542.3 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.1 | 1,074.4 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,869.2 | 38,453.5 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,437.5 | 1.17× faster |
| Array method: transpose | 3 elements | 149.4 | 126.7 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 6,604.5 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,604.5 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 18,770.5 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 404.2 | 333.3 | 1.21× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.9 | 8,729.2 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,291.7 | 5,137.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 157.1 | 127.5 | 1.23× faster |
| arcsinh | 1,024 elements | 7,267.5 | 5,860.6 | 1.24× faster |
| Array method: reshape | 3 elements | 143.2 | 114.8 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,756.2 | 5,362.6 | 1.26× faster |
| Array method: ravel | 3 elements | 97.2 | 76.8 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.2 | 76.8 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.5 | 133.5 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 102.3 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.0 | 7,375.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 85.5 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 564.6 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,310.4 | 11,295.9 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,387.5 | 11,316.7 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,667.0 | 1.37× faster |
| zeros | 1,024 elements | 237.4 | 173.4 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,833.0 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,618.7 | 11,383.3 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.4 | 1,077.6 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,791.5 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 6,958.5 | 1.38× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,725.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 7,458.0 | 1.39× faster |
| float64 | scalar 1,024 | 86.7 | 62.1 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,229.5 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 62.1 | 1.40× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 792.0 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 308.3 | 216.6 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 310.4 | 216.7 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,047.3 | 1,421.2 | 1.44× faster |
| Output reuse: sin | 512 × 3, float64 | 3,766.6 | 2,612.5 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 187.5 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 316.7 | 218.8 | 1.45× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 416.0 | 1.45× faster |
| true divide | 1,024 elements | 482.4 | 331.1 | 1.46× faster |
| divide | 1,024 elements | 484.3 | 331.2 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,218.7 | 1.46× faster |
| Output reuse: arctan | 8 × 3, float64 | 325.0 | 220.8 | 1.47× faster |
| nvarray | 1,024 elements | 235.6 | 159.8 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.5 | 1.48× faster |
| atleast 1d | 3 elements | 159.8 | 108.1 | 1.48× faster |
| log | 1,024 elements | 3,186.9 | 2,144.8 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,575.4 | 1,059.1 | 1.49× faster |
| frombuffer.writable | 3 elements | 138.5 | 93.1 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 138.5 | 92.9 | 1.49× faster |
| atleast 1d | 1,024 elements | 158.5 | 106.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,687.5 | 1,125.0 | 1.50× faster |
| logical xor | 1,024 elements | 950.6 | 632.2 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 8,167.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,590.1 | 1,054.2 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 320.8 | 212.5 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 308.4 | 204.2 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,739.6 | 2,470.8 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 316.7 | 208.3 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 304.2 | 200.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 304.2 | 200.0 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.9 | 539.6 | 1.52× faster |
| cos | 1,024 elements | 2,848.6 | 1,871.9 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 8,333.5 | 1.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.2 | 3,112.5 | 1.53× faster |
| flip | 3 elements | 270.6 | 177.1 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 891.7 | 1.53× faster |
| flip | 1,024 elements | 271.0 | 176.9 | 1.53× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| sqrt | 1,024 elements | 591.7 | 384.6 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 320.8 | 208.4 | 1.54× faster |
| sin | 1,024 elements | 2,771.1 | 1,797.3 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 220.9 | 1.55× faster |
| repeat | 1,024 elements | 1,270.4 | 820.8 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 7,645.5 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,792.0 | 1.55× faster |
| log2 | 1,024 elements | 3,303.5 | 2,115.0 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| iterable | 1,024 elements | 92.9 | 59.2 | 1.57× faster |
| iterable | 3 elements | 92.7 | 59.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,083.0 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 316.7 | 200.0 | 1.58× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 650.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 417.0 | 1.60× faster |
| maximum | 1,024 elements | 497.8 | 310.4 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 558.3 | 1.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 645.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 1,958.0 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,212.5 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,191.7 | 733.3 | 1.63× faster |
| nvarray | 3 elements | 119.8 | 73.6 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 270.8 | 1.63× faster |
| minimum | 1,024 elements | 497.6 | 305.1 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 6,333.5 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 337.5 | 206.2 | 1.64× faster |
| var | 1,024 elements | 5,114.0 | 3,122.9 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,292.0 | 1.64× faster |
| log10 | 1,024 elements | 3,574.2 | 2,181.7 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,070.9 | 1,260.4 | 1.64× faster |
| empty | 1,024 elements | 143.3 | 87.2 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 8,125.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,167.0 | 1,917.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,872.4 | 1,132.0 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,841.7 | 1.66× faster |
| isnan | 1,024 elements | 386.5 | 233.3 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,708.0 | 1.66× faster |
| zeros | 3 elements | 122.2 | 73.5 | 1.66× faster |
| var | 3 elements | 4,366.0 | 2,621.2 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| isinf | 1,024 elements | 388.5 | 232.7 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.1 | 202.2 | 1.67× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.1 | 2,708.4 | 1.67× faster |
| expm1 | 1,024 elements | 3,234.8 | 1,932.7 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,292.0 | 1.68× faster |
| sqrt out | 512 elements | 433.3 | 258.4 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,292.0 | 1.68× faster |
| sinh | 1,024 elements | 3,497.1 | 2,085.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 433.3 | 258.3 | 1.68× faster |
| array | 3 elements | 218.0 | 129.7 | 1.68× faster |
| empty | 3 elements | 117.8 | 69.7 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 431.2 | 254.2 | 1.70× faster |
| ndim | 1,024 elements | 120.2 | 70.6 | 1.70× faster |
| Array method: copy | 1,024 elements | 341.3 | 200.2 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,990.0 | 1,748.2 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.2 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,667.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 439.6 | 254.2 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 248.0 | 1.75× faster |
| trunc | 3 elements | 240.0 | 137.3 | 1.75× faster |
| arccos | 1,024 elements | 4,170.6 | 2,384.8 | 1.75× faster |
| trunc | 1,024 elements | 409.6 | 234.0 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,545.8 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 154.1 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.5 | 2,604.5 | 1.76× faster |
| sin out | 512 elements | 1,770.8 | 1,000.0 | 1.77× faster |
| logical not | 1,024 elements | 624.4 | 351.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,625.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,058.4 | 5,650.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.8 | 152.1 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,064.6 | 1.79× faster |
| around.decimals | 1,024 elements | 1,964.6 | 1,098.3 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 895.5 | 500.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 404.1 | 1.79× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 245.9 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,852.1 | 3,237.5 | 1.81× faster |
| round.decimals | 1,024 elements | 1,959.8 | 1,083.5 | 1.81× faster |
| arctan | 1,024 elements | 3,981.9 | 2,194.6 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 316.7 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 439.6 | 241.7 | 1.82× faster |
| concatenate | 1,024 elements | 681.5 | 374.4 | 1.82× faster |
| isfinite | 1,024 elements | 375.0 | 205.8 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 341.7 | 187.5 | 1.82× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.5 | 500.0 | 1.83× faster |
| add | 1,024 elements | 455.1 | 248.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 325.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,187.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,208.0 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 448.8 | 240.8 | 1.86× faster |
| Array method: copy | 3 elements | 171.5 | 92.0 | 1.86× faster |
| remainder | 3 elements | 262.6 | 140.7 | 1.87× faster |
| subtract | 1,024 elements | 454.0 | 243.0 | 1.87× faster |
| fmax | 1,024 elements | 507.1 | 271.2 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| multiply | 1,024 elements | 455.6 | 243.2 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 808.4 | 431.3 | 1.87× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 366.7 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 812.5 | 433.3 | 1.88× faster |
| mod | 3 elements | 268.6 | 142.9 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| fmin | 1,024 elements | 508.7 | 268.5 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 504.5 | 265.2 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 7,084.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 6,916.0 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| tan | 1,024 elements | 3,559.7 | 1,863.2 | 1.91× faster |
| right shift | 1,024 elements | 491.8 | 257.3 | 1.91× faster |
| Array method: flatten | 3 elements | 181.5 | 94.9 | 1.91× faster |
| square | 1,024 elements | 398.8 | 208.3 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 500.0 | 1.92× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,475.0 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 429.2 | 1.92× faster |
| rint | 1,024 elements | 392.7 | 204.2 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 433.3 | 225.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 827.1 | 429.2 | 1.93× faster |
| fmin.different | 1,024 elements | 483.1 | 249.8 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| bitwise xor | 1,024 elements | 447.6 | 231.3 | 1.94× faster |
| operator.left shift | 1,024 elements | 473.6 | 244.6 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 458.9 | 236.6 | 1.94× faster |
| bitwise or | 1,024 elements | 447.0 | 230.3 | 1.94× faster |
| log1p | 1,024 elements | 4,584.4 | 2,359.4 | 1.94× faster |
| bitwise and | 1,024 elements | 448.0 | 230.5 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 375.0 | 1.95× faster |
| size | 3 elements | 144.4 | 74.2 | 1.95× faster |
| left shift | 1,024 elements | 462.2 | 237.4 | 1.95× faster |
| sin out | 8 elements | 268.8 | 137.5 | 1.95× faster |
| size | 1,024 elements | 144.8 | 74.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.0 | 1,042.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 556.2 | 283.4 | 1.96× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,570.8 | 800.0 | 1.96× faster |
| atleast 2d | 3 elements | 305.0 | 155.0 | 1.97× faster |
| atleast 2d | 1,024 elements | 305.4 | 155.2 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 558.3 | 283.4 | 1.97× faster |
| bincount | 3 elements | 236.2 | 119.8 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 158.4 | 1.97× faster |
| fromiter | 3 elements | 355.8 | 180.2 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 724.1 | 365.8 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 1,125.0 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 166.7 | 1.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.7 | 422.6 | 1.99× faster |
| copy | 1,024 elements | 444.2 | 222.5 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 417.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| absolute | 1,024 elements | 400.9 | 199.8 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,750.0 | 2.01× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 152.1 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.1 | 229.6 | 2.02× faster |
| degrees | 3 elements | 224.5 | 111.3 | 2.02× faster |
| add | 3 elements | 257.8 | 127.8 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,187.5 | 1,084.0 | 2.02× faster |
| arcsinh | 3 elements | 253.5 | 125.6 | 2.02× faster |
| integer positive | 1,024 elements, int64 | 396.0 | 195.7 | 2.02× faster |
| operator.xor | 1,024 elements | 466.0 | 230.0 | 2.03× faster |
| fabs | 3 elements | 232.1 | 114.2 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,183.3 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.1 | 227.3 | 2.03× faster |
| empty like | 3 elements | 182.1 | 89.4 | 2.04× faster |
| integer divmod | 1,024 elements, int64 | 2,192.6 | 1,075.7 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| operator.divmod | 1,024 elements | 2,214.2 | 1,083.3 | 2.04× faster |
| integer operator.multiply | 1,024 elements, int64 | 738.5 | 361.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,750.0 | 2.05× faster |
| rad2deg | 3 elements | 224.4 | 109.6 | 2.05× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 854.5 | 417.0 | 2.05× faster |
| divmod | 1,024 elements | 5,127.7 | 2,500.1 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,621.5 | 790.0 | 2.05× faster |
| fmax | 3 elements | 268.1 | 130.6 | 2.05× faster |
| abs | 1,024 elements | 407.4 | 198.2 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,630.8 | 792.7 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,083.0 | 2.06× faster |
| fmin | 3 elements | 268.5 | 130.4 | 2.06× faster |
| negative | 1,024 elements | 401.7 | 194.3 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 400.4 | 193.4 | 2.07× faster |
| integer absolute | 1,024 elements, int64 | 400.0 | 193.1 | 2.07× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.6 | 200.0 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 431.9 | 208.1 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 431.9 | 208.0 | 2.08× faster |
| integer less | 1,024 elements, int64 | 432.0 | 208.0 | 2.08× faster |
| pow | 1,024 elements | 7,673.7 | 3,690.1 | 2.08× faster |
| power | 1,024 elements | 7,673.5 | 3,688.2 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 433.1 | 208.0 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 200.0 | 2.08× faster |
| signbit | 1,024 elements | 356.5 | 171.0 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 400.3 | 191.8 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| sqrt out | 8 elements | 243.7 | 116.7 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 434.8 | 208.0 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 437.5 | 209.0 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.9 | 260.4 | 2.10× faster |
| subtract | 3 elements | 255.4 | 121.8 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| arange | 1,024 elements | 419.6 | 199.7 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 437.5 | 208.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 437.5 | 208.0 | 2.10× faster |
| arctan2 | 1,024 elements | 6,845.1 | 3,253.4 | 2.10× faster |
| reshape | 1,024 elements | 405.2 | 192.5 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 2,797.2 | 1,327.2 | 2.11× faster |
| arcsin | 3 elements | 241.7 | 114.6 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 440.6 | 208.5 | 2.11× faster |
| deg2rad | 3 elements | 228.1 | 107.9 | 2.11× faster |
| frombuffer | 3 elements | 156.9 | 74.2 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.3 | 252.1 | 2.12× faster |
| radians | 3 elements | 228.2 | 107.8 | 2.12× faster |
| multiply | 3 elements | 257.6 | 121.6 | 2.12× faster |
| frombuffer | 1,024 elements | 157.7 | 74.4 | 2.12× faster |
| floor divide | 3 elements | 267.8 | 126.3 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.8 | 162.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| logical xor | 3 elements | 252.6 | 118.6 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,375.0 | 1,583.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.6 | 107.5 | 2.14× faster |
| Array method: astype | 3 elements | 208.7 | 97.5 | 2.14× faster |
| integer add | 1,024 elements, int64 | 449.8 | 210.1 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| floor | 1,024 elements | 398.5 | 185.7 | 2.15× faster |
| bitwise not | 1,024 elements | 401.2 | 186.8 | 2.15× faster |
| square | 3 elements | 233.1 | 108.5 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.1 | 208.0 | 2.15× faster |
| logical or | 3 elements | 255.9 | 118.7 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 466.1 | 216.1 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,583.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.5 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 448.7 | 207.8 | 2.16× faster |
| invert | 1,024 elements | 402.4 | 186.3 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 449.4 | 207.9 | 2.16× faster |
| Arguments: index range | 512 × 3, float64 | 16,808.4 | 7,775.0 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,270.8 | 1,975.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 270.5 | 125.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| log1p | 3 elements | 243.5 | 112.3 | 2.17× faster |
| bitwise invert | 1,024 elements | 405.5 | 187.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 2,209.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.7 | 207.8 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 451.8 | 207.8 | 2.17× faster |
| Array method: max | 1,024 elements | 466.8 | 214.6 | 2.18× faster |
| Output reuse: remainder | 8 × 3, float64 | 516.7 | 237.5 | 2.18× faster |
| Output reuse: positive | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.5 | 5,250.0 | 2.18× faster |
| integer maximum | 1,024 elements, int64 | 505.5 | 231.6 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer minimum | 1,024 elements, int64 | 506.2 | 231.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,562.5 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,895.5 | 5,437.5 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 413.4 | 188.9 | 2.19× faster |
| integer add | 3 elements, int64 | 250.6 | 114.5 | 2.19× faster |
| concatenate | 3 elements | 386.9 | 176.5 | 2.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 758.3 | 345.9 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,875.0 | 5,416.5 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.9 | 208.4 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,837.5 | 837.5 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 409.6 | 186.6 | 2.20× faster |
| log10 | 3 elements | 235.6 | 107.3 | 2.20× faster |
| rint | 3 elements | 229.8 | 104.6 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 275.0 | 2.20× faster |
| arctan | 3 elements | 241.5 | 109.8 | 2.20× faster |
| ceil | 1,024 elements | 403.4 | 183.3 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 416.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| sinh | 3 elements | 240.6 | 109.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,208.5 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 608.3 | 275.0 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 258.4 | 116.6 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,542.0 | 5,208.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,334.0 | 2.22× faster |
| divide | 3 elements | 247.4 | 111.5 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 200.2 | 90.2 | 2.22× faster |
| log2 | 3 elements | 240.4 | 108.3 | 2.22× faster |
| sign | 1,024 elements | 977.0 | 440.1 | 2.22× faster |
| Array method: min | 1,024 elements | 467.1 | 210.4 | 2.22× faster |
| Output reuse: subtract | 512 × 3, float64 | 606.2 | 273.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 750.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| log | 3 elements | 235.2 | 105.8 | 2.22× faster |
| 2D vector addition | pre-existing rows | 273.9 | 123.2 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,167.0 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 389.6 | 175.0 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 354.5 | 2.23× faster |
| 3D vector addition | pre-existing rows | 274.3 | 122.7 | 2.24× faster |
| expm1 | 3 elements | 241.0 | 107.7 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,375.0 | 2.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 914.6 | 408.3 | 2.24× faster |
| random.rand | 1,024 elements | 3,772.7 | 1,684.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.5 | 127.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 4,354.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,333.0 | 2.25× faster |
| copysign | 3 elements | 259.0 | 115.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| empty like | 1,024 elements | 204.8 | 90.8 | 2.26× faster |
| exp | 3 elements | 238.3 | 105.6 | 2.26× faster |
| fmin.different | 3 elements | 244.4 | 108.3 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 412.9 | 182.9 | 2.26× faster |
| true divide | 3 elements | 250.1 | 110.7 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,416.0 | 4,166.0 | 2.26× faster |
| shape | 1,024 elements | 134.6 | 59.4 | 2.27× faster |
| logical and | 1,024 elements | 1,035.6 | 456.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.5 | 4,167.0 | 2.27× faster |
| shape | 3 elements | 135.0 | 59.4 | 2.27× faster |
| integer pow | 3 elements, int64 | 248.9 | 109.5 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,292.0 | 2.27× faster |
| integer power | 3 elements, int64 | 248.7 | 109.3 | 2.28× faster |
| arctan2 | 3 elements | 260.6 | 114.5 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 410.2 | 179.7 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.5 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,043.8 | 5,706.3 | 2.29× faster |
| 3D vector subtraction | pre-existing rows | 271.7 | 118.8 | 2.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.8 | 445.9 | 2.29× faster |
| arcsin | 1,024 elements | 4,512.1 | 1,968.1 | 2.29× faster |
| 2D vector subtraction | pre-existing rows | 270.6 | 117.8 | 2.30× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.1 | 118.8 | 2.30× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.8 | 117.6 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| signbit | 3 elements | 228.3 | 98.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,292.0 | 2.32× faster |
| Array method: all | 1,024 elements | 1,070.0 | 460.3 | 2.32× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,195.9 | 8,675.0 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,004.2 | 5,585.4 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,891.7 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 5,083.0 | 2.34× faster |
| isfinite | 3 elements | 237.5 | 101.5 | 2.34× faster |
| integer subtract | 3 elements, int64 | 253.1 | 108.1 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 4,875.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,917.0 | 5,083.0 | 2.34× faster |
| integer multiply | 3 elements, int64 | 256.2 | 109.2 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,187.5 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,574.0 | 669.1 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,354.5 | 1,000.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 5,041.5 | 2.36× faster |
| Output reuse: rint | 8 × 3, float64 | 245.8 | 104.2 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,875.0 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,895.5 | 5,041.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,208.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,208.0 | 2.36× faster |
| integer true divide | 1,024 elements, int64 | 1,572.7 | 665.3 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,520.8 | 5,718.8 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 334.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,792.0 | 2.37× faster |
| copy | 3 elements | 280.6 | 118.3 | 2.37× faster |
| isnan | 3 elements | 235.4 | 99.2 | 2.37× faster |
| vstack | 1,024 elements | 1,471.2 | 619.8 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| right shift | 3 elements | 248.3 | 104.4 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,582.9 | 9,042.1 | 2.39× faster |
| isinf | 3 elements | 235.6 | 98.7 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,139.5 | 5,504.1 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 375.0 | 2.39× faster |
| left shift | 3 elements | 251.2 | 105.1 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 4,791.5 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 834.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 312.5 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 562.5 | 2.40× faster |
| operator.divmod | 3 elements | 613.2 | 255.5 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,791.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 708.0 | 2.41× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.3 | 241.7 | 2.41× faster |
| Arguments: var correction | 512 × 3, float64 | 13,216.7 | 5,468.8 | 2.42× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,590.1 | 657.4 | 2.42× faster |
| Output reuse: floor | 8 × 3, float64 | 252.1 | 104.2 | 2.42× faster |
| tan | 3 elements | 229.9 | 94.9 | 2.42× faster |
| normalize | 1,024 elements | 1,465.7 | 603.8 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| count nonzero | 3 elements | 168.5 | 69.0 | 2.44× faster |
| sin | 3 elements | 229.7 | 94.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 375.0 | 2.45× faster |
| arccos | 3 elements | 231.9 | 94.8 | 2.45× faster |
| copysign | 1,024 elements | 703.8 | 286.9 | 2.45× faster |
| reshape | 3 elements | 420.0 | 171.2 | 2.45× faster |
| integer divmod | 3 elements, int64 | 592.1 | 241.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,254.2 | 916.7 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,731.3 | 5,579.2 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,708.5 | 2.46× faster |
| transpose | 16 × 64 | 238.7 | 96.9 | 2.46× faster |
| transpose | 1 × 3 | 238.1 | 96.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 248.6 | 100.6 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,308.3 | 529.1 | 2.47× faster |
| unravel index | 3 elements | 457.9 | 184.8 | 2.48× faster |
| Output reuse: signbit | 8 × 3, float64 | 247.9 | 100.0 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,064.6 | 429.2 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,670.8 | 5,504.2 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,895.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 270.8 | 108.9 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,020.5 | 3,625.0 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 334.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 334.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,041.0 | 3,625.0 | 2.49× faster |
| Output reuse: vecdot | 8 × 3, float64 | 597.9 | 239.6 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| hypot | 3 elements | 254.2 | 101.7 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,792.0 | 1,917.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,646.0 | 3,458.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 100.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| integer minimum | 3 elements, int64 | 249.4 | 99.7 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 666.0 | 2.50× faster |
| cos | 3 elements | 230.8 | 92.2 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,487.5 | 3,787.5 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 259.1 | 103.4 | 2.51× faster |
| Arguments: std correction | 512 × 3, float64 | 13,685.4 | 5,460.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,458.0 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| integer mod | 3 elements, int64 | 250.8 | 99.8 | 2.51× faster |
| integer remainder | 3 elements, int64 | 250.8 | 99.7 | 2.52× faster |
| bitwise xor | 3 elements | 248.8 | 98.7 | 2.52× faster |
| unique: return counts | 512 elements | 7,512.5 | 2,979.1 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 575.0 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 958.0 | 2.52× faster |
| squared distance | 1,024 elements | 967.7 | 383.3 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 229.5 | 2.54× faster |
| integer negative | 3 elements, int64 | 226.9 | 89.3 | 2.54× faster |
| nonzero | 3 elements | 337.7 | 132.9 | 2.54× faster |
| column stack | 1,024 elements | 1,844.0 | 725.4 | 2.54× faster |
| logical and | 3 elements | 260.4 | 102.2 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,262.5 | 887.5 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,758.3 | 2,650.0 | 2.55× faster |
| integer maximum | 3 elements, int64 | 253.0 | 99.2 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 792.0 | 2.55× faster |
| integer positive | 3 elements, int64 | 228.1 | 89.3 | 2.55× faster |
| integer abs | 3 elements, int64 | 224.3 | 87.8 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 104.2 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| bitwise and | 3 elements | 249.0 | 97.3 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,083.0 | 2,375.0 | 2.56× faster |
| Output reuse: fabs | 8 × 3, float64 | 266.7 | 104.1 | 2.56× faster |
| maximum | 3 elements | 255.9 | 99.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| bitwise or | 3 elements | 253.8 | 98.8 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| invert | 3 elements | 226.3 | 87.9 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 267.1 | 103.7 | 2.58× faster |
| sign | 3 elements | 231.6 | 89.9 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 93.7 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 354.5 | 2.58× faster |
| logical not | 3 elements | 232.7 | 90.0 | 2.59× faster |
| result type | 3 elements | 133.0 | 51.4 | 2.59× faster |
| positive | 3 elements | 231.6 | 89.4 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 264.4 | 102.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 271.7 | 104.7 | 2.60× faster |
| integer absolute | 3 elements, int64 | 229.1 | 88.1 | 2.60× faster |
| isscalar | 3 elements | 469.8 | 180.0 | 2.61× faster |
| bitwise invert | 3 elements | 227.8 | 87.2 | 2.61× faster |
| bitwise not | 3 elements | 226.1 | 86.5 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.5 | 1,750.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D vector component-wise division | pre-existing rows | 262.9 | 100.3 | 2.62× faster |
| integer mod | 1,024 elements, int64 | 1,802.3 | 687.2 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 656.2 | 250.0 | 2.62× faster |
| isscalar | 1,024 elements | 469.8 | 178.5 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.1 | 2.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 658.3 | 250.0 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.3 | 250.0 | 2.63× faster |
| count nonzero | 1,024 elements | 513.1 | 194.6 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 916.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 292.0 | 2.64× faster |
| integer not equal | 3 elements, int64 | 249.9 | 94.7 | 2.64× faster |
| integer equal | 3 elements, int64 | 249.7 | 94.6 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,750.0 | 2.64× faster |
| integer remainder | 1,024 elements, int64 | 1,802.2 | 681.6 | 2.64× faster |
| operator.left shift | 3 elements | 265.4 | 100.1 | 2.65× faster |
| linalg.norm | 1,024 elements | 822.5 | 310.2 | 2.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.4 | 247.9 | 2.66× faster |
| operator.right shift | 3 elements | 268.8 | 101.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,849.8 | 694.8 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 683.4 | 256.3 | 2.67× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| integer less equal | 3 elements, int64 | 252.7 | 94.7 | 2.67× faster |
| integer greater | 3 elements, int64 | 252.5 | 94.5 | 2.67× faster |
| integer less | 3 elements, int64 | 254.1 | 95.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 334.0 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,308.3 | 1,979.1 | 2.68× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,811.8 | 674.1 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 255.8 | 95.0 | 2.69× faster |
| diag | 32 elements | 889.8 | 330.4 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.1 | 150.0 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 135.4 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 291.5 | 2.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 875.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,521.0 | 3,875.0 | 2.72× faster |
| integer operator.remainder | 3 elements, int64 | 259.4 | 95.5 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,604.5 | 958.5 | 2.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 358.3 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| equal | 3 elements | 257.3 | 94.4 | 2.73× faster |
| searchsorted | 1,024 elements | 8,108.8 | 2,974.6 | 2.73× faster |
| greater equal | 3 elements | 258.2 | 94.7 | 2.73× faster |
| minimum | 3 elements | 260.4 | 95.4 | 2.73× faster |
| integer power | 1,024 elements, int64 | 1,780.2 | 651.9 | 2.73× faster |
| Array method: sum | 1,024 elements | 570.5 | 208.8 | 2.73× faster |
| integer pow | 1,024 elements, int64 | 1,780.1 | 651.0 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,791.5 | 654.6 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 791.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 4,333.0 | 2.74× faster |
| pow | 3 elements | 272.0 | 99.2 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| power | 3 elements | 272.1 | 99.2 | 2.74× faster |
| greater | 3 elements | 258.7 | 94.2 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 167.0 | 2.75× faster |
| operator.floordiv | 3 elements | 264.8 | 96.3 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,520.5 | 4,916.5 | 2.75× faster |
| negative | 3 elements | 228.1 | 82.9 | 2.75× faster |
| less | 3 elements | 261.0 | 94.8 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 937.5 | 2.76× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.6 | 95.9 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,958.0 | 4,333.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,584.0 | 3,833.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 4,895.5 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,187.5 | 3,687.5 | 2.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 354.2 | 2.76× faster |
| sqrt | 3 elements | 226.3 | 81.7 | 2.77× faster |
| absolute | 3 elements | 231.6 | 83.5 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,735.4 | 625.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,104.0 | 4,708.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,209.0 | 792.0 | 2.79× faster |
| less equal | 3 elements | 263.4 | 94.4 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 232.7 | 83.3 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,735.4 | 620.8 | 2.80× faster |
| not equal | 3 elements | 263.9 | 94.4 | 2.80× faster |
| arange | 3 elements | 258.9 | 92.6 | 2.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 312.5 | 2.80× faster |
| ix  | 1,024 elements | 1,290.6 | 460.9 | 2.80× faster |
| operator.xor | 3 elements | 268.0 | 95.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| diagonal | 32 × 32 | 402.1 | 143.3 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,959.0 | 3,187.5 | 2.81× faster |
| round.decimals | 3 elements | 1,426.5 | 507.5 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,021.0 | 3,208.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.5 | 3,625.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| abs | 3 elements | 233.1 | 82.7 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 236.4 | 83.7 | 2.82× faster |
| diagonal | 1 × 3 | 404.8 | 143.3 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,416.0 | 1,208.0 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 233.3 | 82.4 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.7 | 2,864.5 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,229.5 | 4,667.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,042.0 | 2.84× faster |
| column stack | 3 elements | 1,064.4 | 374.6 | 2.84× faster |
| around.decimals | 3 elements | 1,448.5 | 509.6 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 791.0 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 270.2 | 94.9 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 737.5 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 270.5 | 2.85× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.0 | 94.7 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 570.9 | 2.85× faster |
| stack | 1,024 elements | 1,566.7 | 548.9 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 270.1 | 94.6 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 270.3 | 94.6 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 834.0 | 291.5 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.5 | 2.86× faster |
| vstack | 3 elements | 1,144.6 | 400.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 270.8 | 94.6 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 271.9 | 94.9 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.5 | 1,291.5 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 348.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,000.0 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 240.3 | 83.5 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 308.3 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 271.5 | 94.3 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.3 | 82.3 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,167.0 | 750.0 | 2.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 927.1 | 320.8 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,209.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 791.5 | 2.90× faster |
| bool | scalar 1,024 | 163.8 | 56.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| bool | scalar 3 | 163.1 | 56.2 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 3,000.0 | 2.90× faster |
| take | 1,024 elements | 2,846.7 | 979.8 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| squeeze | 1 × 3 | 194.2 | 66.7 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,420.8 | 1,170.9 | 2.92× faster |
| Array method: max | 3 elements | 368.7 | 126.1 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,416.0 | 1,166.0 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,391.7 | 475.0 | 2.93× faster |
| floor divide | 1,024 elements | 5,152.5 | 1,758.4 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,454.1 | 495.8 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 236.5 | 80.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 792.0 | 2.95× faster |
| matmul | 1,024 elements | 655.2 | 222.3 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 245.3 | 83.2 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 246.5 | 83.6 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 791.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,334.0 | 791.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,085.2 | 1,721.5 | 2.95× faster |
| ceil | 3 elements | 227.2 | 76.9 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.5 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 479.5 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,800.0 | 608.4 | 2.96× faster |
| dot | 1,024 elements | 503.7 | 170.1 | 2.96× faster |
| Array method: astype | 1,024 elements | 659.6 | 222.3 | 2.97× faster |
| ix  | 3 elements | 1,294.6 | 435.8 | 2.97× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,054.2 | 354.2 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,270.5 | 4,458.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,229.5 | 4,437.5 | 2.98× faster |
| Output reuse: multiply | 8 × 3, float64 | 397.9 | 133.4 | 2.98× faster |
| Output reuse: subtract | 8 × 3, float64 | 398.0 | 133.4 | 2.98× faster |
| fliplr | 3 elements | 229.4 | 76.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 834.0 | 3.00× faster |
| floor | 3 elements | 228.5 | 76.2 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.5 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| fliplr | 1,024 elements | 230.8 | 76.7 | 3.01× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,395.5 | 1,792.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 166.0 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 246.5 | 81.8 | 3.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,937.5 | 3,291.0 | 3.02× faster |
| diff | 1,024 elements | 1,289.8 | 426.5 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 812.5 | 3.03× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 133.4 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,917.0 | 4,250.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,620.9 | 533.3 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,229.1 | 404.2 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,729.2 | 1,554.2 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,066.7 | 3,954.2 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.0 | 750.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 4,458.0 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,209.0 | 3.06× faster |
| random.rand | 3 elements | 346.7 | 113.3 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| Arguments: take clip | 8 × 3, float64 | 708.3 | 231.3 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,667.0 | 4,459.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| array | 1,024 elements | 20,031.5 | 6,530.1 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,375.0 | 1,750.0 | 3.07× faster |
| Array method: min | 3 elements | 372.9 | 121.4 | 3.07× faster |
| determinant | 32 × 32 | 4,810.1 | 1,562.9 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 4,291.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 937.5 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| linalg.det | 32 × 32 | 4,830.2 | 1,562.7 | 3.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 241.7 | 3.10× faster |
| Output reuse: positive | 512 × 3, float64 | 783.3 | 252.1 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,208.5 | 4,250.0 | 3.11× faster |
| diag | 3 elements | 655.4 | 210.8 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,666.5 | 1,500.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| Output reuse: round | 512 × 3, float64 | 831.2 | 266.6 | 3.12× faster |
| broadcast arrays | 1,024 elements | 763.7 | 244.2 | 3.13× faster |
| array equiv | 3 elements | 930.2 | 297.3 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,631.3 | 520.9 | 3.13× faster |
| Arguments: unique equal nan | 512 elements | 7,402.0 | 2,360.4 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,195.9 | 700.0 | 3.14× faster |
| broadcast arrays | 3 elements | 762.9 | 243.1 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 510.0 | 161.9 | 3.15× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 933.3 | 295.8 | 3.16× faster |
| Output reuse: logical not | 512 × 3, float64 | 802.1 | 254.2 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,252.1 | 712.5 | 3.16× faster |
| flatnonzero | 3 elements | 582.7 | 184.2 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,274.3 | 718.3 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 750.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 310.6 | 97.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 958.0 | 3.17× faster |
| Array method: prod | 3 elements | 433.7 | 136.5 | 3.18× faster |
| inner | 1,024 elements | 602.1 | 189.4 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.5 | 917.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,191.7 | 687.5 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 312.1 | 97.9 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.8 | 304.2 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 625.0 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,310.5 | 1,970.8 | 3.20× faster |
| eye | 32 × 32 | 986.7 | 307.9 | 3.20× faster |
| hstack | 1,024 elements | 1,145.3 | 357.3 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| distance | 1,024 elements | 1,318.4 | 410.8 | 3.21× faster |
| not equal | 1,024 elements | 668.5 | 208.1 | 3.21× faster |
| less | 1,024 elements | 667.6 | 207.8 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| less equal | 1,024 elements | 668.2 | 207.7 | 3.22× faster |
| greater | 1,024 elements | 668.3 | 207.7 | 3.22× faster |
| positive | 1,024 elements | 620.2 | 192.7 | 3.22× faster |
| greater equal | 1,024 elements | 668.5 | 207.7 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,084.0 | 958.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| equal | 1,024 elements | 668.8 | 207.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,145.5 | 2,833.0 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.4 | 304.2 | 3.23× faster |
| 3D vector negation | pre-existing rows | 246.4 | 76.2 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 541.0 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,145.8 | 354.1 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.2 | 225.0 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 250.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,549.0 | 475.6 | 3.26× faster |
| 2D vector negation | pre-existing rows | 246.2 | 75.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,320.8 | 1,016.7 | 3.27× faster |
| squared length | 1,024 elements | 523.0 | 160.1 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,229.2 | 375.0 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 295.8 | 3.28× faster |
| cumprod | 1,024 elements | 4,399.0 | 1,340.2 | 3.28× faster |
| moveaxis | 1 × 3 | 1,553.1 | 473.1 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 959.0 | 292.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 959.0 | 291.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.0 | 4,041.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,062.5 | 625.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,229.5 | 4,000.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 13,845.8 | 4,181.8 | 3.31× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.9 | 804.2 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,062.5 | 917.0 | 3.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,545.8 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 959.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 584.0 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,895.5 | 2,645.5 | 3.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,209.0 | 1,250.0 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,166.7 | 345.9 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,666.0 | 3.38× faster |
| array equiv | 1,024 elements | 1,375.8 | 407.5 | 3.38× faster |
| full | 1,024 elements | 623.3 | 184.4 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,959.0 | 3,833.0 | 3.38× faster |
| rollaxis | 1 × 3 | 387.7 | 114.6 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 917.0 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,979.5 | 3,833.0 | 3.39× faster |
| rollaxis | 16 × 64 | 388.8 | 114.8 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 958.5 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 625.0 | 3.40× faster |
| vecdot | 1,024 elements | 614.8 | 180.8 | 3.40× faster |
| all | 1,024 elements | 1,451.9 | 426.3 | 3.41× faster |
| intp | scalar 1,024 | 190.4 | 55.8 | 3.41× faster |
| array equal | 3 elements | 765.4 | 224.2 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,758.4 | 1,393.8 | 3.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,256.3 | 660.4 | 3.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,525.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,625.0 | 3.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,625.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 958.5 | 3.43× faster |
| int64 | scalar 1,024 | 189.6 | 55.2 | 3.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 500.0 | 145.5 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.8 | 333.3 | 3.44× faster |
| int64 | scalar 3 | 189.8 | 55.2 | 3.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,291.7 | 375.0 | 3.44× faster |
| intp | scalar 3 | 191.0 | 55.4 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| operator.matmul | 1,024 elements | 655.4 | 189.4 | 3.46× faster |
| Array protocol: iter | 3 int64 elements | 412.7 | 119.1 | 3.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 875.0 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 287.5 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,479.2 | 425.0 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,719.8 | 493.8 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,834.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 933.3 | 266.6 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 583.0 | 3.50× faster |
| trace | 32 × 32 | 704.6 | 201.0 | 3.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 2,491.6 | 3.51× faster |
| Array method: any | 3 elements | 710.8 | 202.3 | 3.51× faster |
| logical or | 1,024 elements | 1,055.2 | 299.1 | 3.53× faster |
| meshgrid | two 32-element vectors | 6,340.6 | 1,794.8 | 3.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 937.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 541.0 | 3.54× faster |
| eye | 2 × 2 | 687.1 | 193.8 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 187.5 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,708.0 | 1,042.0 | 3.56× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,647.9 | 1,304.2 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,395.5 | 1,791.0 | 3.57× faster |
| diff | 3 elements | 1,108.5 | 310.2 | 3.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 520.5 | 145.5 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 614.5 | 170.8 | 3.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 520.5 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,541.0 | 979.5 | 3.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 241.7 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,187.5 | 1,708.0 | 3.62× faster |
| divmod | 3 elements | 601.3 | 165.9 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,708.0 | 1,020.5 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.0 | 1,708.0 | 3.63× faster |
| array equal | 1,024 elements | 1,222.3 | 335.4 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,583.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 709.0 | 3.64× faster |
| where | 1,024 elements | 1,046.7 | 287.1 | 3.65× faster |
| full like | 1,024 elements | 740.0 | 202.7 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 833.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 833.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 542.0 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,191.6 | 1,968.8 | 3.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 120.9 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| take | 3 elements | 579.4 | 158.5 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,227.1 | 6,614.6 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,000.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 625.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 834.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 258.3 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,583.0 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,266.6 | 1,970.8 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,541.0 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 208.5 | 3.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 834.0 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 616.7 | 166.7 | 3.70× faster |
| Output reuse: amax | 512 × 3, float64 | 6,660.4 | 1,800.0 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,362.5 | 6,583.4 | 3.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 833.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 875.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.4 | 500.0 | 3.72× faster |
| trace | 1 × 3 | 700.8 | 187.5 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,577.0 | 420.8 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,645.5 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,188.0 | 1,645.5 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.5 | 542.0 | 3.77× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.3 | 108.3 | 3.77× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 108.3 | 3.77× faster |
| Output reuse: greater | 8 × 3, float64 | 408.3 | 108.3 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 108.3 | 3.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 108.3 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 187.5 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,812.5 | 6,566.7 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,541.5 | 1,729.5 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 209.0 | 3.78× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.4 | 108.4 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,843.7 | 6,560.4 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 208.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,710.4 | 450.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.3 | 212.5 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 208.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,875.0 | 1,541.0 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 709.0 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,458.0 | 1,167.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.5 | 2,875.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.5 | 1,708.5 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| identity | 32 × 32 | 1,214.6 | 315.8 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,475.0 | 1,420.8 | 3.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,422.9 | 6,589.6 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,500.0 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 212.5 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,473.0 | 1,416.7 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 645.5 | 167.0 | 3.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,560.4 | 6,602.1 | 3.87× faster |
| ones | 1,024 elements | 694.5 | 179.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.3 | 134.7 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,500.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,834.0 | 1,500.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,729.5 | 2,500.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 1,375.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| Arguments: fromiter count | 512 Python integers | 5,993.7 | 1,537.5 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.7 | 129.2 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 525.3 | 134.7 | 3.90× faster |
| isneginf | 1,024 elements | 1,137.9 | 291.7 | 3.90× faster |
| stack | 3 elements | 1,227.0 | 314.5 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.8 | 134.8 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,770.8 | 6,593.8 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 895.5 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| Output reuse: prod | 512 × 3, float64 | 3,870.8 | 987.5 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,459.0 | 3.94× faster |
| expand dims | 3 elements | 915.2 | 232.1 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| ravel multi index | 3 elements | 588.1 | 149.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 458.0 | 3.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,945.8 | 6,554.1 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| expand dims | 1,024 elements | 920.0 | 232.1 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.8 | 408.4 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,375.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,625.0 | 3.97× faster |
| round | 1,024 elements | 778.3 | 195.7 | 3.98× faster |
| around | 1,024 elements | 798.5 | 200.0 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 562.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 633.4 | 158.3 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.3 | 135.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,520.5 | 1,625.0 | 4.01× faster |
| broadcast shapes | 1,024 elements | 762.5 | 189.8 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.2 | 135.8 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.5 | 1,354.5 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,541.5 | 1,375.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.9 | 135.1 | 4.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 875.0 | 4.05× faster |
| Output reuse: not equal | 512 × 3, float64 | 979.2 | 241.7 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 750.0 | 4.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.4 | 112.3 | 4.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,208.5 | 791.0 | 4.06× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.3 | 128.7 | 4.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 875.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.3 | 128.0 | 4.08× faster |
| in-place mod | 1,024 elements | 2,042.0 | 500.0 | 4.08× faster |
| broadcast shapes | 3 elements | 774.0 | 189.4 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 458.0 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,708.0 | 417.0 | 4.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 834.0 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,095.8 | 266.7 | 4.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 462.5 | 112.5 | 4.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.3 | 408.4 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.8 | 128.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 2,042.0 | 4.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,679.2 | 406.3 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.5 | 127.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,229.5 | 1,500.0 | 4.15× faster |
| fromiter | 1,024 elements | 11,806.0 | 2,835.4 | 4.16× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 520.5 | 125.0 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,164.6 | 758.3 | 4.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,375.0 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,187.5 | 1,479.5 | 4.18× faster |
| argmax | 1,024 elements | 1,297.3 | 309.8 | 4.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,270.5 | 542.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,479.5 | 4.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,677.9 | 4,685.1 | 4.20× faster |
| integer true divide | 3 elements, int64 | 525.2 | 125.0 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 833.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,129.2 | 506.3 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.0 | 122.1 | 4.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.6 | 110.4 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,646.0 | 625.0 | 4.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| Output reuse: greater | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.9 | 229.2 | 4.24× faster |
| Array method: sum | 3 elements | 374.1 | 88.3 | 4.24× faster |
| cumsum | 1,024 elements | 4,430.0 | 1,045.6 | 4.24× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 229.1 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.0 | 1,375.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,079.1 | 489.6 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 762.5 | 179.2 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.6 | 127.7 | 4.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,645.5 | 2,500.0 | 4.26× faster |
| array split | 1,024 elements | 3,426.0 | 804.0 | 4.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.3 | 127.9 | 4.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,393.8 | 795.8 | 4.26× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 462.5 | 108.4 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| interp.unordered | 3 elements | 499.0 | 116.9 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,212.5 | 752.1 | 4.27× faster |
| Output reuse: less | 512 × 3, float64 | 979.2 | 229.2 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 604.5 | 4.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 833.0 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.0 | 127.4 | 4.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,708.5 | 2,500.0 | 4.28× faster |
| ptp | 1,024 elements | 1,483.5 | 345.6 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.2 | 327.0 | 4.29× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.6 | 108.4 | 4.30× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 108.4 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.6 | 183.4 | 4.32× faster |
| Array protocol: iter | 1,024 int64 elements | 19,913.3 | 4,609.3 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.7 | 123.7 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,353.8 | 313.1 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 125.0 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.9 | 137.5 | 4.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 475.0 | 4.34× faster |
| identity | 2 × 2 | 900.8 | 207.3 | 4.35× faster |
| bincount | 1,024 elements | 1,550.2 | 355.8 | 4.36× faster |
| interp | 3 elements | 497.1 | 114.0 | 4.36× faster |
| integer divide | 3 elements, int64 | 546.4 | 125.2 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 334.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.2 | 183.4 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,333.0 | 1,437.5 | 4.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| split | 1,024 elements | 3,767.7 | 854.2 | 4.41× faster |
| meshgrid | two 3-element vectors | 5,717.9 | 1,296.3 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.3 | 262.5 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 535.3 | 121.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 459.0 | 4.45× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,168.8 | 262.5 | 4.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 834.0 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 604.5 | 4.48× faster |
| array split | 3 elements | 2,967.7 | 662.1 | 4.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,334.0 | 520.5 | 4.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,208.0 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,437.0 | 1,208.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 834.0 | 4.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,979.0 | 875.0 | 4.55× faster |
| broadcast to | 1,024 elements | 1,395.8 | 306.7 | 4.55× faster |
| broadcast to | 3 elements | 1,397.3 | 306.7 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.5 | 99.3 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,229.2 | 925.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 583.0 | 4.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,479.5 | 542.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.5 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.5 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 562.5 | 4.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| prod | 1,024 elements | 2,116.0 | 460.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,700.0 | 1,452.1 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,271.0 | 708.0 | 4.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.9 | 98.2 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 625.0 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 583.5 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 453.8 | 97.7 | 4.64× faster |
| indices | 32 × 32 | 2,063.1 | 442.5 | 4.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,225.0 | 477.0 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 625.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| ones like | 1,024 elements | 857.1 | 183.1 | 4.68× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,033.3 | 1,075.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| split | 3 elements | 3,337.3 | 711.7 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 750.0 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,152.1 | 458.4 | 4.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| full | 3 elements | 470.4 | 99.8 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 958.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.8 | 1,027.1 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,137.5 | 450.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.5 | 4.75× faster |
| matmul | 3 elements | 509.7 | 107.1 | 4.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 875.0 | 4.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 875.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| in-place left shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.1 | 91.7 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 500.0 | 4.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,395.5 | 708.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 417.0 | 4.80× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,589.6 | 539.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,604.5 | 958.0 | 4.81× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.9 | 99.2 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.5 | 333.0 | 4.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,542.0 | 2,187.5 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 458.0 | 4.82× faster |
| 2D vector addition | existing row, tuple as right operand | 450.7 | 93.4 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,568.7 | 325.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.1 | 98.7 | 4.83× faster |
| full like | 3 elements | 576.5 | 119.2 | 4.84× faster |
| zeros like: dtype=int | 512 elements | 808.3 | 166.7 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.7 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,416.0 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 833.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 291.5 | 4.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,150.0 | 6,812.5 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.5 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| where | 3 elements | 511.9 | 105.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,632.3 | 537.7 | 4.90× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,792.0 | 2,000.0 | 4.90× faster |
| nonzero | 1,024 elements | 2,384.2 | 486.7 | 4.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.5 | 89.4 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.0 | 916.0 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,379.2 | 279.1 | 4.94× faster |
| std | 1,024 elements | 5,274.2 | 1,066.7 | 4.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 917.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 479.5 | 4.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.0 | 875.0 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.2 | 93.4 | 4.96× faster |
| vecdot | 3 elements | 466.5 | 94.0 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 579.2 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 477.3 | 96.0 | 4.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 875.0 | 4.98× faster |
| sum | 1,024 elements | 1,044.7 | 209.9 | 4.98× faster |
| zeros like | 1,024 elements | 802.4 | 161.2 | 4.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.8 | 91.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| remainder | 1,024 elements | 5,188.8 | 1,038.4 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 542.0 | 5.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,895.8 | 579.2 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| repeat | 3 elements | 550.6 | 110.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.5 | 917.0 | 5.02× faster |
| 3D vector addition | existing row, tuple as right operand | 474.5 | 94.4 | 5.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.9 | 90.2 | 5.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 562.5 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 479.5 | 5.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,375.0 | 667.0 | 5.06× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,917.0 | 1,958.0 | 5.06× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 781.2 | 154.2 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 583.0 | 5.08× faster |
| rad2deg | 1,024 elements | 1,270.7 | 250.1 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| degrees | 1,024 elements | 1,270.9 | 249.9 | 5.09× faster |
| mod | 1,024 elements | 5,190.5 | 1,020.3 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,295.8 | 450.0 | 5.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.8 | 562.5 | 5.10× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.2 | 91.0 | 5.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,014.6 | 5,847.9 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.4 | 92.4 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 292.0 | 5.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 583.5 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.5 | 541.5 | 5.16× faster |
| clip | 1,024 elements | 1,845.7 | 357.4 | 5.16× faster |
| Arguments: take clip | 512 × 3, float64 | 4,366.6 | 841.7 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 491.3 | 94.7 | 5.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.5 | 91.8 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 312.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| amax | 1,024 elements | 915.3 | 175.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 375.0 | 5.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 542.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,812.0 | 917.0 | 5.25× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,837.5 | 350.0 | 5.25× faster |
| Array method: all | 3 elements | 641.6 | 122.2 | 5.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,685.4 | 320.8 | 5.25× faster |
| amin | 1,024 elements | 918.1 | 174.6 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 300.8 | 57.1 | 5.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,958.0 | 750.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,712.6 | 5,791.7 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,645.5 | 875.0 | 5.31× faster |
| Output reuse: stack | 512 × 3, float64 | 6,145.9 | 1,156.2 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.5 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.8 | 283.3 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 542.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 541.0 | 5.39× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 116.7 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.5 | 327.1 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 584.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 292.0 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 745.9 | 137.5 | 5.42× faster |
| Array method: any | 1,024 elements | 1,096.5 | 202.1 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 291.5 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 583.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 291.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 291.0 | 5.44× faster |
| zeros like: dtype=bool | 8 elements | 704.2 | 129.2 | 5.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.0 | 625.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 437.5 | 5.48× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,750.0 | 5.48× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,792.0 | 5.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 792.0 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,433.5 | 1,530.6 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 437.5 | 5.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,408.3 | 435.4 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 834.0 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,502.1 | 270.8 | 5.55× faster |
| interp.unordered | 1,024 elements | 52,096.7 | 9,368.7 | 5.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 584.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,495.8 | 268.7 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,545.4 | 636.3 | 5.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 709.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.5 | 541.5 | 5.62× faster |
| radians | 1,024 elements | 1,270.6 | 225.3 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,354.5 | 416.5 | 5.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,062.5 | 541.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.5 | 542.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,414.6 | 775.0 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,779.2 | 487.5 | 5.70× faster |
| linspace: dtype=float64 | 512 samples | 3,006.2 | 527.1 | 5.70× faster |
| deg2rad | 1,024 elements | 1,271.0 | 222.6 | 5.71× faster |
| tile | 1,024 elements | 1,841.0 | 321.5 | 5.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 542.0 | 5.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,083.5 | 708.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.0 | 5.77× faster |
| argmin | 3 elements | 610.0 | 105.6 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,658.4 | 1,150.0 | 5.79× faster |
| fabs | 1,024 elements | 1,264.6 | 217.3 | 5.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| argmax | 3 elements | 609.4 | 104.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,677.1 | 627.5 | 5.86× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,854.2 | 1,337.5 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 416.5 | 5.90× faster |
| Output reuse: sum | 8 × 3, float64 | 1,181.2 | 200.0 | 5.91× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,479.5 | 250.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,959.0 | 667.0 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 417.0 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,360.5 | 395.8 | 5.96× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 295.8 | 5.97× faster |
| around | 3 elements | 600.0 | 100.4 | 5.98× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 1,187.5 | 5.98× faster |
| unique: return index | 512 elements | 13,695.9 | 2,283.4 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| searchsorted | 3 elements | 570.0 | 94.8 | 6.01× faster |
| Array method: mean | 3 elements | 1,166.5 | 194.0 | 6.01× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 500.0 | 6.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 417.0 | 6.04× faster |
| inner | 3 elements | 459.2 | 75.8 | 6.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| operator.matmul | 3 elements | 506.9 | 83.1 | 6.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,227.1 | 364.6 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.9 | 416.7 | 6.17× faster |
| hstack | 3 elements | 823.9 | 133.3 | 6.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,227.1 | 358.4 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 958.4 | 154.2 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.7 | 175.0 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,262.5 | 200.0 | 6.31× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,375.0 | 533.3 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| argsort | 3 elements, non-monotonic | 737.9 | 116.0 | 6.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 417.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.5 | 458.0 | 6.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,083.0 | 792.0 | 6.42× faster |
| Output reuse: take | 8 × 3, float64 | 1,004.2 | 156.2 | 6.43× faster |
| mean | 1,024 elements | 1,540.6 | 238.5 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.5 | 416.0 | 6.51× faster |
| linspace: dtype=int64 | 512 samples | 3,727.0 | 570.9 | 6.53× faster |
| dot | 3 elements | 358.6 | 54.9 | 6.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| unique: return index | 8 elements | 2,629.1 | 400.0 | 6.57× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.4 | 187.5 | 6.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 209.0 | 6.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 416.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,487.5 | 829.2 | 6.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 175.0 | 6.62× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,312.5 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 364.1 | 54.9 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,042.0 | 458.0 | 6.64× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,662.5 | 250.0 | 6.65× faster |
| isclose | 1,024 elements | 9,567.9 | 1,437.7 | 6.66× faster |
| 2D vector dot product | pre-existing rows | 362.9 | 54.2 | 6.70× faster |
| diagflat | 32 elements | 2,517.9 | 375.0 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,959.0 | 291.0 | 6.73× faster |
| ones | 3 elements | 538.2 | 79.9 | 6.74× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 137.5 | 6.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 417.0 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 135.4 | 6.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| Arguments: unique options | 512 elements | 20,283.4 | 2,954.2 | 6.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,458.0 | 792.0 | 6.89× faster |
| Output reuse: all | 512 × 3, float64 | 4,520.8 | 654.2 | 6.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 458.0 | 6.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 500.0 | 6.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 500.0 | 6.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 458.0 | 6.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,614.6 | 1,812.5 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| Output reuse: amin | 8 × 3, float64 | 1,220.9 | 175.0 | 6.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 166.6 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,541.0 | 792.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.5 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,225.0 | 1,745.9 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.5 | 291.5 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.8 | 166.7 | 7.02× faster |
| ones like | 3 elements | 691.9 | 98.5 | 7.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,325.0 | 1,750.0 | 7.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 625.0 | 7.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 417.0 | 7.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,168.7 | 304.1 | 7.13× faster |
| 3D vector squared length | pre-existing rows | 383.3 | 53.7 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,370.8 | 470.8 | 7.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,791.0 | 250.0 | 7.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 380.8 | 53.0 | 7.18× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 245.8 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,687.0 | 1,625.0 | 7.19× faster |
| argmin | 1,024 elements | 1,296.9 | 179.8 | 7.21× faster |
| squared length | 3 elements | 386.7 | 53.6 | 7.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.4 | 129.2 | 7.22× faster |
| round | 3 elements | 603.8 | 83.5 | 7.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,333.0 | 458.0 | 7.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,493.8 | 341.7 | 7.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 208.0 | 7.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,483.3 | 337.5 | 7.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 458.5 | 7.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,562.5 | 209.0 | 7.48× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,608.4 | 6,760.4 | 7.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 500.0 | 7.50× faster |
| cumsum | 3 elements | 822.7 | 109.0 | 7.55× faster |
| outer | 3 elements | 1,063.7 | 140.6 | 7.57× faster |
| allclose | 1,024 elements | 10,815.2 | 1,428.8 | 7.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,856.3 | 377.0 | 7.58× faster |
| linspace: dtype=int64 | 8 samples | 2,973.0 | 391.6 | 7.59× faster |
| linspace: dtype=float64 | 8 samples | 2,579.2 | 339.6 | 7.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,495.8 | 195.9 | 7.64× faster |
| isposinf | 1,024 elements | 1,454.4 | 190.2 | 7.65× faster |
| ptp | 3 elements | 1,297.1 | 169.4 | 7.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,816.7 | 2,706.3 | 7.69× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 125.0 | 7.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 458.0 | 7.73× faster |
| nansum | 1,024 elements, finite/NaN | 4,079.2 | 522.9 | 7.80× faster |
| Arguments: interp period | 8 elements | 5,500.0 | 702.1 | 7.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 459.0 | 7.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,575.0 | 200.0 | 7.88× faster |
| Array protocol: contains | 1,024 int64 elements | 1,152.3 | 146.3 | 7.88× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.9 | 100.0 | 7.96× faster |
| random.uniform | 3 elements | 1,055.6 | 132.5 | 7.97× faster |
| linspace: endpoint=False | 512 samples | 2,633.4 | 329.1 | 8.00× faster |
| isneginf | 3 elements | 787.9 | 98.1 | 8.03× faster |
| Arguments: index memoryview | 8 × 3, float64 | 954.2 | 118.8 | 8.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,354.5 | 416.5 | 8.05× faster |
| 3D vector squared distance | pre-existing rows | 624.0 | 77.2 | 8.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,095.8 | 135.4 | 8.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| outer | 1,024 elements | 8,518.1 | 1,049.2 | 8.12× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,583.0 | 687.5 | 8.12× faster |
| zeros like | 3 elements | 626.2 | 77.1 | 8.12× faster |
| prod | 3 elements | 828.8 | 101.7 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,062.0 | 250.0 | 8.25× faster |
| squared distance | 3 elements | 624.8 | 75.6 | 8.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,792.0 | 458.0 | 8.28× faster |
| linspace: retstep=True | 512 samples | 2,820.8 | 339.6 | 8.31× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,385.4 | 647.9 | 8.31× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,604.0 | 1,395.5 | 8.32× faster |
| cumprod | 3 elements | 790.6 | 95.0 | 8.32× faster |
| cross | 1,024 × 3 | 14,895.2 | 1,787.6 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 625.8 | 74.9 | 8.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,202.0 | 500.0 | 8.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,231.2 | 145.9 | 8.44× faster |
| diagflat | 3 elements | 2,248.3 | 266.3 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 375.0 | 8.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 270.5 | 8.47× faster |
| indices | 2 × 2 | 1,501.2 | 176.2 | 8.52× faster |
| linspace: dtype=bool | 8 samples | 2,733.4 | 320.8 | 8.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.2 | 129.2 | 8.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,639.6 | 191.7 | 8.55× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.6 | 191.7 | 8.56× faster |
| linspace: retstep=True | 8 samples | 2,391.7 | 279.1 | 8.57× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| any | 3 elements | 1,073.5 | 124.4 | 8.63× faster |
| linspace: endpoint=False | 8 samples | 2,218.7 | 254.1 | 8.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,312.5 | 375.0 | 8.83× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 441.7 | 8.86× faster |
| interp.periodic | 3 elements | 5,135.8 | 565.4 | 9.08× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,177.1 | 129.1 | 9.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 3D vector distance | pre-existing rows | 960.7 | 104.0 | 9.24× faster |
| distance | 3 elements | 946.9 | 102.2 | 9.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 458.0 | 9.28× faster |
| linspace | 1,024 elements | 2,950.2 | 312.4 | 9.44× faster |
| amax | 3 elements | 807.5 | 85.2 | 9.48× faster |
| sum | 3 elements | 850.1 | 89.3 | 9.52× faster |
| 2D vector distance | pre-existing rows | 967.5 | 101.1 | 9.57× faster |
| clip | 3 elements | 1,134.6 | 117.7 | 9.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,377.1 | 350.0 | 9.65× faster |
| amin | 3 elements | 827.8 | 85.5 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,179.1 | 225.0 | 9.68× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,188.0 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,208.0 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,453.7 | 342.5 | 10.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 417.0 | 10.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,167.0 | 604.5 | 10.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 167.0 | 10.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,033.4 | 100.0 | 10.33× faster |
| isposinf | 3 elements | 994.8 | 96.0 | 10.36× faster |
| Output reuse: mean | 8 × 3, float64 | 2,031.2 | 195.8 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,625.0 | 625.0 | 10.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,208.5 | 584.0 | 10.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,639.5 | 154.2 | 10.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,229.2 | 679.1 | 10.65× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,818.8 | 170.8 | 10.65× faster |
| linalg.norm | 3 elements | 671.8 | 62.0 | 10.84× faster |
| 3D vector length (norm) | pre-existing rows | 683.4 | 62.0 | 11.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 583.5 | 11.07× faster |
| mean | 3 elements | 1,340.2 | 120.6 | 11.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,542.0 | 583.5 | 11.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,542.0 | 583.0 | 11.22× faster |
| 2D vector length (norm) | pre-existing rows | 687.5 | 61.0 | 11.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| random.randint | 3 elements | 2,141.9 | 185.4 | 11.55× faster |
| nansum | 3 elements, finite/NaN | 2,110.0 | 181.7 | 11.61× faster |
| any | 1,024 elements | 1,445.2 | 124.4 | 11.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 208.0 | 11.62× faster |
| all | 3 elements | 1,029.0 | 86.1 | 11.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,739.6 | 1,233.3 | 11.95× faster |
| interp | 1,024 elements | 4,849.0 | 404.8 | 11.98× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 120.9 | 12.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 459.0 | 12.71× faster |
| unique: return counts | 8 elements | 4,418.8 | 345.8 | 12.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 187.5 | 12.89× faster |
| Output reuse: var | 8 × 3, float64 | 5,012.5 | 387.5 | 12.94× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,548.0 | 195.8 | 13.01× faster |
| determinant | 3 × 3 | 1,415.6 | 108.5 | 13.05× faster |
| roll | 3 elements | 3,231.7 | 246.5 | 13.11× faster |
| linalg.det | 3 × 3 | 1,450.6 | 110.4 | 13.14× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,895.9 | 2,320.9 | 13.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 459.0 | 13.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| argwhere | 3 elements | 1,252.1 | 92.3 | 13.57× faster |
| Output reuse: std | 8 × 3, float64 | 5,333.3 | 391.7 | 13.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,637.5 | 558.3 | 13.68× faster |
| Arguments: unique equal nan | 8 elements | 4,254.1 | 306.2 | 13.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,541.7 | 2,256.3 | 13.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.5 | 417.0 | 13.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.5 | 417.0 | 14.04× faster |
| linspace | 3 elements | 2,260.8 | 160.9 | 14.05× faster |
| tile | 3 elements | 1,631.0 | 116.0 | 14.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,881.3 | 133.4 | 14.10× faster |
| normalize | 3 elements | 1,074.0 | 76.1 | 14.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 208.0 | 14.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,417.0 | 375.0 | 14.45× faster |
| 3D vector normalization | pre-existing rows | 1,112.7 | 76.4 | 14.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,918.7 | 2,322.9 | 14.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,506.3 | 1,873.0 | 14.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,146.0 | 417.0 | 14.74× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,591.7 | 1,870.9 | 14.75× faster |
| 2D vector normalization | pre-existing rows | 1,112.3 | 74.8 | 14.87× faster |
| Arguments: unique options | 8 elements | 7,379.2 | 495.8 | 14.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,959.0 | 333.0 | 14.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,754.2 | 450.0 | 15.01× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,021.0 | 333.0 | 15.08× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,120.8 | 337.5 | 15.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,491.7 | 1,850.0 | 15.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,533.3 | 1,850.0 | 15.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,783.3 | 812.5 | 15.73× faster |
| nanmin | 3 elements, finite/NaN | 1,528.5 | 96.5 | 15.84× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,345.8 | 145.9 | 16.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 333.0 | 16.14× faster |
| nanmax | 3 elements, finite/NaN | 1,520.0 | 93.1 | 16.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,293.8 | 1,608.3 | 16.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,295.0 | 1,662.1 | 16.42× faster |
| Arguments: var correction | 8 × 3, float64 | 5,095.9 | 308.3 | 16.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,664.5 | 1,604.2 | 16.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,450.0 | 325.0 | 16.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.0 | 333.0 | 16.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,979.1 | 295.8 | 16.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.0 | 16.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 208.0 | 17.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,183.3 | 1,579.2 | 17.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 333.5 | 17.24× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,339.5 | 1,579.2 | 17.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.5 | 333.0 | 17.39× faster |
| random.seed | seed value | 1,511.3 | 86.2 | 17.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,325.0 | 293.8 | 18.12× faster |
| Arguments: std correction | 8 × 3, float64 | 5,385.4 | 295.8 | 18.21× faster |
| Array protocol: contains | 3 int64 elements | 947.2 | 50.7 | 18.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,708.4 | 704.1 | 19.47× faster |
| unique | 3 elements | 3,750.0 | 184.6 | 20.31× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,927.0 | 2,300.0 | 22.58× faster |
| unique | 1,024 elements | 13,326.7 | 512.0 | 26.03× faster |
| std | 3 elements | 4,646.9 | 172.9 | 26.88× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,525.1 | 575.0 | 27.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,163.5 | 1,304.2 | 28.50× faster |
| unique: axis=0, return index | 8 × 2 | 12,964.6 | 437.5 | 29.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,914.6 | 600.0 | 29.86× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,281.2 | 5,400.0 | 31.90× faster |
| unique: axis=0, return counts | 512 × 2 | 126,214.6 | 3,935.5 | 32.07× faster |
| unique: axis=0, return counts | 8 × 2 | 14,652.1 | 445.8 | 32.87× faster |
| isclose | 3 elements | 7,371.0 | 212.1 | 34.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,931.2 | 4,006.2 | 35.18× faster |
| unique: axis=0, return index | 512 × 2 | 133,689.6 | 3,404.2 | 39.27× faster |
| allclose | 3 elements | 8,484.0 | 124.8 | 67.98× faster |
| cross | 3 elements | 9,527.9 | 80.6 | 118.21× faster |
| 3D vector cross product | pre-existing rows | 9,631.0 | 81.0 | 118.90× faster |
| Array protocol: repr | 3 int64 elements | 9,997.3 | 80.0 | 124.97× faster |
| coplanar | 4 points | 11,511.5 | 48.1 | 239.32× faster |
| coplanar | 1,024 points | 692,950.6 | 1,082.9 | 639.90× faster |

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

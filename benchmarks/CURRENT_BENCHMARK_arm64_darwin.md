# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:10 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **4.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,749.6 | 2,801.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.6 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.7 | 59.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.6 | 3,987.5 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.1 | 1.00× faster |
| asarray | 3 elements | 59.0 | 58.8 | 1.00× faster |
| asarray | 1,024 elements | 58.8 | 58.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,922.9 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 210.8 | 208.4 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,837.5 | 1.02× faster |
| Array method: reshape | 1,024 elements | 144.6 | 137.7 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 201.2 | 191.2 | 1.05× faster |
| Array method: tolist | 3 elements | 110.3 | 102.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 1,024 elements | 12,325.0 | 11,191.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,451.0 | 46,662.7 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,990.0 | 58,212.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,531.0 | 51,182.7 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,891.9 | 38,589.6 | 1.16× faster |
| Array method: transpose | 3 elements | 148.5 | 127.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 149.6 | 127.3 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,276.3 | 1,075.3 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,289.6 | 5,137.5 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.3 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.5 | 135.0 | 1.24× faster |
| Array method: reshape | 3 elements | 144.1 | 115.3 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,760.4 | 5,366.7 | 1.26× faster |
| Array method: ravel | 3 elements | 97.8 | 76.8 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.8 | 76.8 | 1.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 7,500.0 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 104.6 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,677.1 | 8,308.3 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 708.0 | 1.30× faster |
| arcsinh | 1,024 elements | 7,262.3 | 5,579.4 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,187.5 | 17,000.0 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 236.3 | 176.9 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 779.1 | 579.1 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,408.3 | 11,287.5 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.1 | 1,078.5 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,512.5 | 11,297.9 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,770.8 | 11,368.7 | 1.39× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 5,250.0 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| float64 | scalar 3 | 87.5 | 61.7 | 1.42× faster |
| float64 | scalar 1,024 | 87.5 | 61.7 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,039.0 | 1,423.3 | 1.43× faster |
| divide | 1,024 elements | 483.9 | 334.5 | 1.45× faster |
| true divide | 1,024 elements | 485.0 | 334.6 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 562.5 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,216.7 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 312.5 | 1.47× faster |
| nvarray | 1,024 elements | 235.7 | 160.2 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,375.0 | 1.48× faster |
| log | 1,024 elements | 3,245.6 | 2,186.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,607.3 | 1,081.3 | 1.49× faster |
| frombuffer.writable | 3 elements | 139.0 | 93.3 | 1.49× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 212.5 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 139.2 | 92.9 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,614.3 | 1,076.3 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| atleast 1d | 3 elements | 158.8 | 105.6 | 1.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 5,084.0 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,000.0 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,345.8 | 891.7 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,743.7 | 2,479.2 | 1.51× faster |
| atleast 1d | 1,024 elements | 159.2 | 105.4 | 1.51× faster |
| logical xor | 1,024 elements | 977.7 | 644.7 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| flip | 3 elements | 268.5 | 176.2 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 3,116.7 | 1.52× faster |
| flip | 1,024 elements | 268.8 | 176.2 | 1.53× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,146.0 | 750.0 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.5 | 204.1 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 212.5 | 1.55× faster |
| repeat | 1,024 elements | 1,277.7 | 821.5 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| log2 | 1,024 elements | 3,314.8 | 2,121.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.5 | 1.56× faster |
| sqrt | 1,024 elements | 616.3 | 393.3 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,958.0 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 347.9 | 220.9 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,084.0 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.1 | 208.3 | 1.58× faster |
| empty | 1,024 elements | 143.2 | 90.5 | 1.58× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.8 | 2,356.2 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 275.0 | 1.61× faster |
| iterable | 1,024 elements | 95.4 | 59.4 | 1.61× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 645.9 | 1.61× faster |
| maximum | 1,024 elements | 497.7 | 309.4 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 895.8 | 556.3 | 1.61× faster |
| var | 1,024 elements | 5,099.4 | 3,166.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,292.0 | 1.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 6,395.5 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,185.4 | 733.3 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,216.7 | 1.62× faster |
| iterable | 3 elements | 95.4 | 59.0 | 1.62× faster |
| array | 3 elements | 222.1 | 136.6 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| isnan | 1,024 elements | 382.3 | 234.6 | 1.63× faster |
| zeros | 3 elements | 122.7 | 75.1 | 1.63× faster |
| log10 | 1,024 elements | 3,572.5 | 2,185.0 | 1.64× faster |
| minimum | 1,024 elements | 498.3 | 304.5 | 1.64× faster |
| isinf | 1,024 elements | 384.4 | 234.6 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,097.9 | 1,275.0 | 1.65× faster |
| empty | 3 elements | 117.1 | 71.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 208.3 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,885.5 | 1,139.7 | 1.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 4,687.5 | 1.66× faster |
| nvarray | 3 elements | 122.7 | 73.6 | 1.67× faster |
| Array method: flatten | 1,024 elements | 341.9 | 204.5 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 254.2 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,233.3 | 1.69× faster |
| Array method: copy | 1,024 elements | 334.9 | 198.2 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,292.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 258.3 | 1.71× faster |
| ndim | 1,024 elements | 120.2 | 70.2 | 1.71× faster |
| var | 3 elements | 4,388.7 | 2,560.6 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.0 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 258.3 | 1.73× faster |
| trunc | 1,024 elements | 406.3 | 235.2 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,040.7 | 1,752.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 247.9 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.9 | 154.2 | 1.76× faster |
| sqrt out | 512 elements | 454.2 | 258.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,583.0 | 1.76× faster |
| trunc | 3 elements | 237.5 | 135.0 | 1.76× faster |
| around.decimals | 1,024 elements | 1,917.1 | 1,089.2 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| logical not | 1,024 elements | 636.5 | 360.3 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,604.5 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,029.1 | 5,635.4 | 1.78× faster |
| round.decimals | 1,024 elements | 1,921.7 | 1,077.9 | 1.78× faster |
| where(condition): 1d | 8 elements | 260.5 | 145.8 | 1.79× faster |
| cos | 1,024 elements | 2,848.1 | 1,591.8 | 1.79× faster |
| add | 1,024 elements | 457.5 | 255.4 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 268.7 | 150.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,583.5 | 2,000.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 404.2 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,166.5 | 5,666.0 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Array method: flatten | 3 elements | 173.3 | 96.1 | 1.80× faster |
| multiply | 1,024 elements | 456.6 | 252.4 | 1.81× faster |
| isfinite | 1,024 elements | 371.2 | 204.6 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 449.4 | 247.5 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 204.2 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 5,166.0 | 1.82× faster |
| subtract | 1,024 elements | 456.3 | 250.8 | 1.82× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 239.5 | 1.83× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,208.0 | 1.83× faster |
| Array method: copy | 3 elements | 170.0 | 93.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 370.9 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 320.8 | 1.83× faster |
| sin | 1,024 elements | 2,768.8 | 1,510.5 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 150.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| fmax | 1,024 elements | 505.6 | 274.2 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 187.5 | 1.84× faster |
| concatenate | 1,024 elements | 689.2 | 373.3 | 1.85× faster |
| fmin | 1,024 elements | 507.1 | 274.6 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.6 | 437.5 | 1.87× faster |
| mod | 3 elements | 268.9 | 143.7 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,562.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 816.7 | 435.5 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 602.0 | 320.9 | 1.88× faster |
| remainder | 3 elements | 269.5 | 143.6 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,416.0 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 818.8 | 433.3 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.5 | 1,167.0 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 5,458.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.1 | 160.4 | 1.90× faster |
| square | 1,024 elements | 405.2 | 213.1 | 1.90× faster |
| operator.right shift | 1,024 elements | 505.9 | 266.0 | 1.90× faster |
| right shift | 1,024 elements | 493.0 | 259.1 | 1.90× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 4,917.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 162.5 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.9 | 240.7 | 1.91× faster |
| fmin.different | 1,024 elements | 480.8 | 251.2 | 1.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 500.0 | 1.92× faster |
| rint | 1,024 elements | 390.0 | 202.9 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.2 | 1.92× faster |
| bincount | 3 elements | 235.2 | 121.7 | 1.93× faster |
| bitwise and | 1,024 elements | 451.2 | 233.2 | 1.93× faster |
| bitwise or | 1,024 elements | 451.2 | 233.2 | 1.93× faster |
| fromiter | 3 elements | 347.7 | 179.4 | 1.94× faster |
| bitwise xor | 1,024 elements | 452.6 | 233.5 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 724.8 | 373.9 | 1.94× faster |
| sinh | 1,024 elements | 3,496.7 | 1,803.5 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| operator.left shift | 1,024 elements | 477.4 | 246.0 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 4,958.5 | 1.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.8 | 795.9 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 838.8 | 431.6 | 1.94× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 6,083.0 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 2,410.4 | 1.95× faster |
| atleast 2d | 1,024 elements | 302.3 | 155.0 | 1.95× faster |
| empty like | 3 elements | 178.1 | 91.3 | 1.95× faster |
| atleast 2d | 3 elements | 302.5 | 154.8 | 1.95× faster |
| left shift | 1,024 elements | 464.8 | 237.7 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 291.7 | 1.96× faster |
| expm1 | 1,024 elements | 3,231.3 | 1,648.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 131.2 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 154.2 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,604.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 527.0 | 266.7 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,041.5 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 1,125.0 | 1.98× faster |
| arccos | 1,024 elements | 4,174.2 | 2,096.7 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 6,375.0 | 1.99× faster |
| fabs | 3 elements | 235.6 | 117.9 | 2.00× faster |
| size | 1,024 elements | 147.5 | 73.8 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.5 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,583.5 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,112.5 | 2.00× faster |
| copy | 1,024 elements | 446.0 | 222.7 | 2.00× faster |
| size | 3 elements | 147.7 | 73.7 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| operator.divmod | 1,024 elements | 2,231.6 | 1,108.6 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 283.4 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 266.7 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| arcsinh | 3 elements | 251.5 | 124.4 | 2.02× faster |
| integer divmod | 1,024 elements, int64 | 2,222.7 | 1,098.2 | 2.02× faster |
| integer positive | 1,024 elements, int64 | 398.5 | 196.8 | 2.02× faster |
| fmin | 3 elements | 267.7 | 132.1 | 2.03× faster |
| fmax | 3 elements | 268.3 | 132.3 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.1 | 364.9 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,187.5 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.4 | 228.4 | 2.03× faster |
| abs | 1,024 elements | 416.5 | 204.7 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,750.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.4 | 228.1 | 2.04× faster |
| integer abs | 1,024 elements, int64 | 403.7 | 198.2 | 2.04× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 220.9 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 162.5 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| arange | 1,024 elements | 423.1 | 207.0 | 2.04× faster |
| integer absolute | 1,024 elements, int64 | 405.4 | 198.2 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,708.0 | 2.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 5,917.0 | 2.05× faster |
| absolute | 1,024 elements | 409.1 | 199.5 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.0 | 789.4 | 2.05× faster |
| operator.xor | 1,024 elements | 467.7 | 227.9 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,542.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 428.9 | 208.6 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,625.2 | 789.4 | 2.06× faster |
| signbit | 1,024 elements | 352.1 | 171.0 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 429.8 | 208.7 | 2.06× faster |
| radians | 3 elements | 225.9 | 109.6 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 431.3 | 208.8 | 2.07× faster |
| arctan | 1,024 elements | 3,981.0 | 1,925.8 | 2.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 6,458.5 | 2.07× faster |
| deg2rad | 3 elements | 228.9 | 110.7 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.7 | 2,825.0 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 400.9 | 193.5 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 432.7 | 208.8 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 2,645.8 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.6 | 2.07× faster |
| Output reuse: isnan | 512 × 3, float64 | 414.6 | 200.0 | 2.07× faster |
| floor divide | 3 elements | 267.0 | 128.7 | 2.07× faster |
| negative | 1,024 elements | 409.8 | 197.5 | 2.07× faster |
| square | 3 elements | 231.5 | 111.5 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 433.6 | 208.7 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.2 | 2.08× faster |
| power | 1,024 elements | 7,679.4 | 3,688.9 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,854.2 | 8,095.8 | 2.08× faster |
| pow | 1,024 elements | 7,680.7 | 3,688.8 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| reshape | 1,024 elements | 404.0 | 193.7 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 437.6 | 209.3 | 2.09× faster |
| divmod | 1,024 elements | 5,249.0 | 2,506.4 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,270.5 | 1,083.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| arctan2 | 1,024 elements | 6,855.3 | 3,255.4 | 2.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,791.6 | 850.0 | 2.11× faster |
| integer add | 3 elements, int64 | 252.8 | 119.9 | 2.11× faster |
| frombuffer | 3 elements | 156.5 | 74.2 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.5 | 2.11× faster |
| invert | 1,024 elements | 400.6 | 189.5 | 2.11× faster |
| bitwise invert | 1,024 elements | 399.8 | 188.8 | 2.12× faster |
| logical xor | 3 elements | 259.5 | 122.5 | 2.12× faster |
| arcsin | 3 elements | 241.0 | 113.7 | 2.12× faster |
| Array method: astype | 3 elements | 211.8 | 99.9 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 334.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,375.0 | 2.12× faster |
| frombuffer | 1,024 elements | 157.1 | 74.0 | 2.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,375.0 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 2,897.9 | 1,362.6 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 462.4 | 217.0 | 2.13× faster |
| integer add | 1,024 elements, int64 | 449.5 | 210.9 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| log1p | 3 elements | 241.2 | 113.1 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 312.5 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,220.9 | 1,975.0 | 2.14× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 179.1 | 2.14× faster |
| exp | 3 elements | 237.1 | 110.6 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.0 | 107.2 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 446.7 | 208.2 | 2.15× faster |
| bitwise not | 1,024 elements | 405.2 | 188.6 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 447.8 | 208.2 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.5 | 208.1 | 2.16× faster |
| floor | 1,024 elements | 404.8 | 187.8 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 792.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,292.0 | 2.16× faster |
| logical or | 3 elements | 262.2 | 121.4 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,770.5 | 2,208.0 | 2.16× faster |
| ceil | 1,024 elements | 406.9 | 188.3 | 2.16× faster |
| expm1 | 3 elements | 238.7 | 110.4 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 450.9 | 208.1 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.0 | 208.1 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| rint | 3 elements | 227.1 | 104.6 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 241.7 | 2.17× faster |
| log2 | 3 elements | 238.5 | 109.8 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| sign | 1,024 elements | 975.0 | 447.5 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.1 | 162.5 | 2.18× faster |
| integer minimum | 1,024 elements, int64 | 507.0 | 232.6 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 345.8 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,270.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,050.0 | 2.18× faster |
| integer operator.negative | 1,024 elements, int64 | 413.8 | 189.3 | 2.19× faster |
| integer multiply | 3 elements, int64 | 256.1 | 117.1 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 1,333.5 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.0 | 208.4 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 507.2 | 231.7 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.0 | 275.0 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.9 | 454.2 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 275.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 4,437.5 | 2.20× faster |
| Array method: min | 1,024 elements | 471.2 | 214.4 | 2.20× faster |
| log10 | 3 elements | 239.0 | 108.7 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| arctan | 3 elements | 241.5 | 109.8 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 410.2 | 186.3 | 2.20× faster |
| log | 3 elements | 238.3 | 108.1 | 2.20× faster |
| copysign | 3 elements | 258.3 | 117.1 | 2.21× faster |
| log1p | 1,024 elements | 4,582.1 | 2,076.3 | 2.21× faster |
| sinh | 3 elements | 240.6 | 109.0 | 2.21× faster |
| concatenate | 3 elements | 386.9 | 175.2 | 2.21× faster |
| Array method: all | 1,024 elements | 1,055.5 | 477.3 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 395.5 | 2.21× faster |
| integer subtract | 3 elements, int64 | 255.0 | 115.1 | 2.22× faster |
| fmin.different | 3 elements | 243.8 | 110.0 | 2.22× faster |
| true divide | 3 elements | 250.9 | 113.2 | 2.22× faster |
| divide | 3 elements | 250.9 | 113.1 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,812.5 | 4,416.5 | 2.22× faster |
| Array method: max | 1,024 elements | 470.5 | 211.7 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 834.0 | 375.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 90.4 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,354.5 | 5,083.5 | 2.23× faster |
| tan | 1,024 elements | 3,557.9 | 1,590.4 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,250.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,772.3 | 1,683.7 | 2.24× faster |
| empty like | 1,024 elements | 204.6 | 91.3 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 4,209.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 334.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,229.5 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| rad2deg | 3 elements | 227.4 | 101.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.1 | 127.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 408.3 | 2.26× faster |
| degrees | 3 elements | 230.1 | 102.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,209.0 | 2.26× faster |
| shape | 1,024 elements | 134.8 | 59.6 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,187.5 | 8,898.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,042.0 | 2.27× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.7 | 182.9 | 2.27× faster |
| integer pow | 3 elements, int64 | 253.9 | 111.7 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,292.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,291.0 | 2.28× faster |
| logical and | 1,024 elements | 1,063.8 | 467.5 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| shape | 3 elements | 135.0 | 59.2 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,922.9 | 5,666.6 | 2.28× faster |
| integer power | 3 elements, int64 | 253.2 | 111.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 414.1 | 181.1 | 2.29× faster |
| in-place power | 1,024 elements | 667.0 | 291.0 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 112.5 | 2.30× faster |
| signbit | 3 elements | 226.3 | 97.9 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,792.0 | 5,084.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,812.5 | 5,083.0 | 2.32× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| vstack | 1,024 elements | 1,447.5 | 619.4 | 2.34× faster |
| arctan2 | 3 elements | 265.8 | 113.7 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,593.0 | 681.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 4,875.0 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,594.5 | 680.8 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,058.3 | 5,575.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,208.0 | 2.35× faster |
| isnan | 3 elements | 233.7 | 99.6 | 2.35× faster |
| operator.divmod | 3 elements | 611.1 | 260.2 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,895.5 | 2.35× faster |
| isinf | 3 elements | 234.0 | 99.6 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,479.1 | 5,722.9 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,091.7 | 5,554.1 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,022.9 | 5,508.3 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| isfinite | 3 elements | 235.2 | 99.2 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| integer operator.add | 3 elements, int64 | 269.7 | 113.4 | 2.38× faster |
| copy | 3 elements | 283.5 | 119.2 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,550.2 | 9,038.1 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,029.2 | 431.3 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,187.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,607.9 | 671.3 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.4 | 525.0 | 2.40× faster |
| normalize | 1,024 elements | 1,461.2 | 607.8 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 1,750.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.6 | 245.9 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,729.5 | 4,875.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 4,729.5 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,729.5 | 1,958.0 | 2.42× faster |
| right shift | 3 elements | 256.6 | 106.1 | 2.42× faster |
| integer divmod | 3 elements, int64 | 604.6 | 249.9 | 2.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,812.5 | 4,875.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,374.5 | 4,687.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,167.0 | 2.43× faster |
| reshape | 3 elements | 418.5 | 172.3 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,387.5 | 570.8 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,529.1 | 5,564.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,220.8 | 912.5 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,612.5 | 5,585.4 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| cos | 3 elements | 234.6 | 96.1 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.1 | 2.44× faster |
| left shift | 3 elements | 258.3 | 105.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.0 | 3,708.0 | 2.45× faster |
| arccos | 3 elements | 234.9 | 95.8 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,512.5 | 5,502.1 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,917.0 | 2.46× faster |
| tan | 3 elements | 233.2 | 94.8 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,125.0 | 3,708.0 | 2.46× faster |
| copysign | 1,024 elements | 703.1 | 285.0 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 253.2 | 102.6 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| transpose | 16 × 64 | 239.0 | 96.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,379.1 | 3,793.8 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| logical not | 3 elements | 231.2 | 93.2 | 2.48× faster |
| sin | 3 elements | 232.2 | 93.5 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 273.1 | 109.8 | 2.49× faster |
| transpose | 1 × 3 | 239.6 | 96.3 | 2.49× faster |
| hypot | 3 elements | 257.8 | 103.6 | 2.49× faster |
| invert | 3 elements | 227.8 | 91.5 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 416.0 | 167.0 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 269.1 | 108.0 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 5,312.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,729.5 | 3,500.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,500.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 100.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.9 | 108.3 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 263.5 | 105.1 | 2.51× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 237.5 | 2.51× faster |
| unique: return counts | 512 elements | 7,473.0 | 2,970.9 | 2.52× faster |
| nonzero | 3 elements | 337.5 | 134.0 | 2.52× faster |
| bitwise not | 3 elements | 228.5 | 90.7 | 2.52× faster |
| integer maximum | 3 elements, int64 | 253.0 | 100.3 | 2.52× faster |
| unravel index | 3 elements | 457.1 | 181.2 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,875.0 | 2,725.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| bitwise invert | 3 elements | 228.5 | 90.5 | 2.52× faster |
| count nonzero | 3 elements | 165.6 | 65.4 | 2.53× faster |
| column stack | 1,024 elements | 1,842.9 | 727.3 | 2.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 254.2 | 2.54× faster |
| squared distance | 1,024 elements | 974.1 | 383.0 | 2.54× faster |
| logical and | 3 elements | 261.9 | 102.9 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 687.5 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 875.0 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,083.4 | 425.0 | 2.55× faster |
| integer negative | 3 elements, int64 | 228.3 | 89.5 | 2.55× faster |
| integer positive | 3 elements, int64 | 229.6 | 90.0 | 2.55× faster |
| bitwise or | 3 elements | 256.3 | 100.2 | 2.56× faster |
| sign | 3 elements | 234.4 | 91.4 | 2.56× faster |
| positive | 3 elements | 231.7 | 90.3 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.6 | 570.9 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 264.9 | 103.1 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,334.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| bitwise and | 3 elements | 255.1 | 99.2 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| bitwise xor | 3 elements | 256.7 | 99.4 | 2.58× faster |
| 2D vector component-wise division | pre-existing rows | 264.2 | 102.3 | 2.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 5,208.0 | 2.58× faster |
| integer minimum | 3 elements, int64 | 254.7 | 98.4 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 209.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 230.2 | 88.9 | 2.59× faster |
| integer abs | 3 elements, int64 | 230.3 | 88.9 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 916.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 208.5 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| integer remainder | 3 elements, int64 | 262.4 | 100.8 | 2.60× faster |
| integer mod | 1,024 elements, int64 | 1,825.9 | 701.2 | 2.60× faster |
| integer mod | 3 elements, int64 | 262.8 | 100.8 | 2.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 245.9 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.5 | 262.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,750.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 248.0 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 270.5 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,208.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 333.5 | 2.62× faster |
| linalg.norm | 1,024 elements | 814.0 | 310.2 | 2.62× faster |
| result type | 3 elements | 134.6 | 51.2 | 2.63× faster |
| result type | 1,024 elements | 134.9 | 51.2 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 916.5 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| isscalar | 3 elements | 467.9 | 177.1 | 2.64× faster |
| integer not equal | 3 elements, int64 | 254.3 | 96.2 | 2.64× faster |
| integer less | 3 elements, int64 | 255.6 | 96.5 | 2.65× faster |
| integer remainder | 1,024 elements, int64 | 1,846.0 | 696.5 | 2.65× faster |
| integer equal | 3 elements, int64 | 255.0 | 96.2 | 2.65× faster |
| integer greater equal | 3 elements, int64 | 256.2 | 96.6 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,256.3 | 1,979.1 | 2.66× faster |
| operator.right shift | 3 elements | 272.6 | 102.4 | 2.66× faster |
| integer less equal | 3 elements, int64 | 256.1 | 96.2 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,848.1 | 693.7 | 2.66× faster |
| integer greater | 3 elements, int64 | 256.1 | 96.1 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| maximum | 3 elements | 259.8 | 97.4 | 2.67× faster |
| count nonzero | 1,024 elements | 510.8 | 191.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| isscalar | 1,024 elements | 467.7 | 175.2 | 2.67× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,856.8 | 694.7 | 2.67× faster |
| arcsin | 1,024 elements | 4,513.7 | 1,688.3 | 2.67× faster |
| searchsorted | 1,024 elements | 8,118.3 | 3,035.2 | 2.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 3,916.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| minimum | 3 elements | 260.4 | 97.0 | 2.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 662.5 | 245.9 | 2.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| integer power | 1,024 elements, int64 | 1,814.4 | 671.6 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| operator.left shift | 3 elements | 274.2 | 101.2 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 3,875.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| greater equal | 3 elements | 262.6 | 96.8 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,167.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,815.4 | 668.3 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| less | 3 elements | 262.7 | 96.6 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| equal | 3 elements | 262.4 | 96.4 | 2.72× faster |
| less equal | 3 elements | 262.2 | 96.3 | 2.72× faster |
| integer operator.power | 1,024 elements, int64 | 1,824.8 | 669.1 | 2.73× faster |
| not equal | 3 elements | 263.2 | 96.5 | 2.73× faster |
| greater | 3 elements | 262.7 | 96.3 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,291.5 | 2.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 968.8 | 354.2 | 2.74× faster |
| sqrt | 3 elements | 224.6 | 82.1 | 2.74× faster |
| operator.floordiv | 3 elements | 269.8 | 98.6 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 3,708.0 | 2.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,781.3 | 2,472.9 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,395.8 | 508.4 | 2.75× faster |
| Array method: sum | 1,024 elements | 573.8 | 208.8 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 3,708.0 | 2.75× faster |
| diag | 32 elements | 912.9 | 331.5 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,693.7 | 614.6 | 2.76× faster |
| power | 3 elements | 272.0 | 98.6 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,791.0 | 4,270.5 | 2.76× faster |
| pow | 3 elements | 272.3 | 98.6 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,041.0 | 2.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,743.7 | 1,716.7 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,708.5 | 4,958.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,693.7 | 612.5 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,812.5 | 4,271.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 4,917.0 | 2.77× faster |
| negative | 3 elements | 231.5 | 83.5 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.0 | 2.78× faster |
| diagonal | 32 × 32 | 400.4 | 144.2 | 2.78× faster |
| absolute | 3 elements | 233.6 | 84.1 | 2.78× faster |
| diagonal | 1 × 3 | 401.2 | 144.4 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,084.0 | 750.0 | 2.78× faster |
| arange | 3 elements | 256.8 | 92.4 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 868.8 | 312.5 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.0 | 958.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,312.0 | 4,770.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 791.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 291.0 | 2.79× faster |
| abs | 3 elements | 235.0 | 84.1 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 208.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 234.0 | 83.4 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 269.8 | 96.1 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 269.0 | 95.8 | 2.81× faster |
| integer operator.not equal | 3 elements, int64 | 269.0 | 95.8 | 2.81× faster |
| ix  | 1,024 elements | 1,291.1 | 459.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,292.0 | 4,729.5 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 237.8 | 84.6 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 270.2 | 96.1 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.0 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,100.0 | 2,870.9 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,062.5 | 3,209.0 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 271.0 | 95.8 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 575.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 270.7 | 95.5 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| column stack | 3 elements | 1,062.7 | 374.0 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 240.8 | 84.7 | 2.84× faster |
| around.decimals | 3 elements | 1,398.5 | 491.9 | 2.84× faster |
| integer operator.remainder | 3 elements, int64 | 272.4 | 95.8 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 791.0 | 2.84× faster |
| integer operator.negative | 3 elements, int64 | 237.7 | 83.5 | 2.85× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| vstack | 3 elements | 1,135.6 | 398.1 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,687.5 | 3,042.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.2 | 95.3 | 2.86× faster |
| round.decimals | 3 elements | 1,392.1 | 487.3 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| operator.xor | 3 elements | 275.4 | 96.3 | 2.86× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 358.4 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,097.9 | 733.4 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 291.5 | 2.86× faster |
| bool | scalar 1,024 | 162.3 | 56.7 | 2.86× faster |
| floor divide | 1,024 elements | 5,138.9 | 1,793.3 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 291.0 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.0 | 94.9 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 3,042.0 | 2.88× faster |
| Array method: astype | 1,024 elements | 648.7 | 225.4 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.8 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,208.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,646.0 | 917.0 | 2.89× faster |
| bool | scalar 3 | 162.3 | 56.2 | 2.89× faster |
| 2D vector unary plus | pre-existing rows | 243.8 | 84.4 | 2.89× faster |
| 3D vector unary plus | pre-existing rows | 245.0 | 84.8 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.3 | 82.1 | 2.89× faster |
| stack | 1,024 elements | 1,570.1 | 543.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 770.5 | 2.89× faster |
| matmul | 1,024 elements | 653.5 | 225.3 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 916.5 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.0 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 241.0 | 82.6 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| squeeze | 1 × 3 | 194.2 | 66.5 | 2.92× faster |
| take | 1,024 elements | 2,858.5 | 978.7 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,456.3 | 1,183.3 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 833.0 | 2.93× faster |
| floor | 3 elements | 232.6 | 79.4 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 240.7 | 82.1 | 2.93× faster |
| ceil | 3 elements | 233.2 | 79.4 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 834.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 833.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,097.9 | 1,720.8 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,354.5 | 4,500.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,417.0 | 4,520.5 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| ix  | 3 elements | 1,294.4 | 435.8 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 792.0 | 2.97× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.2 | 320.8 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,822.9 | 612.5 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,254.1 | 420.8 | 2.98× faster |
| fliplr | 3 elements | 229.2 | 76.9 | 2.98× faster |
| fliplr | 1,024 elements | 229.6 | 76.9 | 2.99× faster |
| dot | 1,024 elements | 505.0 | 169.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 625.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,541.5 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,646.0 | 4,541.0 | 3.01× faster |
| array | 1,024 elements | 20,028.3 | 6,655.1 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,042.0 | 4,333.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| add | 3 elements | 258.1 | 85.6 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 4,333.5 | 3.02× faster |
| determinant | 32 × 32 | 4,810.8 | 1,593.1 | 3.02× faster |
| linalg.det | 32 × 32 | 4,820.2 | 1,592.9 | 3.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,554.2 | 3.03× faster |
| Output reuse: round | 512 × 3, float64 | 808.4 | 266.6 | 3.03× faster |
| Array method: min | 3 elements | 380.3 | 125.2 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,333.5 | 4,375.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,500.0 | 491.7 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.2 | 3,950.0 | 3.05× faster |
| diff | 1,024 elements | 1,320.4 | 432.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.0 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 4,333.0 | 3.06× faster |
| array equiv | 3 elements | 940.0 | 307.1 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 625.0 | 3.07× faster |
| Array method: max | 3 elements | 379.3 | 123.6 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,604.0 | 1,500.0 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,641.7 | 533.4 | 3.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.4 | 133.3 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 258.3 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 1,791.5 | 3.09× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 956.3 | 308.3 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 241.7 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 208.0 | 3.10× faster |
| flatnonzero | 3 elements | 580.8 | 187.1 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.5 | 712.5 | 3.11× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 187.5 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,654.2 | 531.3 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| random.rand | 3 elements | 342.7 | 110.0 | 3.12× faster |
| diag | 3 elements | 667.1 | 213.7 | 3.12× faster |
| broadcast arrays | 1,024 elements | 762.5 | 244.2 | 3.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,020.5 | 3,208.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| broadcast arrays | 3 elements | 764.4 | 244.0 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,425.0 | 2,366.7 | 3.14× faster |
| eye | 32 × 32 | 968.1 | 308.5 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| hstack | 1,024 elements | 1,150.5 | 365.1 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,154.2 | 683.4 | 3.15× faster |
| distance | 1,024 elements | 1,302.5 | 413.1 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,709.0 | 541.5 | 3.16× faster |
| hypot | 1,024 elements | 2,275.9 | 720.4 | 3.16× faster |
| inner | 1,024 elements | 598.3 | 189.2 | 3.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,247.9 | 1,975.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 500.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 311.0 | 98.1 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 959.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 517.7 | 163.1 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 312.3 | 98.3 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| Arguments: ones like shape | 512 × 3, float64 | 968.8 | 304.2 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,000.0 | 3.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.4 | 308.4 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 875.0 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.6 | 350.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.5 | 3.20× faster |
| subtract | 3 elements | 256.0 | 80.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 225.0 | 3.20× faster |
| not equal | 1,024 elements | 672.6 | 209.8 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 1,470.8 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| greater equal | 1,024 elements | 673.4 | 209.2 | 3.22× faster |
| greater | 1,024 elements | 674.1 | 209.3 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| less equal | 1,024 elements | 674.0 | 209.2 | 3.22× faster |
| positive | 1,024 elements | 628.8 | 195.1 | 3.22× faster |
| less | 1,024 elements | 673.6 | 209.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,287.5 | 1,018.7 | 3.23× faster |
| equal | 1,024 elements | 675.0 | 209.1 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| multiply | 3 elements | 258.0 | 79.9 | 3.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.9 | 308.4 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.9 | 670.8 | 3.24× faster |
| 3D vector negation | pre-existing rows | 247.6 | 76.5 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 385.5 | 3.24× faster |
| squared length | 1,024 elements | 520.3 | 160.1 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,683.3 | 825.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.5 | 3.26× faster |
| moveaxis | 1 × 3 | 1,558.8 | 477.9 | 3.26× faster |
| 2D vector negation | pre-existing rows | 247.6 | 75.9 | 3.26× faster |
| array equal | 3 elements | 774.2 | 237.3 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 625.0 | 3.27× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 229.5 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,271.0 | 1,000.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,474.3 | 1,366.0 | 3.28× faster |
| moveaxis | 16 × 64 | 1,571.0 | 479.2 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,395.5 | 4,084.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 13,989.2 | 4,261.4 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 583.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,566.6 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Array method: prod | 3 elements | 427.7 | 129.6 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,395.5 | 4,042.0 | 3.31× faster |
| all | 1,024 elements | 1,440.2 | 434.2 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.5 | 3.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| array equiv | 1,024 elements | 1,397.1 | 418.5 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,042.0 | 2,708.0 | 3.34× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 362.5 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 833.5 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 958.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 833.0 | 3.35× faster |
| int64 | scalar 1,024 | 190.0 | 56.5 | 3.36× faster |
| operator.matmul | 1,024 elements | 654.2 | 194.2 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 562.5 | 3.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,083.0 | 3,875.0 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,021.0 | 3,854.5 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,127.1 | 333.3 | 3.38× faster |
| 3D vector addition | pre-existing rows | 271.9 | 80.4 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,170.9 | 345.8 | 3.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| rollaxis | 16 × 64 | 389.6 | 114.6 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.0 | 208.0 | 3.40× faster |
| rollaxis | 1 × 3 | 389.4 | 114.4 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,533.4 | 3.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 645.9 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 208.0 | 3.41× faster |
| Array method: any | 3 elements | 715.4 | 209.6 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 958.0 | 3.41× faster |
| trace | 32 × 32 | 688.7 | 201.5 | 3.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,854.5 | 542.0 | 3.42× faster |
| int64 | scalar 3 | 189.0 | 55.2 | 3.42× faster |
| full | 1,024 elements | 630.8 | 184.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| vecdot | 1,024 elements | 624.0 | 181.7 | 3.43× faster |
| intp | scalar 1,024 | 189.8 | 55.2 | 3.44× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.8 | 216.7 | 3.44× faster |
| intp | scalar 3 | 190.0 | 55.2 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,748.0 | 2,537.5 | 3.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,021.0 | 875.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 1,083.0 | 3.46× faster |
| eye | 2 × 2 | 670.4 | 193.5 | 3.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,250.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 937.5 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,720.0 | 495.2 | 3.47× faster |
| 2D vector addition | pre-existing rows | 275.2 | 79.1 | 3.48× faster |
| logical or | 1,024 elements | 1,065.0 | 306.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,834.0 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 729.5 | 209.0 | 3.49× faster |
| Output reuse: argmin | 8 × 3, float64 | 612.5 | 175.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 612.5 | 175.0 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.3 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,895.5 | 541.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,527.0 | 435.5 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 166.0 | 3.51× faster |
| 3D vector subtraction | pre-existing rows | 269.4 | 76.7 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,791.0 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 420.6 | 119.5 | 3.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 271.0 | 76.8 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.5 | 625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 542.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,243.8 | 1,761.5 | 3.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.7 | 125.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,770.5 | 1,625.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 833.0 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 187.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,229.0 | 1,750.0 | 3.56× faster |
| array equal | 1,024 elements | 1,245.2 | 349.4 | 3.56× faster |
| diff | 3 elements | 1,116.9 | 311.9 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| Arguments: index tuple | 512 × 3, float64 | 941.7 | 262.5 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,416.0 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 943.7 | 262.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D vector subtraction | pre-existing rows | 269.1 | 74.8 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.5 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 2,708.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,556.2 | 431.3 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 542.0 | 3.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,708.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 541.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,959.0 | 541.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,188.0 | 1,708.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,920.8 | 6,602.1 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| full like | 1,024 elements | 735.6 | 202.9 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,147.9 | 1,970.9 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 2,375.0 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,962.5 | 6,597.9 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,583.0 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,162.5 | 1,970.9 | 3.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.7 | 75.0 | 3.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,666.7 | 458.3 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| divmod | 3 elements | 611.1 | 167.7 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.5 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| where | 1,024 elements | 1,051.1 | 287.7 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,729.5 | 2,375.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,584.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,650.0 | 1,804.2 | 3.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 241.7 | 3.69× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,831.2 | 495.8 | 3.69× faster |
| trace | 1 × 3 | 689.0 | 186.5 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 417.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,542.0 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.5 | 1,000.0 | 3.71× faster |
| ones | 1,024 elements | 702.2 | 189.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,187.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,452.1 | 6,552.1 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| take | 3 elements | 590.8 | 157.7 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,729.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,562.5 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,525.0 | 6,543.7 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.5 | 542.0 | 3.77× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 108.4 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 916.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,542.0 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 804.2 | 212.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.5 | 1,541.0 | 3.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.4 | 108.4 | 3.79× faster |
| Output reuse: greater | 8 × 3, float64 | 410.5 | 108.4 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 209.0 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,141.7 | 6,625.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 916.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.6 | 135.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 917.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.5 | 1,687.5 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,308.4 | 6,602.1 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,437.5 | 1,417.0 | 3.84× faster |
| identity | 32 × 32 | 1,223.8 | 318.8 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,562.0 | 1,709.0 | 3.84× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 212.5 | 3.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.6 | 135.8 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,364.5 | 6,579.2 | 3.86× faster |
| stack | 3 elements | 1,233.0 | 319.7 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,166.5 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.2 | 134.7 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,479.0 | 1,416.0 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,841.6 | 991.7 | 3.87× faster |
| isneginf | 1,024 elements | 1,133.5 | 291.7 | 3.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.6 | 129.7 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,525.0 | 6,560.4 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,508.3 | 1,414.5 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| expand dims | 1,024 elements | 913.3 | 234.0 | 3.90× faster |
| expand dims | 3 elements | 914.2 | 234.2 | 3.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.1 | 404.2 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 458.5 | 3.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,525.0 | 1,412.5 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 245.8 | 3.92× faster |
| around | 1,024 elements | 780.4 | 199.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,667.0 | 3.92× faster |
| round | 1,024 elements | 762.9 | 193.7 | 3.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 895.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,375.0 | 2,875.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| bincount | 1,024 elements | 1,550.6 | 390.6 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.1 | 132.0 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| ravel multi index | 3 elements | 587.5 | 147.5 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,479.0 | 1,375.0 | 3.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,792.0 | 2,708.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.4 | 135.2 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.4 | 129.1 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,375.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.2 | 136.4 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,542.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.6 | 408.4 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.9 | 135.4 | 4.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 833.0 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.1 | 129.4 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,541.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.9 | 112.7 | 4.04× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,135.4 | 281.2 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.5 | 834.0 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.0 | 129.8 | 4.07× faster |
| broadcast shapes | 3 elements | 761.0 | 186.9 | 4.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,042.0 | 2,708.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,520.5 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,633.4 | 400.0 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,792.0 | 1,417.0 | 4.09× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 834.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,812.5 | 1,417.0 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| Output reuse: left shift | 8 × 3, int64 | 464.6 | 112.5 | 4.13× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 156.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 625.0 | 4.13× faster |
| argmax | 1,024 elements | 1,292.3 | 312.5 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.5 | 1,500.0 | 4.14× faster |
| integer divide | 3 elements, int64 | 531.5 | 128.4 | 4.14× faster |
| broadcast shapes | 1,024 elements | 772.9 | 186.7 | 4.14× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 233.4 | 4.14× faster |
| integer true divide | 3 elements, int64 | 532.1 | 128.4 | 4.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 834.0 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.6 | 112.5 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.0 | 122.9 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 541.0 | 4.16× faster |
| fromiter | 1,024 elements | 11,806.5 | 2,834.6 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 750.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 854.5 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 500.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,372.9 | 1,046.9 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 458.0 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.1 | 129.7 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 2,000.0 | 4.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 800.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 542.0 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.2 | 128.0 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.9 | 270.8 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.4 | 185.4 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.8 | 128.6 | 4.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 834.0 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,204.1 | 754.1 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,164.6 | 273.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| interp.unordered | 3 elements | 497.1 | 116.3 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 483.4 | 4.28× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,235.4 | 754.1 | 4.29× faster |
| ptp | 1,024 elements | 1,479.2 | 344.6 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,250.0 | 291.0 | 4.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.3 | 124.6 | 4.30× faster |
| identity | 2 × 2 | 902.3 | 210.0 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 625.0 | 4.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 139.5 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 325.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,437.5 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,361.2 | 315.0 | 4.32× faster |
| Array method: sum | 3 elements | 382.5 | 88.3 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.1 | 185.4 | 4.34× faster |
| array split | 1,024 elements | 3,482.9 | 802.3 | 4.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 729.5 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,271.0 | 292.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,479.5 | 1,250.0 | 4.38× faster |
| interp | 3 elements | 497.7 | 113.5 | 4.39× faster |
| meshgrid | two 3-element vectors | 5,731.7 | 1,304.8 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 208.5 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.0 | 2,375.0 | 4.39× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,162.5 | 945.9 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.2 | 466.7 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 208.0 | 4.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 708.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 449.1 | 101.2 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,964.5 | 1,116.7 | 4.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 541.5 | 4.46× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.3 | 100.2 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 541.0 | 4.47× faster |
| split | 1,024 elements | 3,830.8 | 855.8 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 604.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 545.3 | 121.2 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,937.5 | 875.0 | 4.50× faster |
| 2D vector addition | existing row, tuple as left operand | 451.2 | 100.2 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.6 | 99.7 | 4.51× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.2 | 98.2 | 4.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 833.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,646.0 | 583.0 | 4.54× faster |
| array split | 3 elements | 2,987.9 | 657.7 | 4.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,208.0 | 4.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.1 | 98.2 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,394.6 | 305.2 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,095.9 | 458.4 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,545.0 | 4,696.7 | 4.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 875.0 | 4.59× faster |
| broadcast to | 3 elements | 1,402.5 | 305.2 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| prod | 1,024 elements | 2,117.9 | 459.2 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 875.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 625.0 | 4.63× faster |
| full | 3 elements | 469.6 | 101.3 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 520.5 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 708.0 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,829.2 | 1,460.4 | 4.68× faster |
| ones like | 1,024 elements | 855.4 | 182.7 | 4.68× faster |
| indices | 32 × 32 | 2,087.3 | 445.8 | 4.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,558.3 | 545.8 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,533.3 | 327.1 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,348.0 | 287.5 | 4.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,248.0 | 479.2 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,091.7 | 445.8 | 4.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.9 | 92.9 | 4.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 958.0 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| split | 3 elements | 3,352.3 | 710.8 | 4.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,029.2 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Array protocol: iter | 1,024 int64 elements | 21,915.0 | 4,635.8 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 625.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 625.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.5 | 959.0 | 4.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 875.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.0 | 4.74× faster |
| 3D vector addition | existing row, tuple as right operand | 473.2 | 99.7 | 4.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 917.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| where | 3 elements | 519.1 | 109.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 541.5 | 4.77× faster |
| zeros like | 1,024 elements | 803.9 | 168.3 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 583.0 | 4.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.9 | 98.7 | 4.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 916.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.5 | 4.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 833.0 | 4.80× faster |
| full like | 3 elements | 575.6 | 119.8 | 4.80× faster |
| 3D vector addition | existing row, tuple as left operand | 475.9 | 98.9 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.5 | 333.0 | 4.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,787.5 | 6,802.1 | 4.82× faster |
| zeros like: dtype=float | 512 elements | 804.2 | 166.6 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.8 | 97.1 | 4.83× faster |
| matmul | 3 elements | 515.9 | 106.8 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.8 | 90.6 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.5 | 791.5 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.0 | 97.5 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 270.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 625.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,627.5 | 539.8 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.9 | 97.3 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.6 | 94.5 | 4.88× faster |
| zeros like: dtype=int | 512 elements | 814.6 | 166.7 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.1 | 587.5 | 4.90× faster |
| nonzero | 1,024 elements | 2,390.4 | 486.9 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| vecdot | 3 elements | 468.8 | 95.2 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 585.4 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,291.5 | 667.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| std | 1,024 elements | 5,382.3 | 1,087.3 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 917.0 | 4.95× faster |
| sum | 1,024 elements | 1,045.8 | 210.8 | 4.96× faster |
| repeat | 3 elements | 561.3 | 112.9 | 4.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.0 | 917.0 | 4.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 917.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.5 | 875.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.3 | 92.3 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 6,141.7 | 1,220.8 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.5 | 625.0 | 5.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 542.0 | 5.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 541.0 | 5.05× faster |
| mod | 1,024 elements | 5,250.1 | 1,037.1 | 5.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,641.7 | 5,841.7 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,833.3 | 558.3 | 5.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,937.5 | 1,958.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.0 | 291.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.0 | 291.0 | 5.08× faster |
| remainder | 1,024 elements | 5,284.6 | 1,037.4 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.5 | 458.0 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,252.1 | 441.6 | 5.10× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,645.8 | 320.8 | 5.13× faster |
| Array method: all | 3 elements | 639.0 | 124.5 | 5.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.8 | 150.0 | 5.14× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 120.8 | 5.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,291.5 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 583.0 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 493.5 | 94.8 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,804.2 | 345.9 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| amin | 1,024 elements | 917.0 | 175.6 | 5.22× faster |
| amax | 1,024 elements | 916.5 | 175.5 | 5.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 854.2 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,416.0 | 270.5 | 5.23× faster |
| Array method: any | 1,024 elements | 1,101.0 | 210.2 | 5.24× faster |
| clip | 1,024 elements | 1,874.8 | 357.9 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,295.8 | 5,779.1 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 301.4 | 57.2 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 875.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| zeros like: dtype=int | 8 elements | 706.2 | 133.3 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 283.3 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 812.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 125.0 | 5.34× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,768.7 | 1,454.1 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,271.0 | 1,917.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 542.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,145.5 | 583.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 417.0 | 5.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.0 | 542.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 748.0 | 137.5 | 5.44× faster |
| ravel multi index | 1,024 elements | 3,555.2 | 651.3 | 5.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,412.5 | 441.6 | 5.46× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 270.5 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 792.0 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.0 | 292.0 | 5.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.0 | 542.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,441.2 | 1,531.9 | 5.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.9 | 275.0 | 5.53× faster |
| interp.unordered | 1,024 elements | 51,932.7 | 9,389.6 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 625.0 | 5.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,312.5 | 417.0 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,533.4 | 275.0 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,000.0 | 537.5 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,396.0 | 250.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 625.0 | 5.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| argmax | 3 elements | 603.7 | 107.3 | 5.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,804.1 | 498.0 | 5.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 687.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| degrees | 1,024 elements | 1,271.1 | 224.3 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,084.0 | 542.0 | 5.69× faster |
| rad2deg | 1,024 elements | 1,268.4 | 222.8 | 5.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 270.5 | 5.70× faster |
| deg2rad | 1,024 elements | 1,269.9 | 222.7 | 5.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 708.5 | 5.71× faster |
| radians | 1,024 elements | 1,268.1 | 221.9 | 5.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,383.4 | 766.6 | 5.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.5 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,645.8 | 1,150.0 | 5.78× faster |
| tile | 1,024 elements | 1,868.8 | 322.9 | 5.79× faster |
| fabs | 1,024 elements | 1,285.6 | 221.9 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,416.0 | 417.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| argmin | 3 elements | 605.6 | 104.2 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.8 | 1,206.3 | 5.84× faster |
| argwhere | 1,024 elements | 3,741.9 | 640.3 | 5.84× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.8 | 200.0 | 5.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| searchsorted | 3 elements | 570.2 | 96.3 | 5.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,479.0 | 417.0 | 5.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,193.7 | 200.0 | 5.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 158.3 | 5.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 667.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| inner | 3 elements | 460.0 | 76.5 | 6.01× faster |
| in-place floor divide | 3 elements | 500.0 | 83.0 | 6.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,197.9 | 364.6 | 6.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,177.1 | 360.4 | 6.04× faster |
| operator.matmul | 3 elements | 505.2 | 83.5 | 6.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,522.9 | 416.7 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,377.1 | 391.7 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| around | 3 elements | 609.6 | 99.4 | 6.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.5 | 287.5 | 6.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 287.5 | 6.15× faster |
| unique: return index | 512 elements | 13,914.6 | 2,262.5 | 6.15× faster |
| Array method: mean | 3 elements | 1,158.1 | 188.3 | 6.15× faster |
| hstack | 3 elements | 826.0 | 133.9 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 416.5 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.6 | 179.2 | 6.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,143.7 | 183.3 | 6.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,354.1 | 529.2 | 6.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 229.5 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,641.7 | 258.3 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 416.0 | 6.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.0 | 6.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| argsort | 3 elements, non-monotonic | 730.4 | 113.3 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,237.5 | 191.7 | 6.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 1,337.5 | 6.49× faster |
| linspace: dtype=int64 | 512 samples | 3,737.5 | 575.0 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 458.0 | 6.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 416.0 | 6.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,166.0 | 792.0 | 6.52× faster |
| mean | 1,024 elements | 1,553.3 | 237.7 | 6.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 416.5 | 6.55× faster |
| diagflat | 32 elements | 2,521.0 | 383.5 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.5 | 6.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 850.0 | 6.60× faster |
| 3D vector dot product | pre-existing rows | 362.9 | 54.9 | 6.61× faster |
| dot | 3 elements | 363.2 | 54.9 | 6.62× faster |
| ones | 3 elements | 539.2 | 81.2 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 362.1 | 54.2 | 6.68× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.9 | 137.5 | 6.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,396.0 | 208.0 | 6.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 458.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.4 | 183.3 | 6.74× faster |
| unique: return index | 8 elements | 2,647.9 | 391.7 | 6.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 150.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,485.4 | 658.3 | 6.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.5 | 133.4 | 6.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 250.0 | 6.83× faster |
| Output reuse: any | 8 × 3, float64 | 1,168.8 | 170.8 | 6.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,172.9 | 170.9 | 6.86× faster |
| ones like | 3 elements | 690.8 | 100.6 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,352.0 | 2,954.2 | 6.89× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.5 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 458.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 292.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 291.0 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 417.0 | 6.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,595.8 | 1,808.3 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.5 | 7.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 667.0 | 7.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 458.5 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,598.5 | 1,362.5 | 7.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 927.0 | 131.3 | 7.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,389.6 | 1,750.0 | 7.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,604.0 | 791.0 | 7.08× faster |
| squared length | 3 elements | 379.8 | 53.6 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 3D vector squared length | pre-existing rows | 381.1 | 53.7 | 7.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,377.1 | 1,743.8 | 7.10× faster |
| round | 3 elements | 604.5 | 84.9 | 7.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.5 | 500.0 | 7.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 302.1 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,395.8 | 475.0 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 379.1 | 53.0 | 7.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 459.0 | 7.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 245.9 | 7.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 625.0 | 7.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 500.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 416.0 | 7.21× faster |
| argmin | 1,024 elements | 1,294.6 | 179.0 | 7.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 270.5 | 7.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,458.3 | 339.6 | 7.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 479.5 | 7.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,791.5 | 791.0 | 7.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,452.1 | 333.4 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.5 | 209.0 | 7.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 209.0 | 7.38× faster |
| allclose | 1,024 elements | 10,565.4 | 1,425.0 | 7.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,039.5 | 6,743.8 | 7.42× faster |
| outer | 3 elements | 1,091.3 | 146.3 | 7.46× faster |
| linspace: dtype=float64 | 8 samples | 2,595.8 | 345.8 | 7.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.2 | 200.0 | 7.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,820.8 | 375.0 | 7.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.5 | 229.5 | 7.54× faster |
| isposinf | 1,024 elements | 1,446.2 | 191.5 | 7.55× faster |
| cumsum | 3 elements | 838.1 | 110.8 | 7.56× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,583.0 | 7.58× faster |
| linspace: dtype=int64 | 8 samples | 2,987.4 | 391.7 | 7.63× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 195.9 | 7.66× faster |
| ptp | 3 elements | 1,289.0 | 168.3 | 7.66× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 125.0 | 7.70× faster |
| Array protocol: contains | 1,024 int64 elements | 1,155.3 | 149.1 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 187.5 | 7.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,995.8 | 2,687.5 | 7.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 458.0 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,079.2 | 520.8 | 7.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 417.0 | 7.84× faster |
| Arguments: interp period | 8 elements | 5,445.9 | 691.7 | 7.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,958.5 | 375.0 | 7.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 417.0 | 7.94× faster |
| 3D vector squared distance | pre-existing rows | 618.8 | 77.2 | 8.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,604.1 | 200.0 | 8.02× faster |
| squared distance | 3 elements | 620.0 | 77.3 | 8.02× faster |
| random.uniform | 3 elements | 1,056.9 | 131.7 | 8.03× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 120.8 | 8.04× faster |
| outer | 1,024 elements | 8,659.0 | 1,073.3 | 8.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,616.6 | 200.0 | 8.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,112.4 | 137.5 | 8.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 810.5 | 100.0 | 8.11× faster |
| isneginf | 3 elements | 782.5 | 96.3 | 8.13× faster |
| zeros like | 3 elements | 640.1 | 78.6 | 8.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.5 | 375.0 | 8.22× faster |
| prod | 3 elements | 824.2 | 100.2 | 8.23× faster |
| 2D vector squared distance | pre-existing rows | 615.7 | 74.7 | 8.24× faster |
| linspace: retstep=True | 512 samples | 2,852.1 | 345.8 | 8.25× faster |
| linspace: endpoint=False | 512 samples | 2,620.8 | 316.7 | 8.28× faster |
| cross | 1,024 × 3 | 14,910.6 | 1,795.3 | 8.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,729.5 | 687.5 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.8 | 500.0 | 8.34× faster |
| cumprod | 3 elements | 803.6 | 96.2 | 8.35× faster |
| linspace: dtype=bool | 8 samples | 2,760.4 | 329.2 | 8.39× faster |
| indices | 2 × 2 | 1,492.1 | 177.7 | 8.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.1 | 145.9 | 8.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,456.3 | 645.9 | 8.45× faster |
| diagflat | 3 elements | 2,235.6 | 263.8 | 8.47× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.9 | 129.2 | 8.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,812.5 | 1,375.0 | 8.59× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,404.2 | 275.0 | 8.74× faster |
| any | 3 elements | 1,083.1 | 123.7 | 8.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 479.5 | 8.78× faster |
| Output reuse: take | 512 × 3, float64 | 3,891.7 | 441.6 | 8.81× faster |
| linspace: endpoint=False | 8 samples | 2,208.3 | 250.0 | 8.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 187.5 | 8.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| interp.periodic | 3 elements | 5,117.3 | 564.6 | 9.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 458.5 | 9.09× faster |
| 3D vector distance | pre-existing rows | 953.0 | 104.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 250.0 | 9.17× faster |
| distance | 3 elements | 952.8 | 103.9 | 9.17× faster |
| 2D vector distance | pre-existing rows | 948.9 | 101.5 | 9.35× faster |
| sum | 3 elements | 850.2 | 90.2 | 9.43× faster |
| amax | 3 elements | 827.5 | 87.6 | 9.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,187.5 | 125.0 | 9.50× faster |
| linspace | 1,024 elements | 2,989.3 | 314.2 | 9.51× faster |
| amin | 3 elements | 825.6 | 86.7 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,156.2 | 225.0 | 9.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.4 | 350.0 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.8 | 225.0 | 9.65× faster |
| clip | 3 elements | 1,145.3 | 118.1 | 9.70× faster |
| roll | 1,024 elements | 3,438.8 | 342.5 | 10.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,146.0 | 604.5 | 10.17× faster |
| isposinf | 3 elements | 996.7 | 96.5 | 10.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,035.5 | 100.0 | 10.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 175.0 | 10.38× faster |
| Output reuse: mean | 8 × 3, float64 | 2,079.1 | 200.0 | 10.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,666.7 | 158.3 | 10.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,166.0 | 583.0 | 10.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,187.5 | 584.0 | 10.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,187.5 | 583.5 | 10.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 229.5 | 10.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 604.5 | 10.75× faster |
| linalg.norm | 3 elements | 670.6 | 61.7 | 10.87× faster |
| 3D vector length (norm) | pre-existing rows | 677.7 | 61.7 | 10.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,329.2 | 666.7 | 10.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,479.5 | 583.0 | 11.11× faster |
| 2D vector length (norm) | pre-existing rows | 676.4 | 60.7 | 11.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,520.5 | 583.5 | 11.17× faster |
| mean | 3 elements | 1,341.0 | 120.0 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 208.0 | 11.62× faster |
| interp | 1,024 elements | 4,854.6 | 417.9 | 11.62× faster |
| any | 1,024 elements | 1,449.4 | 124.2 | 11.67× faster |
| nansum | 3 elements, finite/NaN | 2,084.8 | 177.7 | 11.73× faster |
| random.randint | 3 elements | 2,186.5 | 184.8 | 11.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,512.5 | 206.3 | 12.18× faster |
| all | 3 elements | 1,046.6 | 85.4 | 12.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,862.5 | 1,212.5 | 12.26× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.8 | 12.33× faster |
| unique: return counts | 8 elements | 4,450.0 | 350.0 | 12.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| Output reuse: var | 8 × 3, float64 | 5,075.0 | 391.7 | 12.96× faster |
| determinant | 3 × 3 | 1,434.6 | 110.4 | 12.99× faster |
| linalg.det | 3 × 3 | 1,437.5 | 110.4 | 13.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,635.4 | 2,325.0 | 13.18× faster |
| roll | 3 elements | 3,269.2 | 248.1 | 13.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,896.0 | 437.5 | 13.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,641.6 | 566.6 | 13.49× faster |
| Output reuse: std | 8 × 3, float64 | 5,400.0 | 400.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| argwhere | 3 elements | 1,260.1 | 92.6 | 13.61× faster |
| tile | 3 elements | 1,614.4 | 117.7 | 13.72× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,241.6 | 2,258.3 | 13.83× faster |
| normalize | 3 elements | 1,072.0 | 77.1 | 13.90× faster |
| linspace | 3 elements | 2,269.2 | 163.1 | 13.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,860.4 | 133.3 | 13.96× faster |
| Arguments: unique equal nan | 8 elements | 4,379.1 | 312.5 | 14.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,312.5 | 375.0 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,111.7 | 77.2 | 14.40× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,695.8 | 2,325.0 | 14.49× faster |
| 2D vector normalization | pre-existing rows | 1,105.4 | 75.6 | 14.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,489.5 | 1,875.0 | 14.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,624.9 | 1,870.9 | 14.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,166.5 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 417.0 | 14.99× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,772.9 | 1,845.8 | 15.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,852.1 | 1,845.8 | 15.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 333.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,764.6 | 445.8 | 15.17× faster |
| Arguments: unique options | 8 elements | 7,595.8 | 495.8 | 15.32× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,104.5 | 333.0 | 15.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 375.0 | 15.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,189.6 | 337.5 | 15.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,770.5 | 375.0 | 15.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 208.0 | 15.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,764.6 | 812.5 | 15.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,531.2 | 1,608.3 | 15.87× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.2 | 145.8 | 15.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,922.9 | 1,612.5 | 16.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.5 | 334.0 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,307.3 | 1,665.2 | 16.40× faster |
| nanmin | 3 elements, finite/NaN | 1,510.4 | 91.9 | 16.44× faster |
| Arguments: var correction | 8 × 3, float64 | 5,141.7 | 312.5 | 16.45× faster |
| nanmax | 3 elements, finite/NaN | 1,517.5 | 92.1 | 16.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 333.0 | 16.52× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,810.4 | 1,579.2 | 16.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,841.7 | 1,579.2 | 17.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,125.0 | 300.0 | 17.08× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,514.6 | 320.9 | 17.18× faster |
| random.seed | seed value | 1,511.3 | 87.7 | 17.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,750.0 | 333.5 | 17.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,791.5 | 333.0 | 17.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 167.0 | 17.72× faster |
| Arguments: std correction | 8 × 3, float64 | 5,441.7 | 304.2 | 17.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,437.6 | 300.0 | 18.13× faster |
| Array protocol: contains | 3 int64 elements | 955.5 | 50.7 | 18.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,389.6 | 700.0 | 19.13× faster |
| unique | 3 elements | 4,042.0 | 187.9 | 21.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,418.7 | 2,300.0 | 22.36× faster |
| unique | 1,024 elements | 13,627.5 | 523.4 | 26.04× faster |
| std | 3 elements | 4,615.6 | 173.7 | 26.57× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,825.0 | 591.6 | 26.75× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,209.2 | 1,279.4 | 29.08× faster |
| unique: axis=0, return index | 8 × 2 | 12,866.6 | 433.4 | 29.69× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,968.8 | 600.0 | 29.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,491.6 | 5,420.8 | 31.82× faster |
| unique: axis=0, return counts | 512 × 2 | 125,556.3 | 3,929.2 | 31.95× faster |
| unique: axis=0, return counts | 8 × 2 | 14,533.3 | 445.9 | 32.59× faster |
| isclose | 3 elements | 7,338.3 | 216.5 | 33.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,475.1 | 4,002.1 | 35.35× faster |
| unique: axis=0, return index | 512 × 2 | 134,125.0 | 3,410.4 | 39.33× faster |
| allclose | 3 elements | 8,216.0 | 123.7 | 66.42× faster |
| 3D vector cross product | pre-existing rows | 9,458.5 | 81.4 | 116.20× faster |
| cross | 3 elements | 9,558.7 | 81.2 | 117.72× faster |
| Array protocol: repr | 3 int64 elements | 9,887.7 | 81.8 | 120.88× faster |
| coplanar | 4 points | 11,757.3 | 49.2 | 238.97× faster |
| coplanar | 1,024 points | 694,025.0 | 1,082.3 | 641.25× faster |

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

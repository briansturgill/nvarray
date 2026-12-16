# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:15 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,750.8 | 2,801.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.4 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.8 | 60.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 3,991.7 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 60.0 | 60.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,112.5 | 11,850.0 | 1.02× faster |
| Output reuse: exp | 8 × 3, float64 | 312.5 | 304.2 | 1.03× faster |
| Array method: reshape | 1,024 elements | 144.0 | 138.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 219.2 | 208.9 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 204.7 | 193.4 | 1.06× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,782.1 | 10,622.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,435.2 | 46,715.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,740.4 | 51,536.7 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,820.2 | 58,387.1 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.7 | 1,073.4 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,888.5 | 38,458.1 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.0 | 129.0 | 1.17× faster |
| Array method: transpose | 3 elements | 151.2 | 128.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,300.0 | 5,137.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.8 | 136.7 | 1.24× faster |
| Array method: reshape | 3 elements | 144.0 | 115.6 | 1.25× faster |
| Array method: ravel | 3 elements | 97.8 | 78.1 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.8 | 78.1 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,768.7 | 5,362.5 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 7,562.5 | 1.27× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,308.4 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 583.4 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,125.0 | 17,000.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.2 | 103.1 | 1.30× faster |
| arcsinh | 1,024 elements | 7,268.7 | 5,580.0 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.5 | 16,792.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| zeros | 1,024 elements | 241.8 | 179.7 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,322.9 | 11,325.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,312.5 | 11,300.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.6 | 1,077.5 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,591.6 | 11,362.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,270.5 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,044.8 | 1,414.8 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 220.8 | 1.45× faster |
| true divide | 1,024 elements | 484.6 | 333.1 | 1.45× faster |
| divide | 1,024 elements | 485.5 | 333.1 | 1.46× faster |
| float64 | scalar 1,024 | 90.4 | 61.9 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 3,220.8 | 1.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,334.0 | 6,375.0 | 1.46× faster |
| float64 | scalar 3 | 90.6 | 61.7 | 1.47× faster |
| atleast 1d | 3 elements | 159.6 | 107.9 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| atleast 1d | 1,024 elements | 158.8 | 107.1 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,166.0 | 1.48× faster |
| log | 1,024 elements | 3,247.1 | 2,185.6 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 550.0 | 1.49× faster |
| frombuffer.writable | 3 elements | 141.9 | 94.8 | 1.50× faster |
| flip | 3 elements | 268.1 | 179.0 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 141.7 | 94.6 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 208.3 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,737.5 | 2,487.5 | 1.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,062.5 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 5,000.0 | 1.51× faster |
| sqrt | 1,024 elements | 594.9 | 394.3 | 1.51× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 220.8 | 1.51× faster |
| flip | 1,024 elements | 269.4 | 178.3 | 1.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,120.9 | 1.52× faster |
| nvarray | 1,024 elements | 244.6 | 160.4 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 225.0 | 1.54× faster |
| repeat | 1,024 elements | 1,263.7 | 822.1 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,368.7 | 887.5 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 375.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| log2 | 1,024 elements | 3,302.5 | 2,120.2 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| iterable | 3 elements | 93.3 | 59.4 | 1.57× faster |
| iterable | 1,024 elements | 93.1 | 59.2 | 1.57× faster |
| sqrt out | 512 elements | 422.9 | 266.7 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 648.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.2 | 1.60× faster |
| maximum | 1,024 elements | 498.5 | 310.1 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,220.8 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,191.7 | 737.5 | 1.62× faster |
| var | 1,024 elements | 5,160.0 | 3,192.9 | 1.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 6,375.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 906.2 | 558.4 | 1.62× faster |
| isnan | 1,024 elements | 378.3 | 233.1 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| empty | 1,024 elements | 146.5 | 90.1 | 1.63× faster |
| minimum | 1,024 elements | 499.5 | 305.9 | 1.63× faster |
| isinf | 1,024 elements | 380.8 | 232.9 | 1.64× faster |
| log10 | 1,024 elements | 3,575.0 | 2,184.8 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| Array method: flatten | 1,024 elements | 337.9 | 205.5 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 1,911.1 | 1,161.7 | 1.65× faster |
| array | 3 elements | 223.0 | 135.1 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.4 | 1.66× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 4,667.0 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,129.2 | 1,272.9 | 1.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,035.5 | 5,987.5 | 1.68× faster |
| Array method: copy | 1,024 elements | 336.4 | 200.3 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 441.6 | 262.5 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 262.5 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,237.5 | 1.69× faster |
| nvarray | 3 elements | 129.1 | 75.9 | 1.70× faster |
| empty | 3 elements | 120.1 | 70.6 | 1.70× faster |
| var | 3 elements | 4,439.6 | 2,579.6 | 1.72× faster |
| Output reuse: invert | 512 × 3, int64 | 441.7 | 256.3 | 1.72× faster |
| ndim | 3 elements | 122.1 | 70.6 | 1.73× faster |
| zeros | 3 elements | 129.3 | 74.7 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 312.5 | 1.73× faster |
| ndim | 1,024 elements | 121.9 | 70.4 | 1.73× faster |
| around.decimals | 1,024 elements | 1,934.6 | 1,116.5 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 250.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,104.5 | 5,250.0 | 1.73× faster |
| round.decimals | 1,024 elements | 1,940.2 | 1,116.9 | 1.74× faster |
| trunc | 1,024 elements | 405.8 | 233.3 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| logical not | 1,024 elements | 631.4 | 359.5 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 520.5 | 1.76× faster |
| trunc | 3 elements | 237.1 | 134.2 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 446.8 | 252.5 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,708.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,583.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 245.9 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 245.9 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Array method: flatten | 3 elements | 175.9 | 98.4 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,583.5 | 1.79× faster |
| cos | 1,024 elements | 2,849.3 | 1,591.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 322.9 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,208.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 435.5 | 241.7 | 1.80× faster |
| add | 1,024 elements | 458.2 | 254.2 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 373.0 | 206.3 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 731.3 | 404.1 | 1.81× faster |
| concatenate | 1,024 elements | 677.5 | 373.8 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 375.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.4 | 141.6 | 1.82× faster |
| multiply | 1,024 elements | 457.5 | 250.1 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,141.3 | 1,716.4 | 1.83× faster |
| subtract | 1,024 elements | 457.0 | 249.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Array method: copy | 3 elements | 170.2 | 92.8 | 1.83× faster |
| sin | 1,024 elements | 2,770.0 | 1,510.0 | 1.83× faster |
| isfinite | 1,024 elements | 376.2 | 203.1 | 1.85× faster |
| fmax | 1,024 elements | 506.0 | 272.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,167.0 | 1.86× faster |
| fmin | 1,024 elements | 506.3 | 272.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,208.0 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 441.6 | 1.87× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.3 | 245.1 | 1.87× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,000.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,542.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.3 | 162.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 183.4 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 375.0 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 614.6 | 325.0 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 5,458.5 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| operator.right shift | 1,024 elements | 503.3 | 265.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 166.7 | 1.90× faster |
| integer multiply | 1,024 elements, int64 | 722.9 | 380.2 | 1.90× faster |
| right shift | 1,024 elements | 492.4 | 258.2 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,554.2 | 814.6 | 1.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 5,041.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,375.0 | 1.91× faster |
| rint | 1,024 elements | 400.6 | 209.4 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| fromiter | 3 elements | 344.8 | 179.4 | 1.92× faster |
| Output reuse: square | 8 × 3, float64 | 256.3 | 133.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.2 | 1.92× faster |
| atleast 2d | 1,024 elements | 303.7 | 157.7 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| fmin.different | 1,024 elements | 482.1 | 249.8 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,375.0 | 1.93× faster |
| mod | 3 elements | 276.4 | 143.1 | 1.93× faster |
| square | 1,024 elements | 406.9 | 210.6 | 1.93× faster |
| operator.left shift | 1,024 elements | 473.8 | 244.8 | 1.94× faster |
| remainder | 3 elements | 276.7 | 142.9 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,498.5 | 1,803.3 | 1.94× faster |
| atleast 2d | 3 elements | 306.7 | 157.9 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 291.6 | 1.94× faster |
| arange | 1,024 elements | 425.6 | 218.9 | 1.94× faster |
| bitwise xor | 1,024 elements | 449.2 | 231.0 | 1.94× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 154.2 | 1.95× faster |
| left shift | 1,024 elements | 462.2 | 237.4 | 1.95× faster |
| bitwise or | 1,024 elements | 449.8 | 230.9 | 1.95× faster |
| integer operator.multiply | 1,024 elements, int64 | 725.9 | 372.5 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.2 | 431.7 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,410.4 | 1.95× faster |
| bitwise and | 1,024 elements | 450.8 | 230.6 | 1.95× faster |
| bincount | 3 elements | 235.2 | 120.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,125.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,233.1 | 1,646.0 | 1.96× faster |
| sqrt out | 8 elements | 245.9 | 125.0 | 1.97× faster |
| size | 3 elements | 145.0 | 73.7 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| size | 1,024 elements | 144.8 | 73.5 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 6,000.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,770.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,791.5 | 1.98× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 200.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,041.0 | 1.98× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 225.0 | 1.98× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.1 | 266.7 | 1.98× faster |
| integer abs | 1,024 elements, int64 | 399.9 | 201.5 | 1.98× faster |
| empty like | 3 elements | 178.5 | 89.6 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 6,375.0 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.9 | 231.7 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| arccos | 1,024 elements | 4,196.4 | 2,095.4 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,245.9 | 3,114.6 | 2.01× faster |
| integer equal | 1,024 elements, int64 | 430.3 | 214.4 | 2.01× faster |
| integer less | 1,024 elements, int64 | 430.7 | 214.5 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 430.8 | 214.5 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.6 | 231.7 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,195.8 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 433.3 | 214.4 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 433.5 | 214.4 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 399.7 | 197.6 | 2.02× faster |
| copy | 1,024 elements | 444.4 | 219.4 | 2.03× faster |
| arcsinh | 3 elements | 252.5 | 124.2 | 2.03× faster |
| fmin | 3 elements | 267.1 | 131.3 | 2.03× faster |
| negative | 1,024 elements | 404.9 | 199.0 | 2.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 6,542.0 | 2.04× faster |
| fmax | 3 elements | 267.5 | 131.2 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,083.0 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 204.2 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 204.2 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.9 | 279.2 | 2.04× faster |
| operator.xor | 1,024 elements | 464.4 | 227.1 | 2.04× faster |
| fabs | 3 elements | 236.9 | 115.8 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 266.7 | 2.05× faster |
| integer positive | 1,024 elements, int64 | 399.0 | 194.8 | 2.05× faster |
| signbit | 1,024 elements | 348.5 | 169.8 | 2.05× faster |
| integer not equal | 1,024 elements, int64 | 440.9 | 214.8 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,625.2 | 789.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,627.3 | 789.2 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.8 | 2,829.2 | 2.07× faster |
| arctan | 1,024 elements | 3,982.3 | 1,926.0 | 2.07× faster |
| sin out | 512 elements | 1,770.8 | 856.2 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 5,833.5 | 2.07× faster |
| divmod | 1,024 elements | 5,211.6 | 2,514.6 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,643.7 | 2.07× faster |
| integer absolute | 1,024 elements, int64 | 405.2 | 195.4 | 2.07× faster |
| power | 1,024 elements | 7,697.9 | 3,697.2 | 2.08× faster |
| pow | 1,024 elements | 7,699.0 | 3,696.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer operator.less | 1,024 elements, int64 | 444.5 | 213.0 | 2.09× faster |
| abs | 1,024 elements | 411.2 | 196.7 | 2.09× faster |
| integer operator.equal | 1,024 elements, int64 | 445.2 | 212.9 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.9 | 213.0 | 2.09× faster |
| integer add | 1,024 elements, int64 | 448.6 | 214.1 | 2.10× faster |
| reshape | 1,024 elements | 411.9 | 196.5 | 2.10× faster |
| arcsin | 3 elements | 241.5 | 115.2 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer operator.greater | 1,024 elements, int64 | 448.4 | 213.5 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 2,870.7 | 1,365.7 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.8 | 109.3 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.6 | 213.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 395.5 | 2.11× faster |
| integer operator.add | 1,024 elements, int64 | 464.7 | 220.3 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| frombuffer | 3 elements | 159.8 | 75.6 | 2.11× faster |
| frombuffer | 1,024 elements | 159.8 | 75.4 | 2.12× faster |
| absolute | 1,024 elements | 417.0 | 196.7 | 2.12× faster |
| deg2rad | 3 elements | 229.6 | 108.2 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| radians | 3 elements | 229.2 | 107.9 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 602.1 | 283.3 | 2.13× faster |
| integer add | 3 elements, int64 | 254.3 | 119.6 | 2.13× faster |
| arctan2 | 1,024 elements | 6,923.9 | 3,253.9 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 959.0 | 2.13× faster |
| logical xor | 3 elements | 258.4 | 121.2 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,709.0 | 2,208.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,854.2 | 7,904.2 | 2.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.0 | 213.2 | 2.13× faster |
| rint | 3 elements | 231.0 | 108.1 | 2.14× faster |
| integer minimum | 1,024 elements, int64 | 506.6 | 237.0 | 2.14× faster |
| integer maximum | 1,024 elements, int64 | 506.2 | 236.5 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 6,333.5 | 2.14× faster |
| ceil | 1,024 elements | 404.5 | 188.8 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,229.2 | 1,972.9 | 2.14× faster |
| Array method: astype | 3 elements | 214.0 | 99.6 | 2.15× faster |
| log1p | 3 elements | 241.0 | 111.9 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,604.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,541.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,584.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 270.5 | 2.16× faster |
| bitwise not | 1,024 elements | 402.2 | 186.2 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,810.4 | 837.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 4,375.0 | 2.16× faster |
| floor divide | 3 elements | 275.4 | 127.3 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 279.1 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.5 | 4,542.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 758.3 | 350.0 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 416.2 | 192.1 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 417.1 | 192.4 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.5 | 5,292.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.2 | 279.2 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 959.0 | 2.17× faster |
| logical or | 3 elements | 261.5 | 120.3 | 2.17× faster |
| invert | 1,024 elements | 405.1 | 186.3 | 2.17× faster |
| square | 3 elements | 236.5 | 108.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 3,058.3 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.5 | 2.18× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 114.6 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,354.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,584.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| Array method: max | 1,024 elements | 466.7 | 213.7 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 791.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,334.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,584.0 | 5,292.0 | 2.19× faster |
| sign | 1,024 elements | 977.3 | 446.4 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 333.0 | 2.19× faster |
| bitwise invert | 1,024 elements | 408.4 | 186.2 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.7 | 192.2 | 2.19× faster |
| log2 | 3 elements | 238.7 | 108.7 | 2.20× faster |
| Output reuse: abs | 8 × 3, float64 | 256.3 | 116.7 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| Array method: min | 1,024 elements | 467.3 | 211.8 | 2.21× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.3 | 241.7 | 2.21× faster |
| log1p | 1,024 elements | 4,582.5 | 2,074.8 | 2.21× faster |
| arctan | 3 elements | 241.7 | 109.4 | 2.21× faster |
| log | 3 elements | 239.0 | 108.1 | 2.21× faster |
| expm1 | 3 elements | 240.4 | 108.7 | 2.21× faster |
| log10 | 3 elements | 239.2 | 108.1 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| integer subtract | 3 elements, int64 | 252.4 | 114.0 | 2.21× faster |
| exp | 3 elements | 236.7 | 106.9 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| integer multiply | 3 elements, int64 | 253.8 | 114.6 | 2.21× faster |
| concatenate | 3 elements | 383.1 | 172.9 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,333.0 | 2.22× faster |
| floor | 1,024 elements | 416.1 | 187.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,041.5 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 452.0 | 2.22× faster |
| sinh | 3 elements | 241.9 | 108.5 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 179.2 | 2.23× faster |
| true divide | 3 elements | 252.1 | 112.9 | 2.23× faster |
| random.rand | 1,024 elements | 3,762.5 | 1,682.7 | 2.24× faster |
| fmin.different | 3 elements | 243.1 | 108.7 | 2.24× faster |
| copysign | 3 elements | 258.1 | 115.4 | 2.24× faster |
| divide | 3 elements | 252.4 | 112.8 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.8 | 127.7 | 2.24× faster |
| tan | 1,024 elements | 3,559.6 | 1,590.0 | 2.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 914.6 | 408.3 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.2 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,054.8 | 467.8 | 2.25× faster |
| Output reuse: var | 512 × 3, float64 | 12,970.8 | 5,747.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,292.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,812.5 | 5,229.5 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,125.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,083.0 | 2.26× faster |
| degrees | 3 elements | 230.1 | 101.5 | 2.27× faster |
| logical and | 1,024 elements | 1,054.9 | 465.1 | 2.27× faster |
| empty like | 1,024 elements | 205.6 | 90.6 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,833.0 | 5,209.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.5 | 114.6 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,479.5 | 5,042.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 375.0 | 2.28× faster |
| shape | 3 elements | 135.4 | 59.0 | 2.29× faster |
| shape | 1,024 elements | 135.0 | 58.8 | 2.30× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,252.1 | 8,818.8 | 2.30× faster |
| integer power | 3 elements, int64 | 253.8 | 110.4 | 2.30× faster |
| rad2deg | 3 elements | 228.7 | 99.4 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,812.5 | 5,125.0 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 416.0 | 180.2 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 5,125.0 | 2.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,601.6 | 692.9 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,238.9 | 966.3 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,792.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 253.8 | 109.1 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.0 | 4,916.0 | 2.33× faster |
| signbit | 3 elements | 226.9 | 97.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 125.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,589.8 | 681.6 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 1,187.5 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,589.1 | 680.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,450.0 | 5,754.1 | 2.34× faster |
| vstack | 1,024 elements | 1,454.4 | 621.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,521.0 | 4,916.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,208.0 | 2.35× faster |
| copy | 3 elements | 281.0 | 119.8 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,791.5 | 2.35× faster |
| integer divmod | 1,024 elements, int64 | 2,227.6 | 947.9 | 2.35× faster |
| interp.periodic | 1,024 elements | 21,668.5 | 9,209.2 | 2.35× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| operator.floordiv | 1,024 elements | 1,613.6 | 684.6 | 2.36× faster |
| operator.divmod | 3 elements | 612.8 | 259.9 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,039.6 | 5,512.5 | 2.37× faster |
| isnan | 3 elements | 234.2 | 99.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.5 | 3,833.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 334.0 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,145.8 | 5,539.6 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 269.7 | 113.5 | 2.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,189.6 | 5,550.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,792.0 | 4,958.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.0 | 3,812.5 | 2.38× faster |
| isfinite | 3 elements | 235.6 | 98.8 | 2.38× faster |
| arctan2 | 3 elements | 268.2 | 112.4 | 2.39× faster |
| reshape | 3 elements | 416.3 | 174.4 | 2.39× faster |
| isinf | 3 elements | 236.9 | 99.2 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,601.1 | 670.3 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 245.8 | 2.41× faster |
| integer divmod | 3 elements, int64 | 599.0 | 248.5 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,266.6 | 525.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,750.0 | 3,625.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 708.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 4,729.5 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.0 | 4,895.5 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,771.0 | 3,625.0 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,398.0 | 577.1 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.0 | 4,729.5 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 262.4 | 108.2 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| left shift | 3 elements | 254.7 | 104.9 | 2.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 292.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,458.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.5 | 2.43× faster |
| normalize | 1,024 elements | 1,468.4 | 604.1 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,622.9 | 5,600.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 5,417.0 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| squared distance | 1,024 elements | 973.7 | 398.9 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,583.3 | 5,562.5 | 2.44× faster |
| right shift | 3 elements | 255.2 | 104.5 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 916.0 | 375.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 708.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 264.6 | 108.3 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,516.7 | 5,516.7 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 833.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,252.1 | 916.7 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,583.0 | 1,458.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 812.5 | 2.46× faster |
| Arguments: interp period | 512 elements | 9,354.2 | 3,791.6 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,729.5 | 1,917.0 | 2.47× faster |
| transpose | 16 × 64 | 238.1 | 96.3 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 253.7 | 102.6 | 2.47× faster |
| unravel index | 3 elements | 467.5 | 189.0 | 2.47× faster |
| transpose | 1 × 3 | 238.7 | 96.5 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 270.2 | 109.1 | 2.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 104.1 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 104.1 | 2.48× faster |
| count nonzero | 3 elements | 167.1 | 67.1 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 416.5 | 167.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| Output reuse: clip | 512 × 3, float64 | 2,227.0 | 891.7 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| tan | 3 elements | 235.2 | 93.8 | 2.51× faster |
| sin | 3 elements | 234.5 | 93.5 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,925.0 | 2,760.4 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,875.0 | 2.51× faster |
| copysign | 1,024 elements | 702.1 | 279.6 | 2.51× faster |
| arccos | 3 elements | 236.0 | 93.9 | 2.51× faster |
| column stack | 1,024 elements | 1,834.4 | 729.2 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 265.5 | 105.4 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,441.7 | 570.8 | 2.53× faster |
| integer maximum | 3 elements, int64 | 253.8 | 100.3 | 2.53× faster |
| integer remainder | 3 elements, int64 | 254.1 | 100.4 | 2.53× faster |
| integer mod | 3 elements, int64 | 254.0 | 100.3 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 312.5 | 2.53× faster |
| unique: return counts | 512 elements | 7,545.8 | 2,975.0 | 2.54× faster |
| hypot | 3 elements | 259.3 | 102.2 | 2.54× faster |
| logical not | 3 elements | 233.2 | 91.9 | 2.54× faster |
| integer negative | 3 elements, int64 | 227.1 | 89.4 | 2.54× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.8 | 95.8 | 2.54× faster |
| integer minimum | 3 elements, int64 | 254.3 | 99.9 | 2.55× faster |
| cos | 3 elements | 236.9 | 93.0 | 2.55× faster |
| 3D vector component-wise division | pre-existing rows | 263.7 | 103.4 | 2.55× faster |
| integer positive | 3 elements, int64 | 229.2 | 89.7 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| logical and | 3 elements | 261.0 | 102.0 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 256.3 | 100.0 | 2.56× faster |
| nonzero | 3 elements | 339.8 | 132.3 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 4,104.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| bitwise xor | 3 elements | 256.0 | 98.8 | 2.59× faster |
| bitwise and | 3 elements | 255.4 | 98.5 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 264.1 | 101.8 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 420.8 | 2.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 229.1 | 2.60× faster |
| integer absolute | 3 elements, int64 | 230.8 | 88.6 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,541.5 | 4,041.5 | 2.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 652.1 | 250.0 | 2.61× faster |
| sign | 3 elements | 237.0 | 90.8 | 2.61× faster |
| integer abs | 3 elements, int64 | 230.8 | 88.4 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,770.5 | 2.61× faster |
| bitwise or | 3 elements | 257.2 | 98.4 | 2.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| positive | 3 elements | 233.1 | 88.8 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.5 | 3,458.0 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.9 | 264.6 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| invert | 3 elements | 234.1 | 89.0 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.1 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 916.0 | 2.64× faster |
| operator.right shift | 3 elements | 269.1 | 102.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.0 | 2.64× faster |
| isscalar | 1,024 elements | 467.9 | 177.3 | 2.64× faster |
| isscalar | 3 elements | 468.5 | 177.3 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,750.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,250.0 | 3,875.0 | 2.65× faster |
| bitwise invert | 3 elements | 233.6 | 88.3 | 2.65× faster |
| linalg.norm | 1,024 elements | 820.8 | 310.1 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| bitwise not | 3 elements | 233.6 | 88.2 | 2.65× faster |
| sqrt | 3 elements | 226.5 | 85.5 | 2.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 250.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,187.5 | 3,834.0 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,104.5 | 792.0 | 2.66× faster |
| count nonzero | 1,024 elements | 512.1 | 192.3 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,104.5 | 3,417.0 | 2.66× faster |
| integer less | 3 elements, int64 | 255.3 | 95.8 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,666.0 | 5,125.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,506.0 | 1,689.8 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,270.8 | 1,975.0 | 2.67× faster |
| integer not equal | 3 elements, int64 | 255.1 | 95.5 | 2.67× faster |
| maximum | 3 elements | 261.7 | 97.9 | 2.67× faster |
| searchsorted | 1,024 elements | 8,115.0 | 3,034.2 | 2.67× faster |
| unravel index | 1,024 elements | 1,895.2 | 708.1 | 2.68× faster |
| integer equal | 3 elements, int64 | 254.4 | 95.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.5 | 3,250.0 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 979.5 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 256.9 | 95.8 | 2.68× faster |
| minimum | 3 elements | 261.2 | 97.4 | 2.68× faster |
| integer less equal | 3 elements, int64 | 256.3 | 95.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 791.0 | 2.69× faster |
| integer greater | 3 elements, int64 | 256.2 | 95.2 | 2.69× faster |
| integer power | 1,024 elements, int64 | 1,813.3 | 673.5 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 137.5 | 2.70× faster |
| integer remainder | 1,024 elements, int64 | 1,831.4 | 678.7 | 2.70× faster |
| integer pow | 1,024 elements, int64 | 1,813.9 | 671.9 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,825.1 | 673.4 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,831.4 | 675.3 | 2.71× faster |
| operator.left shift | 3 elements | 271.5 | 100.1 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,045.8 | 4,425.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 3,208.0 | 2.73× faster |
| round.decimals | 3 elements | 1,399.4 | 512.9 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,475.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 570.2 | 208.9 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,854.5 | 4,334.0 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,702.0 | 620.8 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 167.0 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,845.7 | 671.5 | 2.75× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.5 | 833.0 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 166.5 | 2.75× faster |
| arange | 3 elements | 257.6 | 93.5 | 2.76× faster |
| diag | 32 elements | 917.1 | 332.7 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,667.0 | 4,958.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 616.7 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,292.0 | 2.76× faster |
| Output reuse: maximum | 512 × 3, float64 | 977.1 | 354.2 | 2.76× faster |
| not equal | 3 elements | 262.4 | 95.1 | 2.76× faster |
| greater equal | 3 elements | 264.6 | 95.8 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 95.3 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,708.5 | 4,958.0 | 2.76× faster |
| equal | 3 elements | 263.7 | 95.1 | 2.77× faster |
| less | 3 elements | 264.9 | 95.4 | 2.78× faster |
| less equal | 3 elements | 264.2 | 95.1 | 2.78× faster |
| column stack | 3 elements | 1,046.9 | 376.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,792.0 | 2.78× faster |
| greater | 3 elements | 263.8 | 94.7 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 792.0 | 2.79× faster |
| operator.floordiv | 3 elements | 271.6 | 97.2 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 583.0 | 208.5 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 885.4 | 316.6 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 833.0 | 2.80× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,106.3 | 2,887.5 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 269.1 | 95.8 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 270.0 | 96.1 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 269.2 | 95.8 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,750.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 271.3 | 96.3 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 916.5 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.0 | 2.82× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.6 | 95.6 | 2.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.3 | 95.8 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 270.3 | 95.8 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 270.3 | 95.8 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| vstack | 3 elements | 1,132.7 | 400.8 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 236.3 | 83.6 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 234.5 | 82.9 | 2.83× faster |
| Array method: astype | 1,024 elements | 651.3 | 230.2 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,229.5 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| negative | 3 elements | 233.7 | 82.5 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| power | 3 elements | 280.3 | 98.9 | 2.83× faster |
| pow | 3 elements | 280.4 | 98.9 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| ix  | 1,024 elements | 1,305.7 | 460.4 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 993.7 | 350.0 | 2.84× faster |
| floor | 3 elements | 233.9 | 82.2 | 2.85× faster |
| diagonal | 32 × 32 | 408.5 | 143.5 | 2.85× faster |
| absolute | 3 elements | 236.0 | 82.9 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,625.0 | 570.8 | 2.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 495.9 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 270.5 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 240.6 | 84.4 | 2.85× faster |
| abs | 3 elements | 235.8 | 82.7 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 733.4 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| diagonal | 1 × 3 | 409.8 | 143.5 | 2.86× faster |
| around.decimals | 3 elements | 1,426.0 | 499.2 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 917.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 291.0 | 2.86× faster |
| stack | 1,024 elements | 1,570.8 | 547.6 | 2.87× faster |
| operator.xor | 3 elements | 273.1 | 95.2 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| floor divide | 1,024 elements | 5,146.5 | 1,792.7 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 238.7 | 83.0 | 2.88× faster |
| bool | scalar 1,024 | 163.3 | 56.7 | 2.88× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.0 | 2.89× faster |
| Output reuse: divide | 8 × 3, float64 | 397.9 | 137.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| take | 1,024 elements | 2,896.0 | 1,000.0 | 2.90× faster |
| bool | scalar 3 | 163.3 | 56.3 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 229.5 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 245.4 | 84.4 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 227.1 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 354.2 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 247.2 | 84.7 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 275.0 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 270.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 312.5 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,179.2 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 241.1 | 82.1 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.8 | 320.9 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.6 | 616.7 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 427.0 | 2.95× faster |
| ix  | 3 elements | 1,302.6 | 441.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 833.0 | 2.95× faster |
| matmul | 1,024 elements | 656.3 | 222.3 | 2.95× faster |
| squeeze | 1 × 3 | 195.8 | 66.3 | 2.95× faster |
| dot | 1,024 elements | 504.9 | 170.8 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,491.7 | 504.1 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,458.0 | 4,542.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,096.5 | 1,719.8 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,416.5 | 4,520.5 | 2.97× faster |
| ceil | 3 elements | 233.8 | 78.6 | 2.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 875.0 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.2 | 81.9 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,687.5 | 4,583.5 | 2.99× faster |
| fliplr | 3 elements | 228.5 | 76.5 | 2.99× faster |
| fliplr | 1,024 elements | 228.7 | 76.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,104.0 | 4,375.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,062.5 | 4,354.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| Array method: max | 3 elements | 373.9 | 124.4 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,034.8 | 6,661.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 242.1 | 80.4 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,708.0 | 4,542.0 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.8 | 1,558.3 | 3.03× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.5 | 135.4 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,812.5 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,542.0 | 1,167.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| determinant | 32 × 32 | 4,839.4 | 1,588.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.0 | 750.0 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 260.5 | 3.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 260.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 750.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,500.0 | 3.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 716.7 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,437.5 | 4,375.0 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| linalg.det | 32 × 32 | 4,877.2 | 1,587.6 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,313.0 | 4,333.0 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.4 | 539.6 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| diff | 1,024 elements | 1,338.1 | 434.8 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,141.7 | 695.8 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 500.0 | 3.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 958.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.0 | 3.09× faster |
| add | 3 elements | 259.9 | 84.1 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 1,791.5 | 3.09× faster |
| Array method: min | 3 elements | 375.0 | 121.2 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 533.3 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 241.7 | 3.10× faster |
| in-place bitwise and | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| in-place left shift | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 792.0 | 3.10× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.3 | 308.3 | 3.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,687.5 | 542.0 | 3.11× faster |
| diag | 3 elements | 664.8 | 213.1 | 3.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,141.6 | 683.4 | 3.13× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.5 | 291.5 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 583.0 | 3.14× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 229.1 | 3.15× faster |
| flatnonzero | 3 elements | 581.7 | 184.8 | 3.15× faster |
| random.rand | 3 elements | 344.4 | 109.4 | 3.15× faster |
| distance | 1,024 elements | 1,299.5 | 412.7 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| Array method: prod | 3 elements | 436.3 | 138.3 | 3.15× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 312.5 | 3.16× faster |
| hstack | 1,024 elements | 1,147.3 | 363.0 | 3.16× faster |
| broadcast arrays | 1,024 elements | 758.7 | 240.0 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 975.0 | 308.3 | 3.16× faster |
| sort | 3 elements, non-monotonic | 521.9 | 165.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,108.3 | 350.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,276.3 | 718.3 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,487.5 | 2,362.5 | 3.17× faster |
| inner | 1,024 elements | 610.2 | 192.5 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,625.0 | 1,458.0 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.5 | 917.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 318.1 | 100.0 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,275.0 | 1,970.8 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 209.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| in-place right shift | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 970.9 | 304.2 | 3.19× faster |
| array equiv | 3 elements | 944.2 | 295.8 | 3.19× faster |
| not equal | 1,024 elements | 666.1 | 208.4 | 3.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,029.2 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.5 | 4,208.0 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 379.1 | 3.20× faster |
| frombuffer.offset | 3 elements | 319.2 | 99.8 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| eye | 32 × 32 | 984.2 | 307.3 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 917.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 208.0 | 3.20× faster |
| greater equal | 1,024 elements | 667.9 | 208.4 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,660.4 | 829.2 | 3.21× faster |
| less equal | 1,024 elements | 668.4 | 208.3 | 3.21× faster |
| logical xor | 1,024 elements | 968.2 | 301.7 | 3.21× faster |
| greater | 1,024 elements | 668.4 | 208.1 | 3.21× faster |
| equal | 1,024 elements | 668.9 | 208.2 | 3.21× faster |
| broadcast arrays | 3 elements | 772.3 | 240.2 | 3.22× faster |
| less | 1,024 elements | 670.0 | 208.2 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 958.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 917.0 | 3.23× faster |
| subtract | 3 elements | 257.3 | 79.7 | 3.23× faster |
| 2D vector negation | pre-existing rows | 244.4 | 75.5 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 875.0 | 3.24× faster |
| positive | 1,024 elements | 631.6 | 194.8 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,375.0 | 4,125.0 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 246.8 | 76.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,208.0 | 2,833.5 | 3.25× faster |
| multiply | 3 elements | 259.3 | 79.7 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.5 | 3.26× faster |
| squared length | 1,024 elements | 521.8 | 160.2 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,466.7 | 1,365.5 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.6 | 1,575.0 | 3.28× faster |
| moveaxis | 1 × 3 | 1,560.4 | 473.8 | 3.29× faster |
| moveaxis | 16 × 64 | 1,565.4 | 474.6 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,708.5 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,105.8 | 4,260.4 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.5 | 2,708.0 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.5 | 2,708.0 | 3.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 739.6 | 222.9 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,020.5 | 2,708.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| all | 1,024 elements | 1,448.5 | 434.5 | 3.33× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.6 | 379.2 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 3,917.0 | 3.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,291.5 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 583.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,147.9 | 341.6 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 654.2 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| int64 | scalar 3 | 190.0 | 56.3 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,395.9 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,183.3 | 350.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.5 | 541.5 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,125.0 | 3,875.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| array equiv | 1,024 elements | 1,387.1 | 407.7 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| int64 | scalar 1,024 | 190.0 | 55.8 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 208.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,566.7 | 3.41× faster |
| trace | 32 × 32 | 693.1 | 203.3 | 3.41× faster |
| rollaxis | 1 × 3 | 391.9 | 114.8 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 958.0 | 3.41× faster |
| rollaxis | 16 × 64 | 391.9 | 114.6 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| intp | scalar 3 | 189.4 | 55.2 | 3.43× faster |
| full | 1,024 elements | 629.8 | 183.5 | 3.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 275.0 | 3.44× faster |
| array equal | 3 elements | 776.3 | 225.0 | 3.45× faster |
| 3D vector addition | pre-existing rows | 275.9 | 79.9 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,937.5 | 2,875.0 | 3.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 458.0 | 3.46× faster |
| intp | scalar 1,024 | 190.2 | 55.0 | 3.46× faster |
| diff | 3 elements | 1,117.9 | 323.1 | 3.46× faster |
| operator.matmul | 1,024 elements | 667.7 | 192.9 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 541.5 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| logical or | 1,024 elements | 1,055.4 | 304.6 | 3.46× faster |
| vecdot | 1,024 elements | 628.7 | 180.8 | 3.48× faster |
| eye | 2 × 2 | 677.3 | 194.2 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,791.0 | 3.49× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 167.0 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,041.0 | 584.0 | 3.49× faster |
| 2D vector addition | pre-existing rows | 275.3 | 78.7 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,083.5 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 875.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.9 | 270.8 | 3.50× faster |
| Array method: prod | 1,024 elements | 1,744.2 | 497.5 | 3.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 283.4 | 3.51× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,521.0 | 1,000.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 917.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,167.0 | 1,750.0 | 3.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 875.0 | 3.52× faster |
| Output reuse: stack | 8 × 3, float64 | 1,545.9 | 437.5 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 422.6 | 119.2 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.0 | 1,750.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 187.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 562.5 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 520.5 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 583.0 | 3.57× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.5 | 1,271.0 | 3.57× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.2 | 76.4 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,813.0 | 1,625.0 | 3.58× faster |
| Array method: any | 3 elements | 721.2 | 201.3 | 3.58× faster |
| meshgrid | two 32-element vectors | 6,416.5 | 1,788.7 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,208.0 | 1,729.5 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.0 | 1,312.5 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,625.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.3 | 425.0 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 542.0 | 3.61× faster |
| full like | 1,024 elements | 730.6 | 202.1 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| where | 1,024 elements | 1,041.6 | 287.6 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| divmod | 3 elements | 609.9 | 168.2 | 3.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 112.5 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,895.8 | 6,581.3 | 3.63× faster |
| 3D vector subtraction | pre-existing rows | 277.1 | 76.3 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.5 | 1,583.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 791.0 | 3.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.2 | 241.7 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,179.1 | 1,972.9 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,937.5 | 6,570.9 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 709.0 | 3.64× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.2 | 74.9 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,191.7 | 1,970.9 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,666.5 | 2,375.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,666.5 | 2,375.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 170.8 | 3.66× faster |
| array equal | 1,024 elements | 1,236.5 | 337.5 | 3.66× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 458.3 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 498.0 | 3.66× faster |
| trace | 1 × 3 | 685.0 | 186.9 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.5 | 500.0 | 3.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 458.5 | 125.0 | 3.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.1 | 170.9 | 3.68× faster |
| 2D vector subtraction | pre-existing rows | 275.9 | 74.6 | 3.70× faster |
| Output reuse: amax | 512 × 3, float64 | 6,675.0 | 1,804.1 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 416.6 | 112.5 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,583.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,875.0 | 1,583.0 | 3.71× faster |
| take | 3 elements | 589.6 | 158.8 | 3.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,417.0 | 916.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,516.7 | 6,572.9 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,750.0 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.8 | 112.5 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,437.5 | 916.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,527.1 | 6,533.3 | 3.75× faster |
| identity | 32 × 32 | 1,215.4 | 323.7 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.0 | 1,750.0 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 916.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,458.5 | 916.0 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.5 | 458.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,209.0 | 584.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 709.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.5 | 1,541.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 916.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,541.5 | 1,458.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 791.0 | 208.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,500.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.7 | 132.6 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,562.5 | 1,458.5 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,521.0 | 1,708.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,131.3 | 6,575.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,417.0 | 3.82× faster |
| round | 1,024 elements | 764.9 | 199.7 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,917.0 | 1,542.0 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,041.5 | 2,875.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,562.5 | 1,708.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 812.5 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,283.4 | 6,572.9 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,454.1 | 1,416.7 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,454.2 | 1,416.7 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.5 | 1,417.0 | 3.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,062.5 | 792.0 | 3.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,771.0 | 458.0 | 3.87× faster |
| isneginf | 1,024 elements | 1,124.4 | 290.4 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,420.9 | 6,560.5 | 3.87× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,291.5 | 333.0 | 3.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 212.5 | 3.88× faster |
| stack | 3 elements | 1,244.5 | 320.5 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,729.5 | 2,500.0 | 3.89× faster |
| ones | 1,024 elements | 705.2 | 181.2 | 3.89× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 827.1 | 212.5 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.3 | 134.5 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 287.5 | 3.90× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.4 | 989.5 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,589.5 | 6,556.2 | 3.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 404.1 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.2 | 134.1 | 3.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.0 | 116.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| expand dims | 1,024 elements | 912.9 | 232.9 | 3.92× faster |
| expand dims | 3 elements | 908.1 | 231.3 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.5 | 134.2 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 245.8 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 708.0 | 3.94× faster |
| ravel multi index | 3 elements | 598.8 | 151.7 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| around | 1,024 elements | 797.3 | 201.5 | 3.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,145.5 | 542.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,539.6 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.5 | 1,458.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.0 | 133.3 | 3.98× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 875.0 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 527.2 | 131.5 | 4.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 412.5 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.4 | 131.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 834.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,292.0 | 1,562.5 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.9 | 135.8 | 4.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.4 | 135.8 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.6 | 129.5 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 549.2 | 135.7 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,542.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,541.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,541.5 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.5 | 750.0 | 4.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,639.6 | 404.1 | 4.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,020.5 | 4.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.9 | 237.5 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 834.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,812.0 | 1,416.0 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 191.7 | 4.11× faster |
| broadcast shapes | 1,024 elements | 767.9 | 186.7 | 4.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.0 | 2,041.5 | 4.12× faster |
| integer divide | 3 elements, int64 | 530.8 | 128.7 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.2 | 132.5 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 687.5 | 166.0 | 4.14× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| fromiter | 1,024 elements | 11,791.0 | 2,835.0 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.1 | 131.5 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 250.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.7 | 112.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 500.0 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,027.1 | 485.4 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 550.5 | 131.8 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.4 | 122.8 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| argmax | 1,024 elements | 1,305.4 | 311.9 | 4.19× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| broadcast shapes | 3 elements | 781.9 | 186.7 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,639.6 | 4,688.5 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 191.7 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 834.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 543.4 | 128.7 | 4.22× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,391.7 | 329.1 | 4.23× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 800.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| Output reuse: less | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,187.5 | 1,458.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,135.4 | 266.7 | 4.26× faster |
| cumsum | 1,024 elements | 4,457.3 | 1,045.2 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 312.5 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,258.3 | 762.5 | 4.27× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 152.1 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| ptp | 1,024 elements | 1,518.3 | 354.6 | 4.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,245.8 | 756.2 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.1 | 125.1 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| interp.unordered | 3 elements | 495.2 | 115.2 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 625.0 | 4.30× faster |
| Array method: sum | 3 elements | 379.9 | 88.3 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,147.9 | 266.7 | 4.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 542.0 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 19,863.7 | 4,612.2 | 4.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.5 | 834.0 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,250.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| bincount | 1,024 elements | 1,549.0 | 356.9 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 604.5 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,029.1 | 466.7 | 4.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,437.5 | 1,250.0 | 4.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.0 | 2,541.0 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 291.0 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.5 | 291.0 | 4.37× faster |
| identity | 2 × 2 | 909.0 | 208.1 | 4.37× faster |
| interp | 3 elements | 495.2 | 113.3 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| array split | 1,024 elements | 3,537.1 | 807.3 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 542.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| Array method: mean | 1,024 elements | 1,368.3 | 312.1 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 536.8 | 122.4 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 2,167.0 | 4.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.4 | 183.4 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,197.9 | 950.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,187.5 | 2,500.0 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 604.5 | 4.48× faster |
| split | 1,024 elements | 3,856.5 | 859.8 | 4.49× faster |
| meshgrid | two 3-element vectors | 5,909.4 | 1,316.9 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 291.5 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,966.6 | 1,095.8 | 4.53× faster |
| broadcast to | 1,024 elements | 1,376.9 | 302.9 | 4.55× faster |
| array split | 3 elements | 3,045.4 | 669.4 | 4.55× faster |
| broadcast to | 3 elements | 1,379.0 | 302.9 | 4.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| indices | 32 × 32 | 2,033.3 | 444.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.5 | 291.0 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 458.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D vector addition | existing row, tuple as right operand | 451.3 | 97.9 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.5 | 167.0 | 4.61× faster |
| prod | 1,024 elements | 2,160.8 | 468.3 | 4.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 604.5 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,312.5 | 500.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 584.0 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.2 | 97.4 | 4.64× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 875.0 | 4.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.2 | 458.4 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 456.1 | 98.0 | 4.65× faster |
| ones like | 1,024 elements | 853.3 | 183.1 | 4.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 791.0 | 4.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 625.0 | 4.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 750.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| split | 3 elements | 3,370.2 | 721.9 | 4.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,037.5 | 4.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 875.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,270.5 | 270.5 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 416.0 | 4.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,343.8 | 285.5 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,081.3 | 441.7 | 4.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,124.5 | 875.0 | 4.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,572.9 | 545.8 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.6 | 93.0 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.2 | 95.1 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| full | 3 elements | 473.8 | 100.2 | 4.73× faster |
| 2D vector addition | existing row, tuple as left operand | 453.5 | 95.9 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 625.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 395.5 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.2 | 475.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 583.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,864.6 | 1,441.7 | 4.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 958.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 625.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 541.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,396.0 | 292.0 | 4.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 917.0 | 4.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 917.0 | 4.79× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,558.3 | 325.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| where | 3 elements | 519.0 | 108.2 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 453.3 | 94.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| full like | 3 elements | 574.8 | 119.6 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,793.8 | 6,818.8 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 667.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,604.0 | 333.0 | 4.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.0 | 2,167.0 | 4.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 625.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 3D vector addition | existing row, tuple as right operand | 474.5 | 97.9 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.5 | 875.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 625.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 667.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.3 | 97.1 | 4.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 708.0 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 187.5 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.8 | 94.6 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.3 | 97.2 | 4.90× faster |
| flatnonzero | 1,024 elements | 2,639.8 | 537.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| nonzero | 1,024 elements | 2,393.3 | 486.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.5 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 616.6 | 125.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,438.0 | 291.5 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 477.0 | 96.6 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.1 | 89.3 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 583.3 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 845.9 | 170.8 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,891.7 | 583.3 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 480.9 | 96.8 | 4.97× faster |
| sum | 1,024 elements | 1,048.1 | 210.7 | 4.97× faster |
| repeat | 3 elements | 564.2 | 113.3 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 479.0 | 96.1 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 937.5 | 187.5 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 843.7 | 168.7 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,354.5 | 270.5 | 5.01× faster |
| matmul | 3 elements | 536.3 | 107.1 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| zeros like | 1,024 elements | 833.2 | 166.2 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,448.8 | 1,085.0 | 5.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 583.0 | 5.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 875.0 | 5.05× faster |
| mod | 1,024 elements | 5,234.8 | 1,036.1 | 5.05× faster |
| vecdot | 3 elements | 477.9 | 94.4 | 5.06× faster |
| remainder | 1,024 elements | 5,250.5 | 1,037.0 | 5.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 604.5 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,725.0 | 5,858.3 | 5.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,666.5 | 917.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 1,937.5 | 5.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.0 | 584.0 | 5.10× faster |
| Output reuse: stack | 512 × 3, float64 | 6,141.7 | 1,202.1 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.5 | 895.5 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.0 | 91.0 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,868.8 | 558.4 | 5.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.9 | 150.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,635.5 | 316.7 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,291.5 | 250.0 | 5.17× faster |
| amax | 1,024 elements | 913.4 | 176.7 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 437.5 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 584.0 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 862.5 | 5.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 562.5 | 5.19× faster |
| amin | 1,024 elements | 914.4 | 176.2 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 493.1 | 95.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,896.0 | 750.0 | 5.19× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,820.8 | 350.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,396.0 | 458.5 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,312.5 | 5,797.9 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 458.0 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 541.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.0 | 1,833.0 | 5.24× faster |
| clip | 1,024 elements | 1,878.5 | 356.4 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 458.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 542.0 | 5.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.5 | 125.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,514.6 | 283.3 | 5.35× faster |
| 2D vector cross product | pre-existing rows | 306.2 | 57.2 | 5.35× faster |
| Array method: all | 3 elements | 639.6 | 119.3 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,875.0 | 5.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 500.0 | 5.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 458.0 | 5.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 792.0 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 625.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| random.randint | 1,024 elements | 8,453.8 | 1,530.6 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 542.0 | 5.54× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 137.5 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.0 | 275.0 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,525.0 | 275.0 | 5.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,383.3 | 429.2 | 5.55× faster |
| interp.unordered | 1,024 elements | 51,956.3 | 9,349.0 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,613.1 | 650.0 | 5.56× faster |
| Array method: any | 1,024 elements | 1,120.4 | 201.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 416.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 708.0 | 5.62× faster |
| linspace: dtype=float64 | 512 samples | 3,029.2 | 537.5 | 5.64× faster |
| radians | 1,024 elements | 1,269.9 | 225.1 | 5.64× faster |
| rad2deg | 1,024 elements | 1,270.1 | 224.8 | 5.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| degrees | 1,024 elements | 1,271.6 | 224.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 270.5 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,825.0 | 495.8 | 5.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 541.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,391.6 | 768.8 | 5.71× faster |
| deg2rad | 1,024 elements | 1,271.6 | 221.7 | 5.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,062.5 | 708.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,395.5 | 416.0 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,834.0 | 5.77× faster |
| tile | 1,024 elements | 1,864.4 | 322.9 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 417.0 | 5.79× faster |
| Output reuse: amin | 512 × 3, float64 | 6,672.9 | 1,150.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 250.0 | 5.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,093.8 | 1,214.6 | 5.84× faster |
| Output reuse: sum | 8 × 3, float64 | 1,168.7 | 200.0 | 5.84× faster |
| fabs | 1,024 elements | 1,286.9 | 220.2 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 541.5 | 5.85× faster |
| argwhere | 1,024 elements | 3,743.2 | 638.7 | 5.86× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,197.9 | 204.1 | 5.87× faster |
| argmax | 3 elements | 616.5 | 105.0 | 5.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 417.0 | 5.90× faster |
| argmin | 3 elements | 615.6 | 104.2 | 5.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 500.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 583.5 | 5.93× faster |
| Array method: mean | 3 elements | 1,175.6 | 198.3 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 667.0 | 5.93× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,158.3 | 362.5 | 5.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 295.8 | 5.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,841.6 | 1,304.2 | 6.01× faster |
| searchsorted | 3 elements | 573.3 | 95.0 | 6.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,218.7 | 366.7 | 6.05× faster |
| inner | 3 elements | 468.1 | 77.3 | 6.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,529.2 | 416.7 | 6.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| operator.matmul | 3 elements | 517.5 | 85.0 | 6.09× faster |
| unique: return index | 512 elements | 13,662.5 | 2,241.7 | 6.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 416.0 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.2 | 270.8 | 6.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 562.5 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 154.2 | 6.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 287.5 | 6.14× faster |
| hstack | 3 elements | 839.0 | 135.6 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 458.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 417.0 | 6.25× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.6 | 162.5 | 6.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 229.5 | 6.26× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,437.5 | 387.5 | 6.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,347.9 | 529.2 | 6.33× faster |
| around | 3 elements | 626.5 | 99.0 | 6.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,112.5 | 175.0 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.8 | 179.2 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 416.5 | 6.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,348.0 | 6.44× faster |
| argsort | 3 elements, non-monotonic | 731.7 | 113.5 | 6.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 625.0 | 6.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| mean | 1,024 elements | 1,573.8 | 243.1 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.4 | 858.3 | 6.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| linspace: dtype=int64 | 512 samples | 3,791.7 | 579.2 | 6.55× faster |
| unique: return index | 8 elements | 2,595.8 | 395.9 | 6.56× faster |
| round | 3 elements | 584.3 | 89.1 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 362.7 | 55.3 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 416.0 | 6.56× faster |
| dot | 3 elements | 362.6 | 55.2 | 6.57× faster |
| ones | 3 elements | 540.8 | 82.1 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 787.5 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 458.0 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 362.6 | 54.5 | 6.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,248.0 | 187.5 | 6.66× faster |
| Output reuse: logical xor | 8 × 3, float64 | 916.7 | 137.5 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 458.5 | 6.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| Output reuse: logical or | 8 × 3, float64 | 929.2 | 137.5 | 6.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 170.8 | 6.81× faster |
| diagflat | 32 elements | 2,531.7 | 371.7 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,500.0 | 658.3 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,243.8 | 2,941.7 | 6.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,516.6 | 1,810.4 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 500.0 | 6.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,168.7 | 168.7 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 292.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| ones like | 3 elements | 690.4 | 98.5 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 729.5 | 7.03× faster |
| Output reuse: amin | 8 × 3, float64 | 1,245.9 | 177.0 | 7.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,314.5 | 1,745.8 | 7.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,314.6 | 1,741.7 | 7.07× faster |
| 3D vector squared length | pre-existing rows | 380.6 | 53.7 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.5 | 7.09× faster |
| squared length | 3 elements | 380.2 | 53.6 | 7.09× faster |
| isclose | 1,024 elements | 9,698.5 | 1,363.5 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.4 | 302.0 | 7.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,667.0 | 792.0 | 7.16× faster |
| 2D vector squared length | pre-existing rows | 380.7 | 53.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,708.5 | 792.0 | 7.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| linspace: dtype=bool | 512 samples | 3,404.2 | 470.9 | 7.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 1,625.0 | 7.23× faster |
| argmin | 1,024 elements | 1,304.4 | 180.2 | 7.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 479.5 | 7.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,498.0 | 341.7 | 7.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,456.3 | 333.4 | 7.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 479.5 | 7.39× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,510.4 | 204.1 | 7.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,170.8 | 6,768.7 | 7.41× faster |
| allclose | 1,024 elements | 10,659.2 | 1,425.2 | 7.48× faster |
| linspace: dtype=float64 | 8 samples | 2,606.2 | 345.8 | 7.54× faster |
| ptp | 3 elements | 1,320.6 | 175.2 | 7.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 125.0 | 7.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,135.4 | 150.0 | 7.57× faster |
| linspace: dtype=int64 | 8 samples | 3,002.1 | 395.9 | 7.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,502.1 | 197.9 | 7.59× faster |
| isposinf | 1,024 elements | 1,473.1 | 194.0 | 7.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,850.0 | 375.0 | 7.60× faster |
| outer | 3 elements | 1,090.8 | 143.3 | 7.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,812.5 | 500.0 | 7.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 416.0 | 7.71× faster |
| cumsum | 3 elements | 853.5 | 110.6 | 7.72× faster |
| Arguments: interp period | 8 elements | 5,406.2 | 695.8 | 7.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,875.0 | 2,679.2 | 7.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 417.0 | 7.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,163.6 | 149.1 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,159.4 | 532.7 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 416.0 | 7.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| outer | 1,024 elements | 8,555.6 | 1,069.0 | 8.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 395.5 | 8.01× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.3 | 100.0 | 8.08× faster |
| random.uniform | 3 elements | 1,067.7 | 131.5 | 8.12× faster |
| squared distance | 3 elements | 626.4 | 77.0 | 8.14× faster |
| zeros like | 3 elements | 638.8 | 78.3 | 8.16× faster |
| linspace: retstep=True | 512 samples | 2,883.3 | 352.1 | 8.19× faster |
| linspace: endpoint=False | 512 samples | 2,629.2 | 320.9 | 8.19× faster |
| prod | 3 elements | 843.5 | 102.7 | 8.21× faster |
| isneginf | 3 elements | 782.1 | 95.2 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 634.5 | 77.2 | 8.22× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 502.0 | 8.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 116.7 | 8.32× faster |
| cross | 1,024 × 3 | 14,907.5 | 1,788.8 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 375.0 | 8.39× faster |
| indices | 2 × 2 | 1,485.8 | 176.9 | 8.40× faster |
| linspace: dtype=bool | 8 samples | 2,766.7 | 329.1 | 8.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 458.0 | 8.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,227.1 | 145.8 | 8.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,979.0 | 708.0 | 8.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,660.4 | 195.8 | 8.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.2 | 8.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,667.0 | 1,375.0 | 8.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 650.0 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 633.5 | 74.4 | 8.51× faster |
| cumprod | 3 elements | 808.0 | 94.8 | 8.52× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,675.0 | 195.8 | 8.55× faster |
| diagflat | 3 elements | 2,237.5 | 261.3 | 8.56× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 450.0 | 8.67× faster |
| any | 3 elements | 1,088.3 | 124.8 | 8.72× faster |
| linspace: endpoint=False | 8 samples | 2,208.3 | 252.1 | 8.76× faster |
| linspace: retstep=True | 8 samples | 2,433.4 | 275.0 | 8.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,270.5 | 250.0 | 9.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 187.5 | 9.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 458.5 | 9.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| interp.periodic | 3 elements | 5,178.3 | 565.0 | 9.17× faster |
| distance | 3 elements | 964.9 | 103.3 | 9.34× faster |
| amax | 3 elements | 818.6 | 87.5 | 9.36× faster |
| 3D vector distance | pre-existing rows | 975.7 | 103.5 | 9.43× faster |
| sum | 3 elements | 851.7 | 90.1 | 9.45× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,364.6 | 354.2 | 9.50× faster |
| amin | 3 elements | 821.6 | 86.3 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,148.0 | 225.0 | 9.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,195.9 | 125.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,160.5 | 225.0 | 9.60× faster |
| linspace | 1,024 elements | 3,000.5 | 312.2 | 9.61× faster |
| 2D vector distance | pre-existing rows | 967.7 | 100.4 | 9.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.5 | 250.0 | 9.67× faster |
| clip | 3 elements | 1,158.1 | 117.4 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,497.9 | 351.7 | 9.95× faster |
| Output reuse: mean | 8 × 3, float64 | 2,073.0 | 200.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,521.0 | 625.0 | 10.43× faster |
| isposinf | 3 elements | 999.6 | 95.6 | 10.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 100.0 | 10.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,666.7 | 158.3 | 10.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,812.5 | 170.8 | 10.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,208.0 | 584.0 | 10.63× faster |
| linalg.norm | 3 elements | 675.6 | 61.7 | 10.95× faster |
| 3D vector length (norm) | pre-existing rows | 677.1 | 61.7 | 10.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,402.0 | 670.9 | 11.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 583.0 | 11.15× faster |
| 2D vector length (norm) | pre-existing rows | 677.2 | 60.7 | 11.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,521.0 | 583.5 | 11.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,542.0 | 584.0 | 11.20× faster |
| mean | 3 elements | 1,369.4 | 122.1 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,121.7 | 184.6 | 11.49× faster |
| interp | 1,024 elements | 4,849.2 | 417.5 | 11.61× faster |
| random.randint | 3 elements | 2,172.9 | 184.4 | 11.78× faster |
| any | 1,024 elements | 1,470.0 | 124.2 | 11.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,685.4 | 1,229.1 | 11.95× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| all | 3 elements | 1,069.6 | 85.5 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 416.0 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| unique: return counts | 8 elements | 4,418.7 | 345.8 | 12.78× faster |
| roll | 3 elements | 3,292.3 | 256.2 | 12.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,895.5 | 458.0 | 12.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,916.0 | 458.0 | 12.92× faster |
| Output reuse: var | 8 × 3, float64 | 5,083.3 | 389.5 | 13.05× faster |
| linalg.det | 3 × 3 | 1,441.1 | 110.4 | 13.05× faster |
| determinant | 3 × 3 | 1,443.6 | 110.5 | 13.06× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,591.7 | 195.9 | 13.23× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,716.7 | 2,320.9 | 13.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,589.6 | 564.6 | 13.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,360.5 | 395.8 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| argwhere | 3 elements | 1,257.8 | 92.2 | 13.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| tile | 3 elements | 1,617.5 | 116.7 | 13.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,300.0 | 2,254.2 | 13.89× faster |
| Arguments: unique equal nan | 8 elements | 4,358.3 | 308.3 | 14.14× faster |
| linspace | 3 elements | 2,283.9 | 160.9 | 14.19× faster |
| normalize | 3 elements | 1,091.1 | 76.7 | 14.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 437.5 | 14.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 167.0 | 14.47× faster |
| 3D vector normalization | pre-existing rows | 1,121.2 | 77.1 | 14.54× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,754.1 | 2,320.9 | 14.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,889.5 | 129.2 | 14.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,408.3 | 1,870.8 | 14.65× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,602.1 | 1,875.0 | 14.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 209.0 | 14.75× faster |
| 2D vector normalization | pre-existing rows | 1,120.0 | 75.4 | 14.85× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 333.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.5 | 333.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 7,591.7 | 508.3 | 14.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,318.7 | 1,845.9 | 15.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,845.9 | 445.8 | 15.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,497.9 | 1,847.9 | 15.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 375.0 | 15.45× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,227.1 | 337.5 | 15.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,787.5 | 812.5 | 15.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 187.5 | 15.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,308.3 | 145.8 | 15.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,839.5 | 1,608.3 | 16.07× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,375.0 | 334.0 | 16.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,820.8 | 1,602.0 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,396.0 | 333.5 | 16.18× faster |
| Arguments: var correction | 8 × 3, float64 | 5,183.3 | 316.6 | 16.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 334.0 | 16.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,500.0 | 333.0 | 16.52× faster |
| nanmax | 3 elements, finite/NaN | 1,519.6 | 91.9 | 16.54× faster |
| nanmin | 3 elements, finite/NaN | 1,521.9 | 91.5 | 16.63× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,324.2 | 1,632.3 | 16.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,629.2 | 1,579.2 | 16.86× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,614.6 | 1,575.0 | 16.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,097.9 | 300.0 | 16.99× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,562.5 | 325.0 | 17.12× faster |
| random.seed | seed value | 1,512.1 | 88.3 | 17.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 333.0 | 17.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,418.8 | 300.0 | 18.06× faster |
| Arguments: std correction | 8 × 3, float64 | 5,489.6 | 302.1 | 18.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,279.2 | 704.2 | 18.86× faster |
| Array protocol: contains | 3 int64 elements | 966.0 | 50.5 | 19.13× faster |
| unique | 3 elements | 3,792.0 | 186.5 | 20.33× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,729.2 | 2,300.0 | 22.49× faster |
| unique | 1,024 elements | 13,579.2 | 520.6 | 26.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,960.5 | 597.9 | 26.69× faster |
| std | 3 elements | 4,692.3 | 173.7 | 27.01× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,204.2 | 1,291.5 | 28.81× faster |
| unique: axis=0, return index | 8 × 2 | 12,904.1 | 437.5 | 29.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,037.5 | 604.2 | 29.85× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,431.2 | 5,408.3 | 31.70× faster |
| unique: axis=0, return counts | 512 × 2 | 126,083.4 | 3,925.0 | 32.12× faster |
| unique: axis=0, return counts | 8 × 2 | 14,702.1 | 441.6 | 33.29× faster |
| isclose | 3 elements | 7,398.7 | 217.5 | 34.02× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,516.6 | 4,002.0 | 35.36× faster |
| unique: axis=0, return index | 512 × 2 | 133,906.2 | 3,418.7 | 39.17× faster |
| allclose | 3 elements | 8,351.2 | 123.7 | 67.51× faster |
| cross | 3 elements | 9,538.7 | 81.0 | 117.76× faster |
| 3D vector cross product | pre-existing rows | 9,617.6 | 81.3 | 118.30× faster |
| Array protocol: repr | 3 int64 elements | 9,948.3 | 81.5 | 122.07× faster |
| coplanar | 4 points | 11,716.0 | 49.0 | 239.10× faster |
| coplanar | 1,024 points | 695,830.0 | 1,082.5 | 642.80× faster |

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

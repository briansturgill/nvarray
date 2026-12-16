# nvarray full benchmark (arm64, darwin)

**2026-12-16 02:23 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,753.1 | 2,835.0 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 312.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.6 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,033.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.2 | 1.02× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,037.5 | 9,937.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,098.0 | 11,854.2 | 1.02× faster |
| asarray | 3 elements | 60.4 | 58.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 209.9 | 202.7 | 1.04× faster |
| asarray | 1,024 elements | 60.6 | 58.3 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 205.0 | 192.6 | 1.06× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.4 | 100.7 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,708.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,823.3 | 10,641.3 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,833.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,206.0 | 46,344.2 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,778.3 | 57,911.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,589.2 | 51,185.2 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,449.8 | 38,150.6 | 1.17× faster |
| Array method: transpose | 1,024 elements | 148.8 | 127.5 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,458.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.8 | 1,069.9 | 1.17× faster |
| Array method: transpose | 3 elements | 149.6 | 127.5 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 18,792.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,625.0 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,312.5 | 5,323.0 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 770.5 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,833.4 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 414.5 | 345.9 | 1.20× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,762.5 | 5,547.9 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.8 | 8,741.6 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 112.5 | 91.7 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,717.1 | 1,396.7 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 78.4 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.2 | 78.4 | 1.24× faster |
| arcsinh | 1,024 elements | 7,268.1 | 5,858.8 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| fromiter | 1,024 elements | 11,806.5 | 9,311.2 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 1,070.8 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,106.2 | 4,775.0 | 1.28× faster |
| mod | 1,024 elements | 5,225.8 | 4,076.2 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.0 | 133.3 | 1.28× faster |
| concatenate | 3 elements | 383.3 | 298.7 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| remainder | 1,024 elements | 5,251.2 | 4,073.5 | 1.29× faster |
| arctan2 | 1,024 elements | 6,848.4 | 5,310.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 354.5 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 587.5 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 7,375.0 | 1.31× faster |
| vecdot | 1,024 elements | 612.5 | 469.2 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 114.5 | 87.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 144.2 | 109.6 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 135.2 | 101.2 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,566.7 | 11,606.2 | 1.34× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 4,125.0 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 325.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,612.4 | 11,570.9 | 1.35× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,789.6 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,818.8 | 11,704.1 | 1.35× faster |
| zeros | 1,024 elements | 240.6 | 177.6 | 1.35× faster |
| squeeze | 1 × 3 | 193.1 | 142.5 | 1.36× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 229.2 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 1,750.0 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.3 | 862.5 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,646.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,729.5 | 1.37× faster |
| concatenate | 1,024 elements | 676.7 | 492.7 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,000.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.1 | 1,073.2 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,833.0 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,792.0 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 7,458.0 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,125.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,709.0 | 1.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 191.6 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,250.0 | 1.40× faster |
| left shift | 1,024 elements | 461.6 | 330.4 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 314.6 | 225.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 833.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,750.0 | 1.40× faster |
| float64 | scalar 1,024 | 85.6 | 60.8 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 2,042.0 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 322.9 | 229.2 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,775.0 | 2,675.0 | 1.41× faster |
| right shift | 1,024 elements | 492.4 | 348.4 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 562.5 | 1.41× faster |
| float64 | scalar 3 | 86.0 | 60.6 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 506.9 | 355.4 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 508.2 | 354.9 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 816.7 | 566.7 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 179.2 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 6,166.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,917.0 | 6,145.5 | 1.45× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 175.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,166.5 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 808.4 | 556.2 | 1.45× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 229.2 | 1.45× faster |
| divide | 1,024 elements | 484.2 | 332.7 | 1.46× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 729.5 | 500.0 | 1.46× faster |
| true divide | 1,024 elements | 485.7 | 332.7 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,222.9 | 1.46× faster |
| log | 1,024 elements | 3,188.1 | 2,182.3 | 1.46× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| operator.right shift | 1,024 elements | 504.4 | 343.8 | 1.47× faster |
| operator.left shift | 1,024 elements | 474.7 | 323.4 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,375.0 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 220.8 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,595.5 | 1,078.3 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 233.3 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,045.0 | 1,371.3 | 1.49× faster |
| logical xor | 1,024 elements | 968.3 | 646.1 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 225.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 208.3 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 416.0 | 1.50× faster |
| atleast 1d | 3 elements | 159.4 | 106.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 158.5 | 105.4 | 1.50× faster |
| nvarray | 1,024 elements | 241.4 | 160.4 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,731.2 | 2,479.2 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 8,167.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| frombuffer.writable | 3 elements | 142.5 | 94.2 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 142.7 | 94.2 | 1.51× faster |
| flip | 3 elements | 269.0 | 177.5 | 1.52× faster |
| flip | 1,024 elements | 268.5 | 177.1 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,628.3 | 1,073.5 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,131.2 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| sqrt | 1,024 elements | 595.8 | 392.4 | 1.52× faster |
| cos | 1,024 elements | 2,848.1 | 1,872.1 | 1.52× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 287.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.0 | 2,270.5 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 8,333.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,437.5 | 2,250.0 | 1.53× faster |
| Array method: reshape | 3 elements | 144.2 | 94.3 | 1.53× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 287.5 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 287.5 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 208.4 | 1.54× faster |
| sin | 1,024 elements | 2,770.7 | 1,798.4 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,104.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| repeat | 1,024 elements | 1,272.7 | 820.4 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 7,792.0 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 7,625.0 | 1.56× faster |
| log2 | 1,024 elements | 3,302.5 | 2,120.4 | 1.56× faster |
| maximum | 1,024 elements | 498.3 | 319.2 | 1.56× faster |
| prod | 1,024 elements | 2,120.2 | 1,357.7 | 1.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,520.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 2,000.0 | 1.56× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 662.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,084.0 | 1,333.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 210.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,270.5 | 2,084.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,958.0 | 1.57× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 216.7 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,208.0 | 1.58× faster |
| in-place mod | 1,024 elements | 2,041.5 | 1,291.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,750.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,709.0 | 1.58× faster |
| minimum | 1,024 elements | 498.8 | 314.2 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,146.0 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 266.7 | 1.59× faster |
| empty | 1,024 elements | 142.0 | 89.1 | 1.59× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 416.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 275.0 | 1.61× faster |
| iterable | 3 elements | 95.4 | 59.2 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 558.4 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,225.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 1,292.0 | 1.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 6,354.5 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 270.9 | 1.63× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,770.8 | 1.63× faster |
| isnan | 1,024 elements | 383.1 | 234.2 | 1.64× faster |
| isinf | 1,024 elements | 383.5 | 234.2 | 1.64× faster |
| log10 | 1,024 elements | 3,574.0 | 2,182.3 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 443.7 | 270.9 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 8,292.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,125.0 | 1.64× faster |
| var | 1,024 elements | 5,074.8 | 3,087.5 | 1.64× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.3 | 2,856.2 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,890.6 | 1,145.7 | 1.65× faster |
| iterable | 1,024 elements | 97.7 | 59.2 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 262.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,792.0 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,091.6 | 1,262.5 | 1.66× faster |
| power | 3 elements | 272.3 | 164.2 | 1.66× faster |
| pow | 3 elements | 272.0 | 164.0 | 1.66× faster |
| var | 3 elements | 4,320.2 | 2,603.7 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| array | 3 elements | 222.7 | 133.3 | 1.67× faster |
| expm1 | 1,024 elements | 3,234.4 | 1,935.2 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.4 | 202.1 | 1.67× faster |
| sinh | 1,024 elements | 3,499.4 | 2,086.3 | 1.68× faster |
| nvarray | 3 elements | 124.0 | 73.6 | 1.68× faster |
| zeros | 3 elements | 124.0 | 73.5 | 1.69× faster |
| empty | 3 elements | 117.6 | 69.7 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 160.5 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,750.0 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 379.2 | 1.69× faster |
| square | 3 elements | 231.7 | 136.9 | 1.69× faster |
| Array method: copy | 1,024 elements | 336.1 | 198.2 | 1.70× faster |
| frombuffer | 1,024 elements | 157.1 | 92.5 | 1.70× faster |
| frombuffer | 3 elements | 157.3 | 92.5 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.8 | 379.2 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,542.0 | 6,187.5 | 1.70× faster |
| ndim | 3 elements | 120.2 | 70.4 | 1.71× faster |
| square | 1,024 elements | 398.1 | 232.5 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 379.2 | 1.71× faster |
| ndim | 1,024 elements | 120.6 | 70.2 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 145.5 | 1.72× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 216.7 | 1.72× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 337.5 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 250.0 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 391.6 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,584.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 167.0 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,823.7 | 1,045.8 | 1.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,821.9 | 1,044.4 | 1.74× faster |
| sqrt out | 512 elements | 458.3 | 262.5 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,558.4 | 1.75× faster |
| arccos | 1,024 elements | 4,174.6 | 2,386.7 | 1.75× faster |
| integer mod | 1,024 elements, int64 | 1,828.1 | 1,045.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,521.0 | 2,584.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| trunc | 3 elements | 237.1 | 135.2 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 410.4 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.0 | 185.4 | 1.76× faster |
| trunc | 1,024 elements | 411.5 | 232.9 | 1.77× faster |
| Arguments: empty like shape | 8 × 3, float64 | 273.0 | 154.2 | 1.77× faster |
| around.decimals | 1,024 elements | 1,916.9 | 1,080.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,991.6 | 5,627.1 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,079.2 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 1,791.0 | 1.78× faster |
| sin out | 512 elements | 1,770.8 | 991.7 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,750.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,049.0 | 1,707.0 | 1.79× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 141.6 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| logical not | 1,024 elements | 631.3 | 350.8 | 1.80× faster |
| where(condition): 1d | 8 elements | 262.5 | 145.8 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,041.5 | 6,125.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| fromiter | 3 elements | 357.3 | 198.1 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.9 | 3,239.6 | 1.80× faster |
| isfinite | 1,024 elements | 370.4 | 204.8 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 716.7 | 395.9 | 1.81× faster |
| arctan | 1,024 elements | 3,985.4 | 2,198.1 | 1.81× faster |
| round.decimals | 1,024 elements | 1,941.7 | 1,069.8 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.0 | 1.82× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 458.0 | 1.82× faster |
| linalg.norm | 1,024 elements | 823.2 | 451.5 | 1.82× faster |
| Array method: flatten | 3 elements | 172.9 | 94.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| fmin | 1,024 elements | 496.2 | 269.8 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 818.8 | 441.7 | 1.85× faster |
| fmax | 1,024 elements | 496.5 | 267.7 | 1.85× faster |
| integer add | 1,024 elements, int64 | 450.5 | 241.9 | 1.86× faster |
| multiply | 1,024 elements | 456.6 | 245.0 | 1.86× faster |
| arange | 1,024 elements | 427.3 | 229.1 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 185.4 | 1.87× faster |
| add | 1,024 elements | 458.1 | 245.6 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| subtract | 1,024 elements | 457.0 | 244.6 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,917.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,917.0 | 1.87× faster |
| diagonal | 1 × 3 | 404.8 | 216.3 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.8 | 437.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 823.0 | 439.6 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,146.0 | 5,417.0 | 1.87× faster |
| Array method: copy | 3 elements | 171.2 | 91.3 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 5,583.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,395.5 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 449.3 | 239.0 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| hypot | 1,024 elements | 2,277.1 | 1,202.8 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,166.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.5 | 417.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 7,083.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,495.8 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 5,333.0 | 1.91× faster |
| remainder | 3 elements | 269.8 | 141.3 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 6,917.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| ceil | 1,024 elements | 405.8 | 212.3 | 1.91× faster |
| tan | 1,024 elements | 3,560.8 | 1,862.7 | 1.91× faster |
| mod | 3 elements | 270.0 | 141.2 | 1.91× faster |
| diagonal | 32 × 32 | 410.4 | 214.6 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 245.8 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,542.0 | 5,500.0 | 1.92× faster |
| rint | 1,024 elements | 396.9 | 206.9 | 1.92× faster |
| floor | 1,024 elements | 408.0 | 212.6 | 1.92× faster |
| fmin.different | 1,024 elements | 472.3 | 246.0 | 1.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,479.5 | 2,333.0 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 208.3 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,547.9 | 804.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 270.8 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 279.2 | 1.94× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 212.5 | 1.94× faster |
| log1p | 1,024 elements | 4,585.0 | 2,359.6 | 1.94× faster |
| bincount | 3 elements | 232.5 | 119.6 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.8 | 433.0 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 464.2 | 238.2 | 1.95× faster |
| atleast 2d | 3 elements | 302.1 | 155.0 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.2 | 236.3 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,792.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 875.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 302.3 | 154.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,917.0 | 2,000.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 735.4 | 375.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,125.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,437.5 | 1,750.0 | 1.96× faster |
| bitwise xor | 1,024 elements | 451.0 | 229.5 | 1.97× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| bitwise or | 1,024 elements | 450.1 | 228.7 | 1.97× faster |
| subtract | 3 elements | 259.4 | 131.8 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,479.5 | 1.97× faster |
| add | 3 elements | 260.5 | 132.1 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,584.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,604.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| bitwise and | 1,024 elements | 452.3 | 229.1 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 1,625.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,792.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,770.5 | 1.98× faster |
| multiply | 3 elements | 259.9 | 131.4 | 1.98× faster |
| empty like | 3 elements | 176.9 | 89.4 | 1.98× faster |
| normalize | 1,024 elements | 1,470.9 | 743.0 | 1.98× faster |
| size | 3 elements | 147.3 | 74.0 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 724.6 | 363.2 | 2.00× faster |
| size | 1,024 elements | 148.1 | 74.2 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 458.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,625.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,666.0 | 2,333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 187.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 416.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| fabs | 3 elements | 231.5 | 115.4 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 145.5 | 2.01× faster |
| negative | 1,024 elements | 411.1 | 204.3 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,021.0 | 1,500.0 | 2.01× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 297.9 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,958.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,459.0 | 5,667.0 | 2.02× faster |
| arcsinh | 3 elements | 254.0 | 125.4 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,219.7 | 1,095.5 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 158.3 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.9 | 158.3 | 2.03× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 295.8 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,248.2 | 1,107.5 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 258.3 | 2.03× faster |
| Array method: min | 1,024 elements | 467.4 | 229.7 | 2.03× faster |
| fmin | 3 elements | 261.5 | 128.5 | 2.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,104.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,584.0 | 2,250.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,083.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,083.0 | 2.04× faster |
| copysign | 3 elements | 254.4 | 124.4 | 2.05× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 275.0 | 2.05× faster |
| signbit | 1,024 elements | 353.3 | 172.5 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,589.2 | 775.6 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 833.0 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.0 | 226.0 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,241.7 | 1,091.6 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 277.0 | 2.06× faster |
| fmax | 3 elements | 261.5 | 126.9 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.1 | 359.6 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 406.7 | 197.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,596.9 | 773.5 | 2.06× faster |
| abs | 1,024 elements | 409.4 | 197.9 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| divmod | 1,024 elements | 5,212.6 | 2,514.9 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 5,709.0 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.6 | 224.5 | 2.07× faster |
| copy | 1,024 elements | 447.3 | 215.6 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.3 | 291.7 | 2.08× faster |
| power | 1,024 elements | 7,675.4 | 3,690.2 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 5,667.0 | 2.08× faster |
| pow | 1,024 elements | 7,675.6 | 3,688.3 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 431.1 | 206.9 | 2.08× faster |
| integer less | 1,024 elements, int64 | 431.9 | 207.2 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 120.8 | 2.09× faster |
| rad2deg | 3 elements | 227.9 | 109.2 | 2.09× faster |
| bitwise not | 1,024 elements | 395.1 | 189.3 | 2.09× faster |
| absolute | 1,024 elements | 414.6 | 198.6 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 432.9 | 207.1 | 2.09× faster |
| sqrt out | 8 elements | 239.6 | 114.6 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.5 | 5,500.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 403.4 | 192.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,208.5 | 2.09× faster |
| operator.xor | 1,024 elements | 468.9 | 223.9 | 2.09× faster |
| arange | 3 elements | 259.7 | 124.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 433.7 | 207.0 | 2.10× faster |
| arcsin | 3 elements | 240.0 | 114.4 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 5,417.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| integer positive | 1,024 elements, int64 | 406.0 | 193.1 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| logical xor | 3 elements | 258.9 | 122.9 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 958.5 | 2.11× faster |
| degrees | 3 elements | 230.2 | 109.2 | 2.11× faster |
| radians | 3 elements | 227.8 | 108.0 | 2.11× faster |
| integer greater | 1,024 elements, int64 | 436.3 | 206.8 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| deg2rad | 3 elements | 228.7 | 108.2 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.5 | 2.12× faster |
| bitwise invert | 1,024 elements | 401.1 | 189.5 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,729.5 | 5,541.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 1,375.0 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,183.3 | 1,970.9 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 334.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 441.8 | 207.6 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,791.7 | 841.7 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 2,822.0 | 1,325.1 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| floor divide | 3 elements | 269.4 | 126.4 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.9 | 279.2 | 2.13× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,079.1 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.7 | 107.9 | 2.14× faster |
| integer abs | 1,024 elements, int64 | 409.8 | 191.6 | 2.14× faster |
| Array method: astype | 3 elements | 212.0 | 99.1 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 118.8 | 2.14× faster |
| logical or | 3 elements | 261.8 | 122.2 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.5 | 5,479.5 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 625.0 | 291.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 5,271.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,209.0 | 2.15× faster |
| invert | 1,024 elements | 407.5 | 189.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.0 | 2.16× faster |
| sinh | 3 elements | 240.8 | 111.5 | 2.16× faster |
| 3D vector subtraction | pre-existing rows | 276.0 | 127.7 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 447.6 | 206.8 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 447.6 | 206.8 | 2.16× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.6 | 127.2 | 2.17× faster |
| log1p | 3 elements | 240.6 | 111.0 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,158.4 | 7,910.5 | 2.17× faster |
| 3D vector addition | pre-existing rows | 275.5 | 127.0 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.5 | 206.9 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 414.6 | 190.8 | 2.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.5 | 191.6 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: rint | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 116.6 | 2.18× faster |
| sign | 1,024 elements | 976.3 | 447.8 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.5 | 5,250.0 | 2.18× faster |
| rint | 3 elements | 228.5 | 104.6 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,334.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 437.5 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 453.0 | 206.8 | 2.19× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.0 | 206.8 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 333.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.5 | 5,208.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 4,458.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| expm1 | 3 elements | 237.9 | 108.1 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.9 | 124.3 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 413.3 | 187.5 | 2.20× faster |
| log10 | 3 elements | 238.7 | 108.1 | 2.21× faster |
| 2D vector addition | pre-existing rows | 274.3 | 124.2 | 2.21× faster |
| log2 | 3 elements | 238.5 | 107.9 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| 2D vector subtraction | pre-existing rows | 275.4 | 124.4 | 2.21× faster |
| arctan | 3 elements | 243.1 | 109.8 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 116.6 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,416.5 | 4,250.0 | 2.22× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.9 | 208.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,417.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 112.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| unique | 1,024 elements | 13,585.0 | 6,111.1 | 2.22× faster |
| Array method: max | 1,024 elements | 467.1 | 210.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.9 | 90.4 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 409.7 | 183.4 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,688.0 | 5,229.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,250.0 | 2.24× faster |
| log | 3 elements | 236.2 | 105.6 | 2.24× faster |
| random.rand | 1,024 elements | 3,775.4 | 1,687.9 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,041.0 | 4,042.0 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 252.1 | 112.5 | 2.24× faster |
| fmin.different | 3 elements | 239.6 | 106.9 | 2.24× faster |
| exp | 3 elements | 236.9 | 105.6 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,687.5 | 5,208.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.8 | 126.9 | 2.24× faster |
| empty like | 1,024 elements | 205.0 | 91.3 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.5 | 3,875.0 | 2.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,060.4 | 8,897.9 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,006.2 | 445.8 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 3,875.0 | 2.26× faster |
| logical and | 1,024 elements | 1,055.1 | 465.3 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,104.5 | 4,000.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,985.4 | 5,704.2 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,396.0 | 5,000.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 916.7 | 2.28× faster |
| Array method: all | 1,024 elements | 1,067.5 | 467.2 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 437.5 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,438.0 | 5,000.0 | 2.29× faster |
| divide | 3 elements | 252.9 | 110.5 | 2.29× faster |
| true divide | 3 elements | 253.0 | 110.5 | 2.29× faster |
| vstack | 1,024 elements | 1,438.8 | 628.3 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 1,292.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,511.3 | 1,969.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 583.4 | 254.2 | 2.30× faster |
| shape | 1,024 elements | 136.5 | 59.4 | 2.30× faster |
| shape | 3 elements | 136.7 | 59.4 | 2.30× faster |
| signbit | 3 elements | 226.7 | 98.5 | 2.30× faster |
| integer true divide | 1,024 elements, int64 | 1,569.1 | 680.8 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 416.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 334.0 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,574.8 | 680.6 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,604.0 | 1,125.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,041.0 | 2.32× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 116.7 | 2.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,910.4 | 2.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.0 | 1,792.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.5 | 1,791.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,016.6 | 5,575.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 1,791.0 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,104.5 | 1,750.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 1,020.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,187.5 | 2.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,582.0 | 672.1 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,143.8 | 5,583.3 | 2.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 292.0 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,989.6 | 5,508.3 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,462.5 | 5,708.3 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,208.0 | 2.36× faster |
| operator.divmod | 3 elements | 612.5 | 258.6 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| isfinite | 3 elements | 235.6 | 99.2 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.0 | 2.38× faster |
| integer add | 3 elements, int64 | 255.5 | 107.5 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,605.4 | 9,070.6 | 2.38× faster |
| copy | 3 elements | 281.0 | 117.7 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 958.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| isinf | 3 elements | 235.8 | 98.5 | 2.39× faster |
| isnan | 3 elements | 235.4 | 98.3 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 834.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| integer multiply | 3 elements, int64 | 257.5 | 107.2 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| arctan2 | 3 elements | 267.4 | 111.1 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,264.6 | 525.0 | 2.41× faster |
| integer subtract | 3 elements, int64 | 256.0 | 106.1 | 2.41× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.4 | 241.6 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,000.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| integer divmod | 3 elements, int64 | 599.7 | 247.2 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 292.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,512.5 | 5,562.5 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,383.3 | 568.7 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.8 | 429.2 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 333.0 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,591.6 | 5,566.6 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| maximum | 3 elements | 261.7 | 107.1 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,875.0 | 2.44× faster |
| minimum | 3 elements | 261.5 | 106.8 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 917.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,833.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,520.8 | 5,498.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 108.3 | 2.46× faster |
| integer power | 3 elements, int64 | 254.1 | 103.1 | 2.46× faster |
| integer pow | 3 elements, int64 | 254.5 | 103.2 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.0 | 3,667.0 | 2.48× faster |
| tan | 3 elements | 233.3 | 94.1 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| arccos | 3 elements | 235.6 | 94.7 | 2.49× faster |
| transpose | 1 × 3 | 237.9 | 95.4 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,145.5 | 3,667.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 333.5 | 2.50× faster |
| unravel index | 3 elements | 459.2 | 183.8 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,443.8 | 3,779.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,021.0 | 1,208.0 | 2.50× faster |
| sin | 3 elements | 232.6 | 93.0 | 2.50× faster |
| unique: return counts | 512 elements | 7,475.0 | 2,979.1 | 2.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 910.4 | 362.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 895.5 | 2.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 258.3 | 2.52× faster |
| transpose | 16 × 64 | 240.6 | 95.6 | 2.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 160.5 | 2.52× faster |
| cos | 3 elements | 233.9 | 92.8 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| column stack | 1,024 elements | 1,830.6 | 724.4 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,750.0 | 3,459.0 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 258.3 | 2.53× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 883.4 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,167.0 | 2.54× faster |
| ceil | 3 elements | 231.1 | 91.1 | 2.54× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 248.0 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.5 | 575.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,792.0 | 3,459.0 | 2.54× faster |
| squared distance | 1,024 elements | 975.8 | 383.8 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 2,334.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,562.5 | 1,792.0 | 2.55× faster |
| logical and | 3 elements | 261.8 | 102.8 | 2.55× faster |
| nonzero | 3 elements | 334.4 | 131.3 | 2.55× faster |
| count nonzero | 3 elements | 168.1 | 66.0 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,083.4 | 425.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,935.4 | 2,712.5 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| integer floor divide | 3 elements, int64 | 254.5 | 99.2 | 2.57× faster |
| floor | 3 elements | 233.2 | 90.8 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| positive | 3 elements | 231.9 | 90.2 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.5 | 5,167.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| sign | 3 elements | 234.3 | 90.8 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 156.3 | 2.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 141.7 | 2.59× faster |
| hypot | 3 elements | 259.2 | 100.1 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,604.0 | 5,250.0 | 2.59× faster |
| integer mod | 3 elements, int64 | 254.9 | 98.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| integer remainder | 3 elements, int64 | 254.8 | 98.2 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.5 | 1,750.0 | 2.60× faster |
| integer positive | 3 elements, int64 | 233.1 | 89.7 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 312.5 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 268.1 | 103.1 | 2.60× faster |
| integer negative | 3 elements, int64 | 230.5 | 88.5 | 2.60× faster |
| bitwise invert | 3 elements | 229.3 | 88.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 208.0 | 2.61× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 150.0 | 2.61× faster |
| left shift | 3 elements | 256.7 | 98.3 | 2.61× faster |
| integer absolute | 3 elements, int64 | 231.0 | 88.3 | 2.62× faster |
| in-place power | 1,024 elements | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| invert | 3 elements | 229.9 | 87.8 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,604.5 | 5,187.5 | 2.62× faster |
| integer operator.add | 3 elements, int64 | 271.9 | 103.6 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 5,041.0 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| logical not | 3 elements | 230.7 | 87.7 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 273.4 | 103.8 | 2.63× faster |
| bitwise not | 3 elements | 231.3 | 87.8 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.5 | 1,083.0 | 2.64× faster |
| bitwise and | 3 elements | 255.3 | 96.8 | 2.64× faster |
| unravel index | 1,024 elements | 1,839.6 | 697.3 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| isscalar | 3 elements | 460.0 | 174.2 | 2.64× faster |
| right shift | 3 elements | 256.0 | 96.9 | 2.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.5 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,229.1 | 1,975.0 | 2.65× faster |
| integer abs | 3 elements, int64 | 232.8 | 87.9 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 166.6 | 2.65× faster |
| isscalar | 1,024 elements | 462.7 | 174.4 | 2.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 972.9 | 366.7 | 2.65× faster |
| bitwise xor | 3 elements | 256.7 | 96.7 | 2.65× faster |
| 3D vector component-wise division | pre-existing rows | 266.9 | 100.5 | 2.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 366.7 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| bitwise or | 3 elements | 256.5 | 96.1 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,416.5 | 2.67× faster |
| count nonzero | 1,024 elements | 515.2 | 192.7 | 2.67× faster |
| searchsorted | 1,024 elements | 7,961.0 | 2,976.5 | 2.67× faster |
| reshape | 1,024 elements | 406.5 | 151.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 791.5 | 2.68× faster |
| copysign | 1,024 elements | 690.4 | 256.9 | 2.69× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 270.5 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 562.5 | 208.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 267.1 | 98.5 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,770.5 | 4,333.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| Array method: sum | 1,024 elements | 570.0 | 209.4 | 2.72× faster |
| 2D vector component-wise division | pre-existing rows | 266.0 | 97.7 | 2.72× faster |
| integer not equal | 3 elements, int64 | 255.2 | 93.7 | 2.72× faster |
| integer maximum | 3 elements, int64 | 255.8 | 93.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,583.5 | 4,959.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 145.9 | 2.74× faster |
| integer greater | 3 elements, int64 | 256.1 | 93.4 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 254.6 | 92.8 | 2.74× faster |
| integer greater equal | 3 elements, int64 | 258.0 | 94.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 4,959.0 | 2.75× faster |
| integer less | 3 elements, int64 | 258.7 | 94.1 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| integer equal | 3 elements, int64 | 257.6 | 93.6 | 2.75× faster |
| sqrt | 3 elements | 224.1 | 81.4 | 2.75× faster |
| vstack | 3 elements | 1,122.7 | 407.5 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 937.5 | 2.76× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.5 | 2.76× faster |
| negative | 3 elements | 232.0 | 84.1 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,104.0 | 4,750.0 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 862.5 | 312.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,250.0 | 4,791.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 614.6 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 812.5 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| integer less equal | 3 elements, int64 | 259.8 | 93.6 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.5 | 4,792.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,695.8 | 608.4 | 2.79× faster |
| column stack | 3 elements | 1,041.9 | 373.5 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,814.4 | 650.2 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 4,792.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 791.0 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,815.0 | 649.9 | 2.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.2 | 341.6 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,041.5 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 145.8 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| greater equal | 3 elements | 264.4 | 94.2 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 265.2 | 94.3 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,125.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,375.0 | 4,750.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| abs | 3 elements | 237.5 | 84.3 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| less | 3 elements | 264.6 | 93.9 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,102.0 | 2,866.7 | 2.83× faster |
| diag | 32 elements | 921.9 | 326.0 | 2.83× faster |
| not equal | 3 elements | 264.8 | 93.6 | 2.83× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.9 | 646.1 | 2.83× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 145.8 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| equal | 3 elements | 264.8 | 93.5 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.6 | 350.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| greater | 3 elements | 264.2 | 93.2 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| less equal | 3 elements | 265.2 | 93.5 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,042.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.0 | 4,584.0 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| absolute | 3 elements | 238.0 | 83.3 | 2.86× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 529.2 | 2.86× faster |
| stack | 1,024 elements | 1,579.4 | 552.2 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 236.4 | 82.6 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 1,208.0 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 568.7 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,104.0 | 2.87× faster |
| bool | scalar 1,024 | 159.8 | 55.6 | 2.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,333.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,458.0 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 272.5 | 94.5 | 2.88× faster |
| bool | scalar 3 | 160.4 | 55.6 | 2.88× faster |
| floor divide | 1,024 elements | 5,174.7 | 1,791.8 | 2.89× faster |
| 3D vector absolute value | pre-existing rows | 240.4 | 83.1 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,410.4 | 487.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.5 | 3,312.5 | 2.89× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.9 | 137.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 791.5 | 2.90× faster |
| Array method: astype | 1,024 elements | 648.2 | 223.8 | 2.90× faster |
| operator.floordiv | 3 elements | 275.2 | 95.0 | 2.90× faster |
| integer operator.greater equal | 3 elements, int64 | 273.2 | 94.2 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 272.4 | 93.8 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| integer operator.less | 3 elements, int64 | 274.7 | 94.3 | 2.91× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,417.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 354.2 | 2.92× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.6 | 82.1 | 2.92× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.9 | 93.5 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 243.2 | 83.1 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 241.8 | 82.6 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 273.9 | 93.5 | 2.93× faster |
| integer operator.less equal | 3 elements, int64 | 274.8 | 93.8 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 241.2 | 82.3 | 2.93× faster |
| matmul | 1,024 elements | 665.7 | 227.0 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 312.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,334.0 | 4,542.0 | 2.94× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 270.8 | 2.94× faster |
| around.decimals | 3 elements | 1,420.2 | 482.7 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 750.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 792.0 | 2.95× faster |
| operator.right shift | 3 elements | 271.5 | 92.1 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.9 | 1,177.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.1 | 92.2 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| take | 1,024 elements | 2,841.5 | 961.9 | 2.95× faster |
| random.uniform | 1,024 elements | 5,102.7 | 1,724.0 | 2.96× faster |
| operator.left shift | 3 elements | 273.0 | 92.2 | 2.96× faster |
| dot | 1,024 elements | 504.4 | 170.3 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 1,083.0 | 2.96× faster |
| round.decimals | 3 elements | 1,428.8 | 481.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,500.0 | 2.97× faster |
| fliplr | 3 elements | 229.2 | 76.9 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,167.0 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 247.1 | 82.8 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,938.0 | 4,333.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,475.0 | 493.8 | 2.99× faster |
| 3D vector unary plus | pre-existing rows | 248.8 | 83.1 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| operator.xor | 3 elements | 275.5 | 92.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 1,042.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,333.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,083.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,045.8 | 6,662.1 | 3.01× faster |
| determinant | 32 × 32 | 4,814.0 | 1,598.8 | 3.01× faster |
| fliplr | 1,024 elements | 231.0 | 76.7 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,827.1 | 1,598.6 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 80.4 | 3.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,084.0 | 3,000.0 | 3.03× faster |
| Arguments: searchsorted right | 512 elements | 656.2 | 216.7 | 3.03× faster |
| reshape | 3 elements | 421.5 | 139.0 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,554.2 | 3.04× faster |
| diff | 1,024 elements | 1,321.9 | 434.8 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,125.0 | 3,000.0 | 3.04× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.6 | 243.8 | 3.04× faster |
| Array method: max | 3 elements | 373.3 | 122.6 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,950.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 412.5 | 3.06× faster |
| Array method: min | 3 elements | 373.8 | 122.0 | 3.06× faster |
| Array method: prod | 3 elements | 424.0 | 138.3 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 292.0 | 3.07× faster |
| eye | 32 × 32 | 977.5 | 318.3 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 308.3 | 3.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,041.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| diag | 3 elements | 664.4 | 215.4 | 3.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 587.5 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 958.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,641.6 | 529.2 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,167.0 | 3.11× faster |
| positive | 1,024 elements | 630.5 | 202.5 | 3.11× faster |
| flatnonzero | 3 elements | 585.2 | 187.7 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 333.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.1 | 704.2 | 3.13× faster |
| sort | 3 elements, non-monotonic | 506.9 | 161.9 | 3.13× faster |
| broadcast arrays | 1,024 elements | 758.7 | 242.3 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| hstack | 1,024 elements | 1,141.3 | 364.0 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,660.4 | 529.2 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 291.5 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| random.rand | 3 elements | 346.9 | 110.2 | 3.15× faster |
| broadcast arrays | 3 elements | 762.9 | 241.9 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,241.7 | 1,973.0 | 3.16× faster |
| array equiv | 3 elements | 923.5 | 291.9 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| inner | 1,024 elements | 599.2 | 189.2 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,516.6 | 2,366.7 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 220.8 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 681.3 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 972.9 | 304.2 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 315.6 | 98.5 | 3.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,108.3 | 345.8 | 3.21× faster |
| distance | 1,024 elements | 1,319.7 | 411.5 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,000.0 | 3.21× faster |
| not equal | 1,024 elements | 667.1 | 207.5 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,166.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.1 | 304.2 | 3.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,287.5 | 1,020.8 | 3.22× faster |
| frombuffer.offset | 3 elements | 317.3 | 98.5 | 3.22× faster |
| less equal | 1,024 elements | 667.2 | 207.0 | 3.22× faster |
| less | 1,024 elements | 667.3 | 206.9 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| greater equal | 1,024 elements | 668.9 | 206.9 | 3.23× faster |
| greater | 1,024 elements | 668.8 | 206.8 | 3.23× faster |
| equal | 1,024 elements | 669.5 | 206.9 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.9 | 670.8 | 3.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 375.0 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 917.0 | 3.25× faster |
| squared length | 1,024 elements | 520.6 | 160.0 | 3.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 308.3 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 562.5 | 3.26× faster |
| moveaxis | 1 × 3 | 1,556.5 | 477.3 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 125.0 | 3.27× faster |
| moveaxis | 16 × 64 | 1,558.8 | 477.1 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 229.5 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,062.5 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,650.0 | 808.4 | 3.28× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.3 | 383.3 | 3.28× faster |
| 3D vector negation | pre-existing rows | 248.7 | 75.7 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 917.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,156.2 | 1,562.5 | 3.30× faster |
| 2D vector negation | pre-existing rows | 248.6 | 75.3 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,083.0 | 3.31× faster |
| cumprod | 1,024 elements | 4,523.7 | 1,365.9 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 584.0 | 3.32× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 979.5 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 583.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,173.5 | 4,260.4 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| all | 1,024 elements | 1,458.1 | 434.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| intp | scalar 1,024 | 185.6 | 55.0 | 3.37× faster |
| full | 1,024 elements | 624.0 | 184.8 | 3.38× faster |
| Output reuse: less | 8 × 3, float64 | 408.4 | 120.9 | 3.38× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 120.9 | 3.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.4 | 120.9 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,708.4 | 1,391.7 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.2 | 333.4 | 3.39× faster |
| int64 | scalar 1,024 | 185.0 | 54.6 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.4 | 120.9 | 3.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.5 | 120.9 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 345.8 | 3.40× faster |
| eye | 2 × 2 | 678.5 | 199.6 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 833.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,562.5 | 459.0 | 3.40× faster |
| int64 | scalar 3 | 185.2 | 54.4 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 1,529.2 | 3.41× faster |
| intp | scalar 3 | 187.5 | 54.8 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 2,554.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 541.0 | 3.43× faster |
| rollaxis | 16 × 64 | 390.8 | 114.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 959.0 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,875.0 | 3.43× faster |
| rollaxis | 1 × 3 | 391.2 | 113.8 | 3.44× faster |
| array equiv | 1,024 elements | 1,381.0 | 401.7 | 3.44× faster |
| trace | 32 × 32 | 692.9 | 201.3 | 3.44× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| logical or | 1,024 elements | 1,054.8 | 305.5 | 3.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| operator.matmul | 1,024 elements | 655.8 | 189.4 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.0 | 1,792.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| ix  | 1,024 elements | 1,301.0 | 375.2 | 3.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 875.0 | 3.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 1,084.0 | 3.48× faster |
| diff | 3 elements | 1,121.7 | 322.1 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.3 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,895.5 | 541.0 | 3.50× faster |
| array equal | 3 elements | 764.0 | 217.9 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 641.6 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 420.6 | 119.6 | 3.52× faster |
| Array method: any | 3 elements | 712.3 | 202.5 | 3.52× faster |
| Output reuse: stack | 8 × 3, float64 | 1,510.4 | 429.2 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 520.5 | 3.52× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 268.8 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.0 | 1,708.0 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,625.0 | 3.56× faster |
| where | 1,024 elements | 1,046.7 | 293.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,625.0 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 604.5 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.1 | 175.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.8 | 1,308.3 | 3.61× faster |
| ix  | 3 elements | 1,299.4 | 360.1 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,729.5 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| full like | 1,024 elements | 731.3 | 202.1 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.0 | 1,583.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| divmod | 3 elements | 609.6 | 168.0 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,160.4 | 1,970.8 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,162.5 | 1,970.8 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 584.0 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 637.5 | 175.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,045.8 | 6,600.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 417.0 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.5 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,687.5 | 2,375.0 | 3.66× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,989.6 | 6,558.3 | 3.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 875.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.8 | 495.9 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,635.4 | 1,804.2 | 3.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,672.9 | 454.2 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.5 | 875.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 812.5 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,539.6 | 416.7 | 3.69× faster |
| trace | 1 × 3 | 692.9 | 187.5 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.1 | 237.5 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,542.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 416.5 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 804.1 | 216.7 | 3.71× faster |
| array equal | 1,024 elements | 1,222.1 | 329.0 | 3.71× faster |
| identity | 32 × 32 | 1,210.2 | 325.6 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,729.5 | 1,541.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,667.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,208.0 | 1,666.5 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,500.0 | 6,554.2 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,564.6 | 6,568.7 | 3.74× faster |
| take | 3 elements | 577.1 | 154.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,479.5 | 1,458.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,039.6 | 1,873.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 709.0 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 520.5 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,395.5 | 1,167.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| meshgrid | two 32-element vectors | 6,337.3 | 1,677.7 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,667.0 | 1,500.0 | 3.78× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 254.2 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,479.0 | 1,708.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,708.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,542.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,154.1 | 6,577.1 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 829.2 | 216.7 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,458.3 | 1,420.9 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,466.6 | 1,420.8 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,285.5 | 6,568.7 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,377.1 | 6,577.0 | 3.86× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 120.8 | 3.86× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 120.8 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 987.5 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,667.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,417.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.0 | 2,854.5 | 3.88× faster |
| ones | 1,024 elements | 702.9 | 181.0 | 3.88× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,191.7 | 820.8 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,667.0 | 3.90× faster |
| stack | 3 elements | 1,246.7 | 319.6 | 3.90× faster |
| isneginf | 1,024 elements | 1,139.4 | 291.5 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,558.4 | 6,531.2 | 3.91× faster |
| ravel multi index | 3 elements | 588.5 | 150.2 | 3.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,652.1 | 420.9 | 3.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| expand dims | 3 elements | 910.6 | 231.7 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 333.0 | 3.94× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,187.5 | 808.3 | 3.94× faster |
| around | 1,024 elements | 777.3 | 197.1 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.1 | 400.0 | 3.95× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 854.5 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.0 | 1,375.0 | 3.97× faster |
| expand dims | 1,024 elements | 917.9 | 230.6 | 3.98× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| Output reuse: greater equal | 512 × 3, float64 | 964.5 | 241.7 | 3.99× faster |
| Output reuse: equal | 512 × 3, float64 | 964.6 | 241.7 | 3.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 541.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 241.7 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,375.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,542.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.9 | 112.5 | 4.03× faster |
| round | 1,024 elements | 777.2 | 192.5 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.5 | 1,542.0 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.8 | 124.9 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,520.5 | 4.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,108.3 | 272.9 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,770.5 | 1,417.0 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,500.0 | 4.08× faster |
| ptp | 1,024 elements | 1,484.4 | 363.5 | 4.08× faster |
| integer divide | 3 elements, int64 | 532.4 | 130.3 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.0 | 132.9 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 875.0 | 4.09× faster |
| bincount | 1,024 elements | 1,521.5 | 371.3 | 4.10× faster |
| broadcast shapes | 3 elements | 770.6 | 187.9 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.6 | 400.0 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,000.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,395.5 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,042.0 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.1 | 126.4 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.0 | 126.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| broadcast shapes | 1,024 elements | 777.3 | 187.7 | 4.14× faster |
| integer true divide | 3 elements, int64 | 540.4 | 130.2 | 4.15× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.0 | 126.1 | 4.16× faster |
| argmax | 1,024 elements | 1,268.5 | 305.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 875.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.4 | 126.3 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 458.0 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 543.9 | 130.0 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,632.9 | 4,688.6 | 4.19× faster |
| cumsum | 1,024 elements | 4,379.6 | 1,045.4 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.1 | 129.9 | 4.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| Array method: sum | 3 elements | 376.4 | 88.8 | 4.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.4 | 123.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 270.9 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.9 | 122.2 | 4.26× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.7 | 119.8 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| Array method: mean | 1,024 elements | 1,359.2 | 318.5 | 4.27× faster |
| identity | 2 × 2 | 904.8 | 211.7 | 4.27× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 150.0 | 4.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 266.7 | 4.28× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.5 | 121.9 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.4 | 491.7 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 187.5 | 4.29× faster |
| interp.unordered | 3 elements | 500.6 | 116.7 | 4.29× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 183.4 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 479.2 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,250.0 | 4.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,208.0 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,908.3 | 4,620.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 139.6 | 4.33× faster |
| integer operator.true divide | 3 elements, int64 | 538.6 | 124.3 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 625.0 | 4.33× faster |
| Arguments: take clip | 512 × 3, float64 | 4,447.9 | 1,025.0 | 4.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,429.1 | 329.2 | 4.34× faster |
| array split | 1,024 elements | 3,483.1 | 802.3 | 4.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,150.0 | 954.1 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 291.5 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 917.0 | 4.36× faster |
| interp | 3 elements | 499.2 | 114.4 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,083.0 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.0 | 121.8 | 4.39× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.5 | 124.1 | 4.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.4 | 183.4 | 4.41× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.9 | 123.4 | 4.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.0 | 123.4 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 334.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| split | 1,024 elements | 3,797.7 | 857.1 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 462.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 625.0 | 4.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,917.0 | 875.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,937.5 | 875.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 833.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,209.0 | 4.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 917.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,964.5 | 1,091.7 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| array split | 3 elements | 3,020.4 | 660.8 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.5 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| broadcast to | 1,024 elements | 1,391.7 | 303.8 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| broadcast to | 3 elements | 1,390.4 | 303.1 | 4.59× faster |
| indices | 32 × 32 | 2,006.2 | 436.3 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,729.5 | 375.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 167.0 | 4.61× faster |
| where | 3 elements | 521.6 | 112.8 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 2,208.0 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,354.2 | 291.7 | 4.64× faster |
| ones like | 1,024 elements | 852.9 | 183.5 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,793.7 | 1,454.1 | 4.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 779.1 | 166.7 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,562.5 | 333.5 | 4.69× faster |
| full | 3 elements | 470.4 | 100.4 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,522.9 | 325.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.7 | 456.3 | 4.69× faster |
| split | 3 elements | 3,303.8 | 703.5 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 416.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| matmul | 3 elements | 512.2 | 108.7 | 4.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,572.9 | 545.9 | 4.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,124.5 | 875.0 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 583.0 | 4.72× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 477.0 | 4.72× faster |
| meshgrid | two 3-element vectors | 5,755.0 | 1,218.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,667.0 | 562.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 875.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 541.5 | 4.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| amin | 1,024 elements | 926.2 | 193.8 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.5 | 875.0 | 4.79× faster |
| zeros like | 1,024 elements | 793.9 | 165.8 | 4.79× faster |
| full like | 3 elements | 574.8 | 120.0 | 4.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 917.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,720.8 | 6,781.3 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.9 | 91.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 806.2 | 166.7 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 1,004.1 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 166.7 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 2,645.0 | 544.4 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,131.2 | 437.5 | 4.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,010.4 | 6,756.2 | 4.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.0 | 92.9 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.0 | 584.0 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.5 | 93.2 | 4.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| nonzero | 1,024 elements | 2,395.0 | 487.1 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,877.1 | 583.3 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.8 | 89.4 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D vector addition | existing row, tuple as left operand | 455.0 | 91.8 | 4.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.4 | 90.8 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 812.5 | 4.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.0 | 584.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.2 | 92.7 | 5.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 452.4 | 90.3 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D vector addition | existing row, tuple as right operand | 452.1 | 90.2 | 5.01× faster |
| std | 1,024 elements | 5,347.9 | 1,064.4 | 5.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 479.5 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,417.0 | 875.0 | 5.05× faster |
| vecdot | 3 elements | 461.0 | 91.3 | 5.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 395.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.9 | 94.2 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 583.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,837.5 | 558.4 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| sum | 1,024 elements | 1,066.1 | 209.6 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,704.1 | 5,835.4 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 480.2 | 94.2 | 5.10× faster |
| repeat | 3 elements | 574.0 | 112.3 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,708.0 | 333.0 | 5.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,637.5 | 318.8 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 875.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.2 | 90.6 | 5.15× faster |
| 3D vector addition | existing row, tuple as left operand | 478.5 | 92.9 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,917.0 | 1,916.0 | 5.18× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,813.0 | 1,895.5 | 5.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,021.0 | 583.5 | 5.18× faster |
| rad2deg | 1,024 elements | 1,269.8 | 244.9 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 417.0 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 495.7 | 95.3 | 5.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,277.1 | 437.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| degrees | 1,024 elements | 1,272.6 | 243.5 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,521.0 | 291.0 | 5.23× faster |
| Output reuse: stack | 512 × 3, float64 | 6,154.2 | 1,175.0 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,277.1 | 5,779.2 | 5.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.8 | 90.6 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| 3D vector addition | existing row, tuple as right operand | 475.7 | 90.5 | 5.26× faster |
| clip | 1,024 elements | 1,876.3 | 356.9 | 5.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 477.5 | 90.7 | 5.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 584.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,827.1 | 345.8 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 302.5 | 57.2 | 5.29× faster |
| amax | 1,024 elements | 925.6 | 175.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,854.2 | 537.5 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 329.2 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 834.0 | 5.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,625.0 | 1,042.0 | 5.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,508.4 | 279.1 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,770.5 | 5.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,518.7 | 279.1 | 5.44× faster |
| Array method: any | 1,024 elements | 1,107.5 | 203.5 | 5.44× faster |
| Array method: all | 3 elements | 651.9 | 119.6 | 5.45× faster |
| random.randint | 1,024 elements | 8,392.1 | 1,535.0 | 5.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,791.5 | 5.49× faster |
| zeros like: dtype=int | 8 elements | 710.4 | 129.2 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 710.4 | 129.2 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 710.4 | 129.2 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 625.0 | 5.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 458.0 | 5.55× faster |
| interp.unordered | 1,024 elements | 51,948.5 | 9,325.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 1,000.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,570.2 | 637.3 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 416.5 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.5 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 133.4 | 5.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,441.6 | 433.3 | 5.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 458.0 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,037.5 | 533.4 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 562.5 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 770.8 | 5.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 625.0 | 5.73× faster |
| deg2rad | 1,024 elements | 1,272.4 | 221.5 | 5.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,197.9 | 208.4 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.7 | 1,150.0 | 5.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 375.0 | 5.78× faster |
| tile | 1,024 elements | 1,869.2 | 323.3 | 5.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 500.0 | 5.79× faster |
| fabs | 1,024 elements | 1,262.9 | 217.9 | 5.80× faster |
| argmax | 3 elements | 594.4 | 102.5 | 5.80× faster |
| argmin | 3 elements | 592.3 | 101.9 | 5.81× faster |
| radians | 1,024 elements | 1,269.4 | 217.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,114.6 | 533.3 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 542.0 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.5 | 5.86× faster |
| searchsorted | 3 elements | 554.6 | 94.6 | 5.86× faster |
| argwhere | 1,024 elements | 3,759.7 | 638.8 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.2 | 200.0 | 5.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.5 | 500.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 584.0 | 5.92× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 295.8 | 5.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,827.0 | 1,304.2 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,208.3 | 366.7 | 6.02× faster |
| Array method: mean | 3 elements | 1,192.1 | 197.9 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,173.0 | 360.4 | 6.03× faster |
| unique: return index | 512 elements | 13,658.4 | 2,262.5 | 6.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 395.8 | 6.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| inner | 3 elements | 460.0 | 75.4 | 6.10× faster |
| operator.matmul | 3 elements | 505.8 | 82.9 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,292.0 | 375.0 | 6.11× faster |
| linspace: dtype=int64 | 512 samples | 3,727.0 | 606.2 | 6.15× faster |
| hstack | 3 elements | 821.0 | 133.4 | 6.15× faster |
| Output reuse: prod | 8 × 3, float64 | 1,129.2 | 183.4 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.4 | 412.5 | 6.21× faster |
| Output reuse: amax | 8 × 3, float64 | 1,210.4 | 193.8 | 6.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,125.0 | 500.0 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,108.3 | 177.1 | 6.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,958.0 | 792.0 | 6.26× faster |
| around | 3 elements | 614.6 | 97.7 | 6.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,312.5 | 208.5 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 731.7 | 116.0 | 6.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,896.0 | 459.0 | 6.31× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 145.8 | 6.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,187.5 | 500.0 | 6.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 931.2 | 145.9 | 6.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 1,360.5 | 6.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,625.0 | 254.1 | 6.40× faster |
| dot | 3 elements | 361.6 | 56.5 | 6.40× faster |
| 3D vector dot product | pre-existing rows | 361.7 | 56.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 416.5 | 6.45× faster |
| unique: return index | 8 elements | 2,587.5 | 400.0 | 6.47× faster |
| mean | 1,024 elements | 1,549.2 | 239.0 | 6.48× faster |
| 2D vector dot product | pre-existing rows | 362.3 | 55.8 | 6.49× faster |
| Output reuse: logical or | 8 × 3, float64 | 929.2 | 141.7 | 6.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.0 | 791.0 | 6.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 708.0 | 6.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 175.0 | 6.64× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 175.0 | 6.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 458.0 | 6.69× faster |
| diagflat | 32 elements | 2,525.8 | 377.1 | 6.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 262.5 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 458.0 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 395.5 | 6.74× faster |
| ones | 3 elements | 541.0 | 79.9 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 625.0 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,220.8 | 179.2 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 658.4 | 6.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 395.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 334.0 | 6.86× faster |
| Arguments: unique options | 512 elements | 20,131.2 | 2,933.3 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 459.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 292.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 417.0 | 6.99× faster |
| ones like | 3 elements | 686.5 | 98.1 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 416.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,500.0 | 212.5 | 7.06× faster |
| isclose | 1,024 elements | 9,463.1 | 1,337.7 | 7.07× faster |
| round | 3 elements | 596.0 | 84.2 | 7.08× faster |
| 3D vector squared length | pre-existing rows | 381.0 | 53.7 | 7.09× faster |
| squared length | 3 elements | 380.5 | 53.6 | 7.10× faster |
| linspace: dtype=int64 | 8 samples | 2,993.7 | 420.9 | 7.11× faster |
| argmin | 1,024 elements | 1,266.5 | 177.7 | 7.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| 2D vector squared length | pre-existing rows | 380.4 | 53.1 | 7.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,666.5 | 1,625.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.5 | 458.0 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.5 | 7.19× faster |
| linspace: dtype=bool | 512 samples | 3,404.2 | 470.9 | 7.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 112.5 | 7.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,479.2 | 341.7 | 7.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,816.6 | 1,754.2 | 7.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,792.0 | 792.0 | 7.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,466.6 | 333.4 | 7.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| outer | 3 elements | 1,052.5 | 141.5 | 7.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,023.0 | 137.5 | 7.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 1,687.5 | 7.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,556.3 | 1,683.4 | 7.46× faster |
| allclose | 1,024 elements | 10,431.5 | 1,397.5 | 7.46× faster |
| isposinf | 1,024 elements | 1,454.0 | 191.0 | 7.61× faster |
| linspace: dtype=float64 | 8 samples | 2,608.3 | 341.7 | 7.63× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,495.8 | 195.9 | 7.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,847.9 | 372.9 | 7.64× faster |
| cumsum | 3 elements | 830.8 | 108.5 | 7.66× faster |
| Array protocol: contains | 1,024 int64 elements | 1,145.6 | 149.1 | 7.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 125.0 | 7.70× faster |
| ptp | 3 elements | 1,302.3 | 169.0 | 7.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,843.7 | 2,704.2 | 7.71× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 708.0 | 7.77× faster |
| nansum | 1,024 elements, finite/NaN | 4,088.3 | 523.1 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 250.0 | 7.83× faster |
| Arguments: interp period | 8 elements | 5,416.7 | 687.5 | 7.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 417.0 | 7.89× faster |
| squared distance | 3 elements | 620.6 | 78.4 | 7.92× faster |
| random.uniform | 3 elements | 1,056.9 | 132.7 | 7.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| outer | 1,024 elements | 8,456.0 | 1,046.5 | 8.08× faster |
| isneginf | 3 elements | 775.4 | 95.8 | 8.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 623.9 | 76.6 | 8.14× faster |
| zeros like | 3 elements | 633.2 | 77.1 | 8.21× faster |
| diagflat | 3 elements | 2,207.3 | 268.5 | 8.22× faster |
| linspace: endpoint=False | 512 samples | 2,616.7 | 316.7 | 8.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,620.8 | 195.9 | 8.27× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.6 | 116.7 | 8.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,625.0 | 195.9 | 8.30× faster |
| linspace: retstep=True | 512 samples | 2,841.6 | 341.7 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| prod | 3 elements | 834.4 | 100.0 | 8.34× faster |
| cross | 1,024 × 3 | 14,910.8 | 1,787.0 | 8.34× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.7 | 500.0 | 8.38× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,433.4 | 645.8 | 8.41× faster |
| cumprod | 3 elements | 797.8 | 94.7 | 8.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,604.0 | 1,375.0 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 375.0 | 8.44× faster |
| 2D vector squared distance | pre-existing rows | 623.2 | 73.8 | 8.44× faster |
| indices | 2 × 2 | 1,462.9 | 173.1 | 8.45× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,129.1 | 133.4 | 8.46× faster |
| any | 3 elements | 1,065.8 | 125.2 | 8.51× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.2 | 8.51× faster |
| linspace: dtype=bool | 8 samples | 2,770.8 | 325.0 | 8.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,245.9 | 145.9 | 8.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,110.5 | 354.2 | 8.78× faster |
| linspace: endpoint=False | 8 samples | 2,208.4 | 250.0 | 8.83× faster |
| linspace: retstep=True | 8 samples | 2,433.3 | 272.9 | 8.92× faster |
| interp.periodic | 3 elements | 5,170.2 | 575.0 | 8.99× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 427.0 | 9.15× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.6 | 112.5 | 9.26× faster |
| distance | 3 elements | 955.2 | 102.6 | 9.31× faster |
| 3D vector distance | pre-existing rows | 956.7 | 102.7 | 9.32× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,204.2 | 129.1 | 9.33× faster |
| linspace | 1,024 elements | 2,971.9 | 312.7 | 9.50× faster |
| amax | 3 elements | 827.7 | 86.4 | 9.58× faster |
| amin | 3 elements | 827.8 | 86.4 | 9.58× faster |
| sum | 3 elements | 855.9 | 88.9 | 9.63× faster |
| 2D vector distance | pre-existing rows | 960.9 | 99.6 | 9.65× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,181.2 | 225.0 | 9.69× faster |
| clip | 3 elements | 1,152.9 | 116.9 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,187.0 | 625.0 | 9.90× faster |
| roll | 1,024 elements | 3,398.5 | 342.7 | 9.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,195.8 | 220.9 | 9.94× faster |
| Output reuse: mean | 8 × 3, float64 | 2,054.2 | 200.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| isposinf | 3 elements | 1,000.4 | 96.3 | 10.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 175.0 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.5 | 583.5 | 10.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 229.5 | 10.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 584.0 | 10.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.5 | 604.5 | 10.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,654.2 | 154.2 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,397.9 | 679.1 | 10.89× faster |
| linalg.norm | 3 elements | 675.3 | 61.7 | 10.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,396.0 | 583.0 | 10.97× faster |
| 3D vector length (norm) | pre-existing rows | 683.5 | 61.7 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.0 | 583.0 | 11.11× faster |
| 2D vector length (norm) | pre-existing rows | 679.5 | 60.7 | 11.19× faster |
| mean | 3 elements | 1,351.5 | 120.6 | 11.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,075.8 | 180.0 | 11.53× faster |
| random.randint | 3 elements | 2,174.8 | 188.5 | 11.54× faster |
| any | 1,024 elements | 1,455.2 | 124.0 | 11.74× faster |
| interp | 1,024 elements | 4,850.2 | 405.6 | 11.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,483.3 | 120.9 | 12.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,208.3 | 1,233.4 | 12.33× faster |
| all | 3 elements | 1,056.2 | 84.6 | 12.48× faster |
| unique: return counts | 8 elements | 4,410.5 | 350.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 458.5 | 12.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,564.6 | 200.0 | 12.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,896.0 | 458.0 | 12.87× faster |
| determinant | 3 × 3 | 1,424.5 | 110.2 | 12.93× faster |
| roll | 3 elements | 3,195.2 | 246.2 | 12.98× faster |
| Output reuse: var | 8 × 3, float64 | 5,085.4 | 391.7 | 12.98× faster |
| linalg.det | 3 × 3 | 1,441.8 | 110.2 | 13.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,708.3 | 2,325.0 | 13.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,602.1 | 568.7 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,166.5 | 458.0 | 13.46× faster |
| Output reuse: std | 8 × 3, float64 | 5,404.2 | 400.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| argwhere | 3 elements | 1,259.0 | 91.3 | 13.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,297.9 | 2,254.2 | 13.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| tile | 3 elements | 1,622.1 | 115.8 | 14.01× faster |
| linspace | 3 elements | 2,270.0 | 161.6 | 14.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,875.0 | 133.3 | 14.07× faster |
| normalize | 3 elements | 1,072.2 | 76.1 | 14.09× faster |
| Arguments: unique equal nan | 8 elements | 4,408.3 | 308.3 | 14.30× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,679.1 | 2,320.9 | 14.51× faster |
| 3D vector normalization | pre-existing rows | 1,106.5 | 76.2 | 14.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,146.0 | 417.0 | 14.74× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,954.2 | 2,300.0 | 14.76× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,641.7 | 1,870.8 | 14.78× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,666.7 | 1,870.8 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,106.3 | 74.5 | 14.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,208.0 | 417.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.5 | 333.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 333.0 | 15.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.2 | 154.2 | 15.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 354.5 | 15.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,000.0 | 1,845.8 | 15.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,952.1 | 1,841.7 | 15.18× faster |
| Arguments: unique options | 8 elements | 7,604.1 | 491.6 | 15.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,868.8 | 441.7 | 15.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.0 | 375.0 | 15.55× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,791.7 | 816.7 | 15.66× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,220.8 | 329.2 | 15.86× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,793.7 | 1,612.5 | 16.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.5 | 333.0 | 16.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,931.2 | 1,608.3 | 16.12× faster |
| nanmin | 3 elements, finite/NaN | 1,495.2 | 91.3 | 16.38× faster |
| Arguments: var correction | 8 × 3, float64 | 5,131.3 | 312.5 | 16.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,269.4 | 1,660.2 | 16.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,521.0 | 333.0 | 16.58× faster |
| random.seed | seed value | 1,514.8 | 91.3 | 16.59× faster |
| nanmax | 3 elements, finite/NaN | 1,498.1 | 89.6 | 16.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.5 | 333.0 | 16.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,641.7 | 1,575.0 | 16.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,808.3 | 1,575.0 | 17.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,112.5 | 300.0 | 17.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 333.5 | 17.37× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,547.9 | 316.7 | 17.52× faster |
| Arguments: std correction | 8 × 3, float64 | 5,425.0 | 306.3 | 17.71× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,393.8 | 300.0 | 17.98× faster |
| Array protocol: contains | 3 int64 elements | 957.3 | 50.5 | 18.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,758.3 | 691.7 | 19.89× faster |
| unique | 3 elements | 3,875.0 | 181.0 | 21.41× faster |
| std | 3 elements | 4,594.8 | 169.2 | 27.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,685.4 | 570.8 | 27.48× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,168.1 | 1,301.0 | 28.57× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,985.4 | 608.3 | 29.57× faster |
| unique: axis=0, return index | 8 × 2 | 12,997.9 | 439.6 | 29.57× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,818.8 | 5,408.3 | 31.77× faster |
| unique: axis=0, return counts | 512 × 2 | 126,168.7 | 3,931.3 | 32.09× faster |
| unique: axis=0, return counts | 8 × 2 | 14,791.6 | 445.8 | 33.18× faster |
| isclose | 3 elements | 7,238.8 | 211.0 | 34.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,604.2 | 3,977.1 | 35.35× faster |
| unique: axis=0, return index | 512 × 2 | 133,754.2 | 3,375.0 | 39.63× faster |
| allclose | 3 elements | 8,092.5 | 120.2 | 67.33× faster |
| cross | 3 elements | 9,498.0 | 80.5 | 117.99× faster |
| 3D vector cross product | pre-existing rows | 9,580.2 | 80.6 | 118.86× faster |
| Array protocol: repr | 3 int64 elements | 10,195.6 | 81.8 | 124.64× faster |
| coplanar | 4 points | 11,556.3 | 51.7 | 223.53× faster |
| coplanar | 1,024 points | 689,829.0 | 1,073.1 | 642.84× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 02:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **4.65× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,751.7 | 2,837.7 | 1.03× slower |
| Array method: reshape **NumPy wins** | 1,024 elements | 144.0 | 148.2 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 312.5 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,964.6 | 4,029.2 | 1.02× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 3 elements | 59.2 | 59.2 | same speed |
| ascontiguousarray | 1,024 elements | 59.2 | 59.2 | same speed |
| asarray | 1,024 elements | 58.8 | 58.7 | 1.00× faster |
| asarray | 3 elements | 58.8 | 58.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 209.2 | 207.9 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,937.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.9 | 11,850.0 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 205.5 | 196.8 | 1.04× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.4 | 101.1 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,667.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,828.7 | 10,652.1 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,854.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,446.5 | 46,581.5 | 1.13× faster |
| Array method: ravel | 3 elements | 97.2 | 86.0 | 1.13× faster |
| Array method: ravel | 1,024 elements | 97.2 | 86.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,111.5 | 58,000.2 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,506.0 | 51,082.9 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.7 | 1,081.2 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,500.0 | 1.16× faster |
| Array method: reshape | 3 elements | 144.1 | 123.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,707.1 | 38,342.1 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 152.3 | 129.2 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,250.0 | 18,875.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,042.0 | 18,625.0 | 1.18× faster |
| Array method: transpose | 3 elements | 153.8 | 129.4 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 770.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 345.9 | 1.19× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,743.8 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,270.9 | 5,137.5 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| arcsinh | 1,024 elements | 7,267.5 | 5,854.2 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.5 | 134.2 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,737.5 | 5,362.5 | 1.26× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.1 | 102.9 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 587.5 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 7,375.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.5 | 1.30× faster |
| vecdot | 1,024 elements | 613.5 | 470.0 | 1.31× faster |
| zeros | 1,024 elements | 241.6 | 183.7 | 1.32× faster |
| squeeze | 1 × 3 | 195.2 | 147.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 1,750.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,125.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,516.7 | 11,629.2 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,493.8 | 11,608.3 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,770.5 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 329.1 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,683.4 | 11,656.3 | 1.35× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 2,787.5 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 1,770.5 | 1.35× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 520.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.6 | 1,085.8 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,181.2 | 866.6 | 1.36× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 229.1 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,687.5 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,834.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,604.5 | 7,000.0 | 1.37× faster |
| float64 | scalar 1,024 | 84.8 | 61.5 | 1.38× faster |
| left shift | 1,024 elements | 464.1 | 336.4 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,750.0 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 195.8 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 509.0 | 367.9 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 7,458.0 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,125.0 | 1.39× faster |
| right shift | 1,024 elements | 494.8 | 355.3 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,458.0 | 6,791.0 | 1.39× faster |
| float64 | scalar 3 | 84.8 | 60.8 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 510.9 | 365.7 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,209.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,675.0 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 229.2 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 562.5 | 1.42× faster |
| operator.right shift | 1,024 elements | 504.8 | 353.3 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,667.0 | 1,166.0 | 1.43× faster |
| divide | 1,024 elements | 488.1 | 341.4 | 1.43× faster |
| true divide | 1,024 elements | 488.4 | 341.3 | 1.43× faster |
| operator.left shift | 1,024 elements | 478.0 | 333.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 229.2 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 6,208.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,229.5 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,937.5 | 6,208.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| nvarray | 1,024 elements | 241.3 | 166.9 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,054.3 | 1,420.4 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 820.8 | 566.7 | 1.45× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 175.0 | 1.45× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 214.6 | 1.46× faster |
| log | 1,024 elements | 3,185.2 | 2,180.2 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,220.9 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 179.2 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 139.0 | 94.4 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 792.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 308.3 | 208.4 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,602.8 | 1,083.1 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,333.5 | 1.48× faster |
| frombuffer.writable | 3 elements | 139.8 | 94.4 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,598.8 | 1,079.3 | 1.48× faster |
| sqrt | 1,024 elements | 594.8 | 401.5 | 1.48× faster |
| empty | 1,024 elements | 142.7 | 96.3 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 233.3 | 1.48× faster |
| nvarray | 3 elements | 122.4 | 82.4 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,702.1 | 2,487.5 | 1.49× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| zeros | 3 elements | 123.5 | 82.5 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 291.7 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 225.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 550.0 | 1.50× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,333.0 | 1.50× faster |
| logical xor | 1,024 elements | 969.2 | 645.8 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 8,187.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 166.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 166.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 212.5 | 1.51× faster |
| atleast 1d | 3 elements | 160.0 | 105.8 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,350.0 | 891.6 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| cos | 1,024 elements | 2,851.4 | 1,875.7 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,122.9 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 8,334.0 | 1.52× faster |
| empty | 3 elements | 117.8 | 77.1 | 1.53× faster |
| flip | 1,024 elements | 271.5 | 177.3 | 1.53× faster |
| maximum | 1,024 elements | 500.8 | 326.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,791.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| sin | 1,024 elements | 2,770.9 | 1,801.9 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| flip | 3 elements | 272.1 | 176.9 | 1.54× faster |
| atleast 1d | 1,024 elements | 163.8 | 106.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 1,750.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 2,229.5 | 1.55× faster |
| repeat | 1,024 elements | 1,274.6 | 821.2 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.0 | 7,792.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 7,604.5 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| log2 | 1,024 elements | 3,300.4 | 2,114.8 | 1.56× faster |
| iterable | 3 elements | 92.5 | 59.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.5 | 1,333.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.5 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,708.5 | 6,208.0 | 1.56× faster |
| minimum | 1,024 elements | 501.4 | 319.7 | 1.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 658.4 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,084.0 | 1,958.5 | 1.57× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 216.7 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,208.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,042.0 | 1,292.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 2,042.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,937.5 | 1.59× faster |
| array | 3 elements | 222.0 | 139.4 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 906.2 | 566.6 | 1.60× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 266.7 | 1.61× faster |
| isnan | 1,024 elements | 378.1 | 234.2 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,202.0 | 3,220.8 | 1.62× faster |
| sqrt out | 512 elements | 418.8 | 258.3 | 1.62× faster |
| isinf | 1,024 elements | 377.9 | 232.9 | 1.62× faster |
| Output reuse: negative | 512 × 3, float64 | 439.6 | 270.9 | 1.62× faster |
| Array method: copy | 1,024 elements | 337.8 | 207.9 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 8,333.5 | 1.63× faster |
| iterable | 1,024 elements | 96.9 | 59.4 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,354.5 | 1.63× faster |
| pow | 3 elements | 273.2 | 167.2 | 1.63× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,770.8 | 1.63× faster |
| power | 3 elements | 273.2 | 166.8 | 1.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,333.5 | 1.64× faster |
| log10 | 1,024 elements | 3,572.7 | 2,180.2 | 1.64× faster |
| Array method: flatten | 1,024 elements | 347.9 | 212.2 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,104.5 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 270.9 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,887.5 | 1,146.0 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,110.5 | 1,279.2 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,850.0 | 1.65× faster |
| Array method: flatten | 3 elements | 173.9 | 105.3 | 1.65× faster |
| var | 1,024 elements | 5,090.0 | 3,072.9 | 1.66× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.8 | 162.5 | 1.67× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 162.5 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| expm1 | 1,024 elements | 3,231.3 | 1,932.5 | 1.67× faster |
| sinh | 1,024 elements | 3,494.0 | 2,083.1 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.2 | 195.9 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 435.5 | 258.4 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.0 | 6,208.5 | 1.69× faster |
| frombuffer | 3 elements | 157.3 | 93.1 | 1.69× faster |
| var | 3 elements | 4,314.4 | 2,553.1 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 258.3 | 1.69× faster |
| frombuffer | 1,024 elements | 156.7 | 92.5 | 1.69× faster |
| Array method: copy | 3 elements | 170.1 | 100.0 | 1.70× faster |
| ndim | 3 elements | 120.2 | 70.6 | 1.70× faster |
| square | 3 elements | 232.5 | 136.5 | 1.70× faster |
| square | 1,024 elements | 398.5 | 233.1 | 1.71× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 258.3 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.8 | 216.7 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 579.1 | 337.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,004.1 | 5,772.9 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 375.0 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 375.0 | 1.73× faster |
| arccos | 1,024 elements | 4,176.6 | 2,388.5 | 1.75× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 250.0 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,556.3 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 370.9 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,625.0 | 1.75× faster |
| around.decimals | 1,024 elements | 1,942.1 | 1,106.3 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,043.4 | 1,729.6 | 1.76× faster |
| trunc | 3 elements | 236.2 | 134.2 | 1.76× faster |
| ndim | 1,024 elements | 123.3 | 70.0 | 1.76× faster |
| trunc | 1,024 elements | 406.5 | 230.6 | 1.76× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 387.5 | 1.76× faster |
| sin out | 512 elements | 1,770.8 | 997.9 | 1.77× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,079.1 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 170.9 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 727.1 | 408.4 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 958.5 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,021.0 | 6,167.0 | 1.79× faster |
| logical not | 1,024 elements | 633.8 | 354.3 | 1.79× faster |
| integer add | 1,024 elements, int64 | 453.2 | 252.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 3,250.0 | 1.80× faster |
| round.decimals | 1,024 elements | 1,954.8 | 1,085.8 | 1.80× faster |
| where(condition): 1d | 8 elements | 262.5 | 145.8 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 191.7 | 1.80× faster |
| isfinite | 1,024 elements | 365.8 | 202.7 | 1.80× faster |
| linalg.norm | 1,024 elements | 816.6 | 451.8 | 1.81× faster |
| arctan | 1,024 elements | 3,981.0 | 2,195.2 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 917.0 | 1.82× faster |
| multiply | 1,024 elements | 458.8 | 252.3 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| subtract | 1,024 elements | 459.0 | 252.2 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 451.9 | 247.7 | 1.82× faster |
| arange | 1,024 elements | 428.5 | 234.8 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,208.0 | 1.83× faster |
| fmin | 1,024 elements | 499.2 | 272.5 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 329.2 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| concatenate | 1,024 elements | 687.9 | 372.1 | 1.85× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.5 | 1,917.0 | 1.86× faster |
| fmax | 1,024 elements | 496.2 | 266.9 | 1.86× faster |
| remainder | 3 elements | 275.6 | 148.1 | 1.86× faster |
| mod | 3 elements | 275.2 | 147.8 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 160.5 | 1.87× faster |
| add | 1,024 elements | 474.4 | 253.6 | 1.87× faster |
| diagonal | 32 × 32 | 401.7 | 214.2 | 1.88× faster |
| integer less | 1,024 elements, int64 | 433.6 | 231.2 | 1.88× faster |
| sin out | 8 elements | 266.7 | 141.6 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 2,395.5 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,875.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 827.1 | 437.5 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,104.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 458.3 | 241.6 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.6 | 166.7 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.6 | 244.1 | 1.90× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 3,491.7 | 1.91× faster |
| integer operator.add | 1,024 elements, int64 | 468.6 | 245.7 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 812.5 | 1.91× faster |
| tan | 1,024 elements | 3,562.8 | 1,866.6 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 6,916.0 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| bitwise and | 1,024 elements | 453.3 | 236.9 | 1.91× faster |
| bitwise or | 1,024 elements | 451.0 | 235.5 | 1.92× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 206.3 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,062.5 | 1.92× faster |
| diagonal | 1 × 3 | 409.8 | 213.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,104.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.5 | 1.93× faster |
| bitwise xor | 1,024 elements | 453.9 | 235.2 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,791.5 | 1.93× faster |
| rint | 1,024 elements | 393.8 | 204.0 | 1.93× faster |
| fmin.different | 1,024 elements | 481.5 | 249.2 | 1.93× faster |
| normalize | 1,024 elements | 1,459.4 | 752.0 | 1.94× faster |
| log1p | 1,024 elements | 4,581.2 | 2,359.6 | 1.94× faster |
| Array method: astype | 3 elements | 212.6 | 109.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.5 | 433.3 | 1.95× faster |
| arange | 3 elements | 259.3 | 133.1 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 727.4 | 372.8 | 1.95× faster |
| fromiter | 3 elements | 354.8 | 181.7 | 1.95× faster |
| atleast 2d | 1,024 elements | 303.1 | 155.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,792.0 | 1.95× faster |
| size | 1,024 elements | 145.0 | 74.2 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 277.1 | 1.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 287.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,042.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| bincount | 3 elements | 236.0 | 120.4 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 212.5 | 1.96× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 212.5 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 408.2 | 207.9 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 129.1 | 1.97× faster |
| empty like | 3 elements | 179.2 | 91.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,500.0 | 1.97× faster |
| atleast 2d | 3 elements | 305.6 | 154.8 | 1.97× faster |
| size | 3 elements | 146.3 | 74.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 2,354.5 | 1.98× faster |
| rad2deg | 3 elements | 228.5 | 115.2 | 1.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,500.0 | 1.99× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 237.5 | 1.99× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 472.9 | 237.5 | 1.99× faster |
| copysign | 3 elements | 257.7 | 129.4 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| fabs | 3 elements | 231.3 | 115.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 459.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 417.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,584.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,625.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 250.0 | 125.0 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 433.4 | 216.7 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.4 | 266.7 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 1,083.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| integer equal | 1,024 elements, int64 | 433.6 | 216.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| add | 3 elements | 261.1 | 130.3 | 2.00× faster |
| radians | 3 elements | 228.7 | 114.1 | 2.00× faster |
| degrees | 3 elements | 228.3 | 113.9 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.4 | 233.5 | 2.01× faster |
| integer greater | 1,024 elements, int64 | 435.4 | 217.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,791.5 | 5,875.0 | 2.01× faster |
| negative | 1,024 elements | 407.1 | 202.8 | 2.01× faster |
| operator.xor | 1,024 elements | 470.3 | 234.2 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.7 | 232.9 | 2.01× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.8 | 368.7 | 2.01× faster |
| absolute | 1,024 elements | 410.1 | 203.9 | 2.01× faster |
| subtract | 3 elements | 260.5 | 129.5 | 2.01× faster |
| operator.divmod | 1,024 elements | 2,243.3 | 1,113.9 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,667.0 | 5,792.0 | 2.01× faster |
| integer positive | 1,024 elements, int64 | 404.0 | 200.4 | 2.02× faster |
| integer divmod | 1,024 elements, int64 | 2,228.3 | 1,104.4 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 233.3 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,429.2 | 2,191.7 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 437.9 | 216.5 | 2.02× faster |
| signbit | 1,024 elements | 347.3 | 171.7 | 2.02× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 175.0 | 2.02× faster |
| integer absolute | 1,024 elements, int64 | 405.0 | 199.8 | 2.03× faster |
| deg2rad | 3 elements | 228.9 | 112.9 | 2.03× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 295.9 | 2.03× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 295.8 | 2.03× faster |
| arcsinh | 3 elements | 250.6 | 123.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,458.0 | 2.03× faster |
| multiply | 3 elements | 260.8 | 128.5 | 2.03× faster |
| fmin | 3 elements | 260.4 | 128.3 | 2.03× faster |
| fmax | 3 elements | 262.3 | 129.2 | 2.03× faster |
| copy | 1,024 elements | 443.1 | 218.1 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 258.3 | 2.03× faster |
| integer not equal | 1,024 elements, int64 | 441.7 | 216.9 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 1,084.0 | 2.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.0 | 113.8 | 2.04× faster |
| logical xor | 3 elements | 258.7 | 126.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,687.5 | 2,292.0 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 395.5 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 2,779.6 | 1,352.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 403.3 | 196.1 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,083.0 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 279.2 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,626.5 | 789.6 | 2.06× faster |
| logical or | 3 elements | 260.8 | 126.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,627.7 | 788.3 | 2.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.9 | 216.3 | 2.07× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 187.5 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,458.5 | 5,542.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,375.0 | 5,500.0 | 2.07× faster |
| integer operator.equal | 1,024 elements, int64 | 447.2 | 216.2 | 2.07× faster |
| Output reuse: add | 512 × 3, float64 | 604.1 | 291.7 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| floor divide | 3 elements | 273.9 | 132.2 | 2.07× faster |
| floor | 1,024 elements | 404.4 | 195.1 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,709.0 | 5,645.5 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 414.3 | 199.6 | 2.08× faster |
| pow | 1,024 elements | 7,680.2 | 3,696.4 | 2.08× faster |
| power | 1,024 elements | 7,679.7 | 3,695.5 | 2.08× faster |
| abs | 1,024 elements | 408.4 | 196.2 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,459.0 | 2.08× faster |
| integer operator.less | 1,024 elements, int64 | 450.9 | 216.3 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| ceil | 1,024 elements | 405.4 | 193.8 | 2.09× faster |
| divmod | 1,024 elements | 5,252.0 | 2,510.6 | 2.09× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| bitwise not | 1,024 elements | 403.2 | 191.9 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 120.8 | 2.10× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 120.8 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.2 | 216.2 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| integer operator.greater | 1,024 elements, int64 | 456.0 | 216.3 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 395.5 | 2.11× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 116.6 | 2.11× faster |
| reshape | 1,024 elements | 411.3 | 195.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| arcsin | 3 elements | 241.2 | 114.2 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,291.5 | 5,333.5 | 2.12× faster |
| arctan2 | 1,024 elements | 6,916.2 | 3,257.9 | 2.12× faster |
| invert | 1,024 elements | 406.1 | 191.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,835.5 | 7,916.7 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| divide | 3 elements | 253.2 | 118.9 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,216.6 | 1,979.2 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.4 | 216.8 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| bitwise invert | 1,024 elements | 407.8 | 190.8 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 1,354.5 | 2.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,808.4 | 845.9 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| true divide | 3 elements | 253.9 | 118.3 | 2.15× faster |
| log1p | 3 elements | 241.9 | 112.7 | 2.15× faster |
| sqrt out | 8 elements | 241.6 | 112.5 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 5,270.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,209.0 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 792.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 792.0 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 416.1 | 192.1 | 2.17× faster |
| sign | 1,024 elements | 978.6 | 451.7 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,791.5 | 5,437.5 | 2.17× faster |
| Arguments: reshape copy | 512 × 3, float64 | 904.1 | 416.7 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,875.0 | 4,083.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,416.5 | 4,791.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.0 | 4,125.0 | 2.18× faster |
| 3D vector subtraction | pre-existing rows | 275.4 | 126.5 | 2.18× faster |
| rint | 3 elements | 226.0 | 103.8 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| integer less | 3 elements, int64 | 257.8 | 118.3 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 5,229.5 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,375.0 | 5,208.5 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 334.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,708.0 | 4,437.5 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 413.5 | 189.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,667.0 | 4,417.0 | 2.19× faster |
| arctan | 3 elements | 240.4 | 109.8 | 2.19× faster |
| 2D vector subtraction | pre-existing rows | 273.8 | 125.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 209.0 | 2.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.0 | 126.4 | 2.19× faster |
| integer add | 3 elements, int64 | 257.2 | 117.1 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,479.5 | 4,771.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,395.5 | 4,270.5 | 2.20× faster |
| log10 | 3 elements | 238.1 | 108.1 | 2.20× faster |
| log2 | 3 elements | 237.3 | 107.7 | 2.20× faster |
| exp | 3 elements | 237.3 | 107.7 | 2.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.2 | 124.9 | 2.20× faster |
| fmin.different | 3 elements | 242.5 | 110.0 | 2.20× faster |
| sinh | 3 elements | 239.0 | 108.3 | 2.21× faster |
| 3D vector addition | pre-existing rows | 277.8 | 125.8 | 2.21× faster |
| expm1 | 3 elements | 237.7 | 107.5 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Array method: max | 1,024 elements | 467.8 | 211.3 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.9 | 127.3 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 116.6 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,416.5 | 4,250.0 | 2.22× faster |
| integer multiply | 3 elements, int64 | 257.7 | 116.3 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 415.5 | 187.5 | 2.22× faster |
| 2D vector addition | pre-existing rows | 276.8 | 124.9 | 2.22× faster |
| log | 3 elements | 234.2 | 105.6 | 2.22× faster |
| integer subtract | 3 elements, int64 | 256.6 | 115.5 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 112.5 | 2.22× faster |
| Array method: min | 1,024 elements | 468.4 | 210.7 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,760.0 | 1,686.5 | 2.23× faster |
| unique | 1,024 elements | 13,619.6 | 6,107.2 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.2 | 90.2 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,083.0 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 354.5 | 2.23× faster |
| Array method: all | 1,024 elements | 1,051.0 | 470.3 | 2.23× faster |
| less | 3 elements | 264.7 | 118.2 | 2.24× faster |
| logical and | 1,024 elements | 1,055.3 | 470.3 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 4,500.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| concatenate | 3 elements | 389.6 | 173.5 | 2.25× faster |
| arctan2 | 3 elements | 269.5 | 119.9 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,667.0 | 5,187.5 | 2.25× faster |
| Output reuse: isnan | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,042.0 | 4,458.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 443.8 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,666.0 | 5,167.0 | 2.26× faster |
| shape | 1,024 elements | 135.0 | 59.6 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,962.5 | 8,808.4 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,333.0 | 5,000.0 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,958.3 | 5,714.6 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,333.0 | 4,979.5 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.4 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,770.5 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| empty like | 1,024 elements | 206.5 | 90.4 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,508.1 | 1,968.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| minimum | 3 elements | 262.7 | 114.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,604.0 | 3,750.0 | 2.29× faster |
| operator.divmod | 3 elements | 612.7 | 267.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,584.0 | 1,125.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 256.9 | 111.8 | 2.30× faster |
| integer true divide | 1,024 elements, int64 | 1,585.5 | 688.9 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,791.5 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,587.2 | 689.3 | 2.30× faster |
| integer power | 3 elements, int64 | 256.9 | 111.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 958.0 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 541.6 | 2.31× faster |
| maximum | 3 elements | 262.6 | 113.7 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 1,208.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 1,791.0 | 2.31× faster |
| signbit | 3 elements | 228.3 | 98.5 | 2.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 2,908.3 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 1,167.0 | 2.32× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,031.2 | 5,612.5 | 2.32× faster |
| integer divmod | 3 elements, int64 | 597.6 | 257.3 | 2.32× faster |
| Arguments: var correction | 512 × 3, float64 | 13,000.0 | 5,591.6 | 2.32× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,208.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 875.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,589.3 | 679.1 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,425.0 | 5,731.3 | 2.34× faster |
| sin | 3 elements | 233.2 | 99.5 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 417.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 354.5 | 2.35× faster |
| vstack | 1,024 elements | 1,459.2 | 620.4 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,962.5 | 5,508.3 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,770.5 | 2.35× faster |
| integer floor divide | 3 elements, int64 | 256.0 | 108.7 | 2.36× faster |
| copy | 3 elements | 279.6 | 118.7 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 116.7 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| integer remainder | 3 elements, int64 | 256.6 | 108.6 | 2.36× faster |
| isnan | 3 elements | 235.6 | 99.6 | 2.37× faster |
| integer mod | 3 elements, int64 | 256.8 | 108.5 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,020.5 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 334.0 | 2.37× faster |
| arccos | 3 elements | 235.4 | 99.3 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 334.0 | 2.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 437.5 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.5 | 2.37× faster |
| tan | 3 elements | 234.2 | 98.6 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| isfinite | 3 elements | 234.0 | 98.5 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| isinf | 3 elements | 234.0 | 98.3 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,400.0 | 587.5 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 245.8 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,689.8 | 9,048.7 | 2.40× faster |
| integer negative | 3 elements, int64 | 227.0 | 94.6 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,917.0 | 3,708.5 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| hypot | 3 elements | 258.3 | 107.4 | 2.41× faster |
| Arguments: std correction | 512 × 3, float64 | 13,452.0 | 5,575.0 | 2.41× faster |
| cos | 3 elements | 236.5 | 97.9 | 2.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,535.4 | 5,602.0 | 2.42× faster |
| integer positive | 3 elements, int64 | 228.8 | 94.6 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,875.0 | 3,667.0 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 245.8 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 292.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,500.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| positive | 3 elements | 232.8 | 95.8 | 2.43× faster |
| logical and | 3 elements | 260.9 | 107.3 | 2.43× faster |
| left shift | 3 elements | 255.8 | 105.2 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 334.0 | 2.43× faster |
| integer operator.subtract | 3 elements, int64 | 269.3 | 110.7 | 2.43× faster |
| invert | 3 elements | 230.4 | 94.7 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,443.7 | 5,518.8 | 2.44× faster |
| reshape | 3 elements | 420.8 | 172.5 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| bitwise and | 3 elements | 255.7 | 104.7 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 834.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.4 | 912.5 | 2.45× faster |
| bitwise xor | 3 elements | 256.9 | 104.9 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 273.9 | 111.8 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 274.7 | 112.1 | 2.45× faster |
| bitwise or | 3 elements | 256.6 | 104.7 | 2.45× faster |
| sign | 3 elements | 234.6 | 95.5 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 100.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.5 | 3,500.0 | 2.46× faster |
| bitwise invert | 3 elements | 231.4 | 94.0 | 2.46× faster |
| 3D vector component-wise division | pre-existing rows | 270.9 | 109.9 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 627.1 | 254.2 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| right shift | 3 elements | 257.8 | 104.4 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| transpose | 1 × 3 | 237.3 | 95.6 | 2.48× faster |
| column stack | 1,024 elements | 1,837.9 | 740.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| integer abs | 3 elements, int64 | 229.5 | 92.3 | 2.49× faster |
| integer greater | 3 elements, int64 | 259.2 | 104.2 | 2.49× faster |
| integer equal | 3 elements, int64 | 256.8 | 103.1 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| integer less equal | 3 elements, int64 | 256.6 | 103.0 | 2.49× faster |
| bitwise not | 3 elements | 231.2 | 92.8 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,854.5 | 2.49× faster |
| integer absolute | 3 elements, int64 | 230.3 | 92.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 1,208.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.0 | 5,375.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| integer not equal | 3 elements, int64 | 258.4 | 103.0 | 2.51× faster |
| unique: return counts | 512 elements | 7,489.6 | 2,983.3 | 2.51× faster |
| transpose | 16 × 64 | 239.6 | 95.4 | 2.51× faster |
| 2D vector component-wise division | pre-existing rows | 269.4 | 107.2 | 2.51× faster |
| integer minimum | 3 elements, int64 | 256.6 | 102.1 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| squared distance | 1,024 elements | 977.2 | 388.3 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,562.5 | 3,797.9 | 2.52× faster |
| sqrt | 3 elements | 225.6 | 89.5 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,520.5 | 1,792.0 | 2.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 652.0 | 258.4 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| integer maximum | 3 elements, int64 | 255.8 | 101.3 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 312.5 | 2.53× faster |
| unravel index | 3 elements | 456.7 | 180.4 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 258.3 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 269.7 | 106.5 | 2.53× faster |
| logical not | 3 elements | 235.3 | 92.9 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 259.7 | 102.0 | 2.55× faster |
| count nonzero | 3 elements | 167.1 | 65.6 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.6 | 270.8 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 875.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,791.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,462.5 | 570.8 | 2.56× faster |
| nonzero | 3 elements | 338.5 | 132.1 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,089.6 | 425.0 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,870.9 | 2,672.9 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 875.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| result type | 3 elements | 134.3 | 52.2 | 2.57× faster |
| result type | 1,024 elements | 134.4 | 52.2 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| greater equal | 3 elements | 263.8 | 102.1 | 2.58× faster |
| not equal | 3 elements | 263.1 | 101.8 | 2.58× faster |
| greater | 3 elements | 263.7 | 102.0 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 266.2 | 102.8 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,125.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.5 | 1,750.0 | 2.60× faster |
| isscalar | 1,024 elements | 471.7 | 181.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,437.5 | 5,167.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 208.0 | 2.60× faster |
| less equal | 3 elements | 264.8 | 101.8 | 2.60× faster |
| integer operator.positive | 3 elements, int64 | 240.8 | 92.5 | 2.60× faster |
| equal | 3 elements | 265.4 | 101.8 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 237.8 | 90.8 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,209.0 | 2.62× faster |
| operator.floordiv | 3 elements | 275.0 | 104.8 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,083.0 | 4,979.5 | 2.63× faster |
| isscalar | 3 elements | 473.5 | 180.0 | 2.63× faster |
| integer operator.greater | 3 elements, int64 | 274.9 | 104.4 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 150.0 | 2.64× faster |
| integer operator.less | 3 elements, int64 | 274.8 | 104.1 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 1,104.5 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,667.0 | 4,417.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,104.5 | 4,958.5 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,243.8 | 1,983.3 | 2.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 366.7 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.0 | 2.65× faster |
| operator.right shift | 3 elements | 271.4 | 102.5 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 154.2 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,708.5 | 4,417.0 | 2.65× faster |
| integer operator.equal | 3 elements, int64 | 274.9 | 103.7 | 2.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 1,083.0 | 2.65× faster |
| integer operator.less equal | 3 elements, int64 | 275.3 | 103.7 | 2.65× faster |
| integer operator.not equal | 3 elements, int64 | 275.3 | 103.7 | 2.65× faster |
| negative | 3 elements | 233.0 | 87.7 | 2.66× faster |
| unravel index | 1,024 elements | 1,878.3 | 706.5 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D vector absolute value | pre-existing rows | 232.8 | 87.3 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 354.2 | 2.67× faster |
| abs | 3 elements | 234.4 | 87.7 | 2.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 364.6 | 2.67× faster |
| searchsorted | 1,024 elements | 8,114.8 | 3,034.4 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 241.3 | 90.2 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 275.1 | 102.8 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 979.5 | 2.68× faster |
| Output reuse: add | 8 × 3, float64 | 402.1 | 150.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| absolute | 3 elements | 235.5 | 87.7 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 237.4 | 88.4 | 2.69× faster |
| copysign | 1,024 elements | 701.5 | 261.2 | 2.69× faster |
| count nonzero | 1,024 elements | 513.3 | 191.0 | 2.69× faster |
| operator.xor | 3 elements | 276.2 | 102.7 | 2.69× faster |
| operator.left shift | 3 elements | 273.1 | 101.5 | 2.69× faster |
| integer remainder | 1,024 elements, int64 | 1,836.5 | 681.3 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,188.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 833.0 | 2.70× faster |
| 2D vector unary plus | pre-existing rows | 246.7 | 91.2 | 2.71× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.8 | 101.2 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 247.9 | 91.6 | 2.71× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.1 | 101.2 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,917.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,835.1 | 674.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,416.0 | 4,917.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 623.0 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,083.5 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 241.2 | 88.3 | 2.73× faster |
| floor | 3 elements | 232.2 | 85.0 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 854.0 | 312.5 | 2.73× faster |
| Array method: sum | 1,024 elements | 572.0 | 209.2 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.7 | 672.4 | 2.75× faster |
| integer pow | 1,024 elements, int64 | 1,815.3 | 659.7 | 2.75× faster |
| integer power | 1,024 elements, int64 | 1,814.4 | 658.2 | 2.76× faster |
| Output reuse: subtract | 8 × 3, float64 | 402.0 | 145.8 | 2.76× faster |
| Output reuse: multiply | 8 × 3, float64 | 402.0 | 145.8 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,937.5 | 4,687.5 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,702.1 | 616.7 | 2.76× faster |
| column stack | 3 elements | 1,071.0 | 386.5 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,083.0 | 4,709.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,084.0 | 750.0 | 2.78× faster |
| ceil | 3 elements | 232.9 | 83.8 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.0 | 4,750.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.5 | 958.5 | 2.78× faster |
| ix  | 1,024 elements | 1,299.6 | 466.9 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 4,729.5 | 2.78× faster |
| diag | 32 elements | 910.8 | 326.9 | 2.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 883.3 | 316.7 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.8 | 653.0 | 2.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 145.9 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 145.8 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 208.0 | 2.80× faster |
| Array method: astype | 1,024 elements | 655.9 | 233.3 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,833.5 | 4,542.0 | 2.83× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.4 | 533.3 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 575.0 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,862.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.5 | 1,125.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| stack | 1,024 elements | 1,574.3 | 554.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,896.0 | 4,542.0 | 2.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.3 | 495.8 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 733.3 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.5 | 1,209.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.5 | 2.86× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 231.3 | 2.86× faster |
| vstack | 3 elements | 1,151.7 | 401.9 | 2.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 770.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 291.0 | 2.87× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,470.9 | 512.5 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| round.decimals | 3 elements | 1,428.1 | 496.7 | 2.88× faster |
| take | 1,024 elements | 2,836.5 | 986.2 | 2.88× faster |
| floor divide | 1,024 elements | 5,165.2 | 1,795.8 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| around.decimals | 3 elements | 1,431.9 | 495.4 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 833.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,291.5 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| matmul | 1,024 elements | 655.1 | 225.4 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| bool | scalar 3 | 160.6 | 55.2 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| less | 1,024 elements | 670.0 | 229.9 | 2.91× faster |
| bool | scalar 1,024 | 161.0 | 55.2 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 812.5 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 270.5 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 270.5 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 793.8 | 270.9 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,187.5 | 4,500.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| ix  | 3 elements | 1,300.9 | 443.1 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,464.6 | 1,179.2 | 2.94× faster |
| random.uniform | 1,024 elements | 5,072.3 | 1,724.6 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,256.3 | 427.1 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,125.0 | 4,458.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 350.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.9 | 81.7 | 2.96× faster |
| dot | 1,024 elements | 505.7 | 170.3 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,770.5 | 4,291.5 | 2.98× faster |
| 3D vector negation | pre-existing rows | 247.4 | 83.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.0 | 4,270.5 | 2.99× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,785.5 | 597.9 | 2.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.5 | 3,333.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| Array method: prod | 3 elements | 434.2 | 145.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,633.3 | 543.7 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| diff | 1,024 elements | 1,315.6 | 437.7 | 3.01× faster |
| fliplr | 1,024 elements | 230.6 | 76.7 | 3.01× faster |
| linalg.det | 32 × 32 | 4,793.0 | 1,593.8 | 3.01× faster |
| array | 1,024 elements | 20,033.1 | 6,659.1 | 3.01× faster |
| determinant | 32 × 32 | 4,798.5 | 1,593.6 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Array method: max | 3 elements | 374.6 | 124.3 | 3.01× faster |
| 2D vector negation | pre-existing rows | 247.9 | 82.1 | 3.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 931.3 | 308.3 | 3.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,667.0 | 1,208.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| Arguments: ones like shape | 512 × 3, float64 | 950.0 | 312.5 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 3,000.0 | 3.04× faster |
| fliplr | 3 elements | 233.3 | 76.7 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,741.7 | 1,558.4 | 3.04× faster |
| diag | 3 elements | 651.0 | 213.7 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,041.6 | 3,952.1 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 3,000.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| Array method: min | 3 elements | 375.5 | 122.2 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,652.1 | 537.5 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 743.8 | 241.7 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.0 | 1,042.0 | 3.08× faster |
| Arguments: full like shape | 512 × 3, float64 | 970.8 | 314.6 | 3.09× faster |
| broadcast arrays | 3 elements | 750.6 | 243.1 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| broadcast arrays | 1,024 elements | 751.7 | 243.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 993.7 | 320.8 | 3.10× faster |
| not equal | 1,024 elements | 668.2 | 215.5 | 3.10× faster |
| eye | 32 × 32 | 958.5 | 309.0 | 3.10× faster |
| greater | 1,024 elements | 668.6 | 215.5 | 3.10× faster |
| array equiv | 3 elements | 907.5 | 292.3 | 3.10× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,458.0 | 791.0 | 3.11× faster |
| greater equal | 1,024 elements | 668.9 | 214.9 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 235.4 | 3.12× faster |
| less equal | 1,024 elements | 670.6 | 215.1 | 3.12× faster |
| hstack | 1,024 elements | 1,147.3 | 367.5 | 3.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,181.2 | 1,979.1 | 3.12× faster |
| distance | 1,024 elements | 1,306.3 | 417.2 | 3.13× faster |
| equal | 1,024 elements | 672.3 | 214.6 | 3.13× faster |
| sort | 3 elements, non-monotonic | 519.0 | 165.6 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.5 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| random.rand | 3 elements | 345.6 | 110.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,167.0 | 3.14× faster |
| positive | 1,024 elements | 632.4 | 201.2 | 3.14× faster |
| hypot | 1,024 elements | 2,277.5 | 724.3 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 583.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| flatnonzero | 3 elements | 582.7 | 185.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 917.0 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,520.8 | 2,379.2 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| inner | 1,024 elements | 600.2 | 189.2 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 459.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 917.0 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 687.5 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 312.9 | 98.1 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.6 | 350.0 | 3.19× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 129.2 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 319.4 | 99.6 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,209.0 | 1,000.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 584.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 875.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 875.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 675.0 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 917.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 917.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.4 | 700.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,770.5 | 1,167.0 | 3.23× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.1 | 1,016.6 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,641.6 | 812.5 | 3.25× faster |
| moveaxis | 16 × 64 | 1,546.2 | 474.6 | 3.26× faster |
| squared length | 1,024 elements | 521.7 | 160.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 383.3 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 370.9 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 979.5 | 3.28× faster |
| cumprod | 1,024 elements | 4,478.8 | 1,367.4 | 3.28× faster |
| moveaxis | 1 × 3 | 1,562.3 | 474.6 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,145.8 | 1,562.5 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 959.0 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,083.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,149.6 | 4,268.2 | 3.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,521.0 | 458.0 | 3.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.0 | 3.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.8 | 133.4 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 562.5 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 500.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 250.0 | 3.34× faster |
| all | 1,024 elements | 1,451.1 | 434.9 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 283.4 | 3.34× faster |
| Arguments: take wrap | 8 × 3, float64 | 752.0 | 225.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 122.9 | 3.36× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 122.9 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,189.6 | 354.1 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.0 | 458.0 | 3.36× faster |
| array equiv | 1,024 elements | 1,363.1 | 404.4 | 3.37× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 123.0 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 937.5 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 875.0 | 3.38× faster |
| eye | 2 × 2 | 655.8 | 193.7 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.1 | 333.4 | 3.39× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.8 | 279.2 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 209.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,200.0 | 1,533.3 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,758.4 | 1,398.0 | 3.40× faster |
| array equal | 3 elements | 763.1 | 224.0 | 3.41× faster |
| Array method: prod | 1,024 elements | 1,711.3 | 501.7 | 3.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| logical or | 1,024 elements | 1,055.7 | 309.4 | 3.41× faster |
| rollaxis | 1 × 3 | 389.2 | 114.0 | 3.41× faster |
| int64 | scalar 1,024 | 186.0 | 54.4 | 3.42× faster |
| rollaxis | 16 × 64 | 391.0 | 114.2 | 3.42× faster |
| intp | scalar 3 | 185.6 | 54.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 2,554.2 | 3.43× faster |
| intp | scalar 1,024 | 185.8 | 54.2 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 414.5 | 120.9 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 875.0 | 3.43× faster |
| int64 | scalar 3 | 186.7 | 54.4 | 3.43× faster |
| operator.matmul | 1,024 elements | 654.0 | 190.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 1,083.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,083.0 | 604.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,937.5 | 2,875.0 | 3.46× faster |
| full | 1,024 elements | 634.2 | 183.3 | 3.46× faster |
| trace | 32 × 32 | 690.0 | 199.4 | 3.46× faster |
| divmod | 3 elements | 611.2 | 176.6 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,229.0 | 1,792.0 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.8 | 645.9 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 179.2 | 3.49× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 167.0 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,812.5 | 1,083.5 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 520.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| Array method: any | 3 elements | 713.1 | 202.1 | 3.53× faster |
| take | 3 elements | 579.8 | 164.2 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 421.9 | 119.4 | 3.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 870.8 | 245.9 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,263.1 | 1,765.4 | 3.55× faster |
| Output reuse: stack | 8 × 3, float64 | 1,522.9 | 429.2 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| diff | 3 elements | 1,123.5 | 316.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 562.5 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 637.5 | 179.2 | 3.56× faster |
| where | 1,024 elements | 1,053.1 | 293.8 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,708.5 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,722.9 | 1,314.6 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.5 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 520.5 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,709.0 | 1,583.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.0 | 1,604.5 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,708.5 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 542.0 | 3.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,154.1 | 1,979.1 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 275.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.4 | 222.9 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,914.6 | 6,593.8 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,166.7 | 1,975.0 | 3.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| full like | 1,024 elements | 732.3 | 201.3 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,042.0 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,835.4 | 504.2 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| array equal | 1,024 elements | 1,220.0 | 334.8 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,045.9 | 6,587.5 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,209.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 420.8 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,187.5 | 1,687.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 500.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 1,083.5 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,667.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,656.3 | 1,808.3 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.4 | 142.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,541.5 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 270.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 416.5 | 3.70× faster |
| trace | 1 × 3 | 691.7 | 186.9 | 3.70× faster |
| ones | 1,024 elements | 697.4 | 188.0 | 3.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,995.8 | 1,885.4 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 459.0 | 3.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,677.1 | 450.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,412.5 | 6,550.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,541.0 | 3.73× faster |
| Output reuse: not equal | 512 × 3, float64 | 964.6 | 258.3 | 3.73× faster |
| identity | 32 × 32 | 1,200.4 | 321.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 829.1 | 220.8 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.5 | 1,042.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,543.8 | 6,522.9 | 3.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,041.5 | 542.0 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.3 | 137.6 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.5 | 1,709.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,459.0 | 1,708.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,520.5 | 3.78× faster |
| stack | 3 elements | 1,233.3 | 325.2 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,031.2 | 6,589.5 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.2 | 137.0 | 3.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,083.5 | 3.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.0 | 119.5 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,520.5 | 3.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,160.4 | 6,581.2 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,437.5 | 1,420.9 | 3.83× faster |
| round | 1,024 elements | 771.0 | 200.8 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,460.4 | 1,420.8 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,329.1 | 6,579.2 | 3.85× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 250.0 | 3.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 541.0 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 875.0 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,841.7 | 995.9 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,791.5 | 1,500.0 | 3.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,585.5 | 410.4 | 3.86× faster |
| isneginf | 1,024 elements | 1,121.5 | 290.2 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,459.0 | 1,667.0 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,500.0 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,487.4 | 6,572.9 | 3.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.7 | 120.8 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.6 | 130.3 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 875.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.6 | 139.7 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 287.5 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.8 | 139.7 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.2 | 139.9 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,229.0 | 2,875.0 | 3.91× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,437.5 | 1,645.5 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| around | 1,024 elements | 771.3 | 197.1 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,197.9 | 816.7 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,395.5 | 1,375.0 | 3.92× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.4 | 1,554.2 | 3.93× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 245.9 | 3.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 120.8 | 3.93× faster |
| expand dims | 3 elements | 914.6 | 232.5 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.7 | 132.5 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,375.0 | 3.94× faster |
| expand dims | 1,024 elements | 914.8 | 231.9 | 3.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,193.7 | 808.3 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.1 | 132.3 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.9 | 131.2 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,459.0 | 1,375.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,541.0 | 3.97× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,354.5 | 3.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 541.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| ravel multi index | 3 elements | 600.2 | 150.2 | 4.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.6 | 241.7 | 4.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 1,541.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.5 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.4 | 132.5 | 4.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,041.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| integer divide | 3 elements, int64 | 534.1 | 132.8 | 4.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 854.5 | 4.02× faster |
| broadcast shapes | 3 elements | 751.2 | 186.0 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.8 | 127.1 | 4.05× faster |
| integer true divide | 3 elements, int64 | 538.6 | 132.9 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,083.0 | 1,500.0 | 4.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.6 | 404.2 | 4.06× faster |
| Arguments: full like shape | 8 × 3, float64 | 795.8 | 195.8 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.8 | 189.5 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 158.3 | 4.08× faster |
| broadcast shapes | 1,024 elements | 760.6 | 186.2 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.8 | 133.2 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,146.0 | 1,500.0 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 191.7 | 4.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 404.2 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.2 | 132.5 | 4.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.5 | 2,042.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.0 | 132.2 | 4.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 833.5 | 4.15× faster |
| fromiter | 1,024 elements | 11,789.2 | 2,837.7 | 4.15× faster |
| argmax | 1,024 elements | 1,292.7 | 310.4 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.0 | 129.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 708.0 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,375.0 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,605.4 | 4,688.2 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 806.2 | 4.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.1 | 275.0 | 4.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.0 | 1,375.0 | 4.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 875.0 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 500.0 | 4.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,391.7 | 329.1 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.8 | 270.9 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,187.5 | 1,458.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 487.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| ptp | 1,024 elements | 1,470.0 | 345.2 | 4.26× faster |
| cumsum | 1,024 elements | 4,454.2 | 1,045.2 | 4.26× faster |
| interp.unordered | 3 elements | 496.7 | 116.5 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,666.5 | 625.0 | 4.27× faster |
| identity | 2 × 2 | 888.1 | 208.1 | 4.27× faster |
| Array method: sum | 3 elements | 378.4 | 88.6 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| Array protocol: iter | 1,024 int64 elements | 19,847.1 | 4,618.8 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,376.7 | 319.8 | 4.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 875.0 | 4.31× faster |
| bincount | 1,024 elements | 1,551.7 | 360.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,458.0 | 2,187.5 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 540.1 | 124.9 | 4.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.5 | 834.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,271.0 | 292.0 | 4.35× faster |
| array split | 1,024 elements | 3,489.2 | 801.5 | 4.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,354.0 | 1,229.5 | 4.35× faster |
| interp | 3 elements | 497.1 | 114.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,170.8 | 950.0 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,396.0 | 1,229.0 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 466.7 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.5 | 208.5 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 625.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 208.0 | 4.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| meshgrid | two 3-element vectors | 5,735.2 | 1,299.8 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 608.3 | 137.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 583.5 | 4.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 875.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 291.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 291.5 | 4.43× faster |
| split | 1,024 elements | 3,821.0 | 861.9 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 444.0 | 99.3 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,956.2 | 1,106.3 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,366.7 | 304.2 | 4.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 917.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 583.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 312.5 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| array split | 3 elements | 3,011.3 | 662.1 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 834.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.1 | 99.1 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 291.5 | 4.57× faster |
| where | 3 elements | 521.4 | 113.9 | 4.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.8 | 99.1 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| zeros like | 1,024 elements | 801.3 | 174.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 562.5 | 4.59× faster |
| prod | 1,024 elements | 2,116.0 | 459.6 | 4.60× faster |
| broadcast to | 1,024 elements | 1,400.8 | 304.2 | 4.60× faster |
| 2D vector addition | existing row, tuple as left operand | 455.9 | 98.9 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 770.5 | 167.0 | 4.61× faster |
| broadcast to | 3 elements | 1,404.0 | 304.2 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,791.5 | 604.5 | 4.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 875.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 468.8 | 101.3 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,135.4 | 460.4 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 584.0 | 4.64× faster |
| indices | 32 × 32 | 2,017.5 | 434.2 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.7 | 95.9 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,802.1 | 1,456.3 | 4.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,258.3 | 483.3 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.8 | 550.0 | 4.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 917.0 | 4.68× faster |
| ones like | 1,024 elements | 860.2 | 183.8 | 4.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 2,187.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.5 | 96.3 | 4.69× faster |
| split | 3 elements | 3,364.0 | 717.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.9 | 96.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 958.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.8 | 101.4 | 4.71× faster |
| full | 3 elements | 472.5 | 100.2 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 453.3 | 96.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 145.5 | 4.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.0 | 917.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 458.0 | 4.73× faster |
| zeros like: dtype=int | 512 elements | 808.3 | 170.9 | 4.73× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 170.9 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 958.0 | 4.74× faster |
| 3D vector addition | existing row, tuple as left operand | 479.7 | 101.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.5 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 166.5 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 480.1 | 101.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 875.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 917.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 443.8 | 4.77× faster |
| matmul | 3 elements | 514.4 | 107.7 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 270.5 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 959.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.5 | 4.79× faster |
| full like | 3 elements | 575.2 | 120.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.5 | 1,012.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,658.4 | 6,789.6 | 4.81× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 471.6 | 97.8 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as right operand | 477.0 | 97.9 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.6 | 97.6 | 4.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,989.5 | 6,752.1 | 4.89× faster |
| 3D vector addition | existing row, tuple as right operand | 476.4 | 97.5 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 541.0 | 4.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 795.9 | 162.5 | 4.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,541.6 | 314.6 | 4.90× faster |
| nonzero | 1,024 elements | 2,387.1 | 486.5 | 4.91× faster |
| flatnonzero | 1,024 elements | 2,635.4 | 536.5 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 587.5 | 4.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,891.6 | 587.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.5 | 4.93× faster |
| vecdot | 3 elements | 463.3 | 93.8 | 4.94× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.8 | 570.8 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.0 | 917.0 | 4.95× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| sum | 1,024 elements | 1,054.8 | 211.2 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 584.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 395.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| mod | 1,024 elements | 5,226.2 | 1,043.5 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| remainder | 1,024 elements | 5,237.4 | 1,043.6 | 5.02× faster |
| repeat | 3 elements | 566.7 | 112.3 | 5.05× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,917.0 | 1,958.0 | 5.06× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 1,937.5 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| std | 1,024 elements | 5,425.4 | 1,067.3 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,641.7 | 5,822.9 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.9 | 445.9 | 5.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 875.0 | 5.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,783.4 | 545.8 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,812.5 | 354.1 | 5.12× faster |
| Output reuse: stack | 512 × 3, float64 | 6,123.0 | 1,195.8 | 5.12× faster |
| Array method: all | 3 elements | 636.9 | 124.3 | 5.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.0 | 625.0 | 5.13× faster |
| degrees | 1,024 elements | 1,273.2 | 247.9 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,146.0 | 417.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,652.1 | 320.9 | 5.15× faster |
| rad2deg | 1,024 elements | 1,271.2 | 246.8 | 5.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,464.5 | 866.6 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 270.5 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 583.0 | 5.18× faster |
| clip | 1,024 elements | 1,880.9 | 361.9 | 5.20× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 145.8 | 5.20× faster |
| 2D vector cross product | pre-existing rows | 300.1 | 57.5 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,396.0 | 459.0 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 496.5 | 95.1 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,245.8 | 5,777.1 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 250.0 | 5.25× faster |
| amin | 1,024 elements | 916.8 | 174.2 | 5.26× faster |
| amax | 1,024 elements | 918.0 | 174.4 | 5.26× faster |
| zeros like: dtype=bool | 8 elements | 714.5 | 135.4 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.2 | 283.4 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.5 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| zeros like: dtype=float | 8 elements | 710.4 | 133.3 | 5.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,533.3 | 287.5 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.0 | 1,792.0 | 5.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 716.6 | 133.3 | 5.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 327.1 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| interp.unordered | 1,024 elements | 52,041.5 | 9,594.2 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.0 | 270.5 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 792.0 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 791.0 | 5.48× faster |
| Array method: any | 1,024 elements | 1,104.6 | 201.5 | 5.48× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 554.2 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,446.7 | 1,533.1 | 5.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 458.0 | 5.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 433.4 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 416.5 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,634.2 | 647.3 | 5.61× faster |
| deg2rad | 1,024 elements | 1,272.3 | 226.5 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 458.0 | 5.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 208.3 | 5.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,410.5 | 779.2 | 5.66× faster |
| radians | 1,024 elements | 1,271.3 | 224.4 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,108.4 | 541.7 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 417.0 | 5.74× faster |
| tile | 1,024 elements | 1,866.5 | 324.0 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 6,656.3 | 1,154.2 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.5 | 5.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.2 | 208.4 | 5.78× faster |
| argmin | 3 elements | 609.8 | 105.4 | 5.79× faster |
| fabs | 1,024 elements | 1,261.2 | 217.7 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.5 | 417.0 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| argmax | 3 elements | 608.1 | 104.8 | 5.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,020.5 | 520.5 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| hstack | 3 elements | 828.0 | 141.6 | 5.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.5 | 583.0 | 5.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 300.0 | 5.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,437.5 | 584.0 | 5.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,187.5 | 541.0 | 5.89× faster |
| argwhere | 1,024 elements | 3,774.1 | 639.9 | 5.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.5 | 500.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| searchsorted | 3 elements | 572.7 | 96.3 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,187.4 | 366.6 | 5.97× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,848.0 | 1,306.3 | 6.01× faster |
| unique: return index | 512 elements | 13,652.1 | 2,270.8 | 6.01× faster |
| operator.matmul | 3 elements | 506.5 | 83.8 | 6.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,548.0 | 420.9 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,400.0 | 395.9 | 6.06× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 187.5 | 6.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,643.8 | 270.9 | 6.07× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,200.0 | 362.5 | 6.07× faster |
| inner | 3 elements | 459.6 | 75.6 | 6.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,114.5 | 183.3 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 625.0 | 6.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.7 | 166.6 | 6.10× faster |
| ones | 3 elements | 537.4 | 87.5 | 6.14× faster |
| around | 3 elements | 594.4 | 96.5 | 6.16× faster |
| Array method: mean | 3 elements | 1,186.7 | 192.5 | 6.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 150.0 | 6.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 927.0 | 150.0 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 209.0 | 6.18× faster |
| argsort | 3 elements, non-monotonic | 714.2 | 115.4 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 458.0 | 6.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 154.2 | 6.24× faster |
| Output reuse: amax | 8 × 3, float64 | 1,235.4 | 195.9 | 6.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.9 | 145.8 | 6.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.5 | 209.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.0 | 208.5 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 416.0 | 6.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.2 | 191.7 | 6.41× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,354.1 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,938.0 | 458.0 | 6.41× faster |
| round | 3 elements | 586.5 | 91.0 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 416.0 | 6.46× faster |
| unique: return index | 8 elements | 2,612.5 | 404.2 | 6.46× faster |
| linspace: dtype=int64 | 512 samples | 3,770.8 | 583.3 | 6.46× faster |
| mean | 1,024 elements | 1,543.3 | 238.1 | 6.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 500.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 541.0 | 6.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 416.0 | 6.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,606.3 | 858.3 | 6.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 625.0 | 6.60× faster |
| 3D vector dot product | pre-existing rows | 362.4 | 54.9 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.0 | 54.9 | 6.61× faster |
| Output reuse: all | 8 × 3, float64 | 1,187.5 | 179.2 | 6.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 791.0 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 361.8 | 54.2 | 6.68× faster |
| diagflat | 32 elements | 2,509.8 | 375.6 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 291.0 | 6.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 262.5 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 792.0 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,084.0 | 458.0 | 6.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,183.4 | 175.0 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 4,522.9 | 664.6 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Arguments: unique options | 512 elements | 20,154.2 | 2,958.4 | 6.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 687.5 | 6.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 292.0 | 6.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 437.5 | 6.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 116.6 | 6.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 292.0 | 6.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| ones like | 3 elements | 693.3 | 99.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 416.0 | 7.06× faster |
| squared length | 3 elements | 380.8 | 53.8 | 7.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 209.0 | 7.08× faster |
| 3D vector squared length | pre-existing rows | 381.7 | 53.9 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,689.0 | 1,365.2 | 7.10× faster |
| 2D vector squared length | pre-existing rows | 381.0 | 53.2 | 7.16× faster |
| linspace: dtype=bool | 512 samples | 3,435.4 | 479.1 | 7.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,452.1 | 341.7 | 7.18× faster |
| argmin | 1,024 elements | 1,294.6 | 180.4 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.5 | 7.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,512.5 | 208.4 | 7.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,483.4 | 204.1 | 7.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,783.4 | 1,758.3 | 7.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,466.7 | 337.5 | 7.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,433.3 | 1,695.8 | 7.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,462.5 | 1,695.8 | 7.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,818.7 | 383.3 | 7.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,854.5 | 792.0 | 7.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| linspace: dtype=int64 | 8 samples | 3,018.7 | 408.3 | 7.39× faster |
| linspace: dtype=float64 | 8 samples | 2,593.8 | 350.0 | 7.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 1,583.5 | 7.42× faster |
| zeros like | 3 elements | 635.7 | 85.5 | 7.44× faster |
| ptp | 3 elements | 1,276.9 | 170.4 | 7.49× faster |
| outer | 3 elements | 1,059.4 | 141.0 | 7.51× faster |
| allclose | 1,024 elements | 10,706.7 | 1,424.2 | 7.52× faster |
| cumsum | 3 elements | 835.0 | 110.8 | 7.54× faster |
| isposinf | 1,024 elements | 1,437.3 | 190.2 | 7.56× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,743.8 | 2,704.2 | 7.67× faster |
| Arguments: interp period | 8 elements | 5,512.5 | 714.5 | 7.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,152.9 | 149.1 | 7.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 125.0 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,092.3 | 523.8 | 7.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,396.0 | 687.5 | 7.85× faster |
| cumprod | 3 elements | 801.7 | 101.8 | 7.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,958.0 | 375.0 | 7.89× faster |
| squared distance | 3 elements | 621.2 | 78.6 | 7.90× faster |
| random.uniform | 3 elements | 1,053.8 | 133.3 | 7.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 120.9 | 7.96× faster |
| 3D vector squared distance | pre-existing rows | 625.8 | 78.5 | 7.97× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,629.2 | 204.1 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.5 | 208.0 | 8.01× faster |
| outer | 1,024 elements | 8,425.4 | 1,050.6 | 8.02× faster |
| isneginf | 3 elements | 772.1 | 96.2 | 8.03× faster |
| linspace: retstep=True | 512 samples | 2,827.1 | 350.0 | 8.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,116.7 | 137.5 | 8.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,643.7 | 202.1 | 8.13× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.8 | 150.0 | 8.14× faster |
| 2D vector squared distance | pre-existing rows | 622.0 | 76.3 | 8.15× faster |
| linspace: dtype=bool | 8 samples | 2,766.6 | 337.5 | 8.20× faster |
| Output reuse: any | 512 × 3, float64 | 4,185.4 | 508.3 | 8.23× faster |
| cross | 1,024 × 3 | 14,880.2 | 1,800.4 | 8.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.5 | 209.0 | 8.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 292.0 | 8.28× faster |
| linspace: endpoint=False | 512 samples | 2,658.3 | 320.8 | 8.29× faster |
| prod | 3 elements | 829.0 | 99.8 | 8.31× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,437.5 | 654.1 | 8.31× faster |
| diagflat | 3 elements | 2,203.5 | 264.6 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,666.5 | 1,375.0 | 8.48× faster |
| indices | 2 × 2 | 1,476.0 | 173.5 | 8.51× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.2 | 8.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,095.8 | 360.5 | 8.59× faster |
| any | 3 elements | 1,082.3 | 122.9 | 8.81× faster |
| linspace: retstep=True | 8 samples | 2,422.9 | 275.0 | 8.81× faster |
| Output reuse: take | 512 × 3, float64 | 3,916.7 | 441.7 | 8.87× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,195.8 | 133.3 | 8.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| interp.periodic | 3 elements | 5,220.2 | 577.7 | 9.04× faster |
| linspace: endpoint=False | 8 samples | 2,260.4 | 250.0 | 9.04× faster |
| distance | 3 elements | 952.0 | 104.7 | 9.09× faster |
| 3D vector distance | pre-existing rows | 953.9 | 104.9 | 9.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 112.5 | 9.26× faster |
| 2D vector distance | pre-existing rows | 954.3 | 102.6 | 9.30× faster |
| sum | 3 elements | 846.3 | 90.5 | 9.35× faster |
| linspace | 1,024 elements | 2,984.7 | 319.1 | 9.35× faster |
| amax | 3 elements | 820.1 | 86.7 | 9.46× faster |
| clip | 3 elements | 1,168.3 | 122.8 | 9.51× faster |
| amin | 3 elements | 820.6 | 86.0 | 9.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.3 | 225.0 | 9.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 312.5 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.0 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,187.5 | 625.0 | 9.90× faster |
| roll | 1,024 elements | 3,410.4 | 344.0 | 9.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,633.3 | 162.5 | 10.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.0 | 604.5 | 10.06× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,814.6 | 179.2 | 10.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 292.0 | 10.13× faster |
| Output reuse: mean | 8 × 3, float64 | 2,077.1 | 204.2 | 10.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,416.5 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| isposinf | 3 elements | 992.3 | 96.0 | 10.34× faster |
| linalg.norm | 3 elements | 670.4 | 61.7 | 10.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,383.4 | 675.0 | 10.94× faster |
| 3D vector length (norm) | pre-existing rows | 677.4 | 61.7 | 10.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.5 | 11.19× faster |
| 2D vector length (norm) | pre-existing rows | 679.5 | 60.7 | 11.19× faster |
| mean | 3 elements | 1,342.1 | 119.6 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,072.5 | 180.4 | 11.49× faster |
| interp | 1,024 elements | 4,858.7 | 417.1 | 11.65× faster |
| random.randint | 3 elements | 2,152.3 | 184.2 | 11.68× faster |
| any | 1,024 elements | 1,455.4 | 122.5 | 11.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,587.5 | 1,216.7 | 11.99× faster |
| all | 3 elements | 1,068.6 | 88.8 | 12.03× faster |
| argwhere | 3 elements | 1,250.7 | 103.6 | 12.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,518.7 | 204.2 | 12.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.9 | 120.8 | 12.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.55× faster |
| Output reuse: var | 8 × 3, float64 | 5,039.6 | 400.0 | 12.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 416.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,792.0 | 458.5 | 12.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.5 | 458.0 | 12.65× faster |
| linalg.det | 3 × 3 | 1,409.7 | 111.1 | 12.69× faster |
| determinant | 3 × 3 | 1,409.7 | 111.1 | 12.69× faster |
| unique: return counts | 8 elements | 4,443.7 | 350.0 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.5 | 458.0 | 12.78× faster |
| roll | 3 elements | 3,189.6 | 249.0 | 12.81× faster |
| normalize | 3 elements | 1,072.6 | 82.7 | 12.97× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,741.7 | 2,335.4 | 13.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,589.5 | 570.8 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 459.0 | 13.34× faster |
| Output reuse: std | 8 × 3, float64 | 5,366.7 | 402.1 | 13.35× faster |
| Arguments: unique equal nan | 8 elements | 4,395.9 | 329.2 | 13.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| 3D vector normalization | pre-existing rows | 1,114.4 | 83.0 | 13.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,229.0 | 458.0 | 13.60× faster |
| linspace | 3 elements | 2,302.6 | 167.8 | 13.72× faster |
| tile | 3 elements | 1,614.8 | 117.5 | 13.74× faster |
| 2D vector normalization | pre-existing rows | 1,116.3 | 81.2 | 13.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,277.0 | 2,262.5 | 13.82× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.3 | 13.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,645.8 | 2,333.3 | 14.42× faster |
| Arguments: unique options | 8 elements | 7,466.7 | 510.4 | 14.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,941.7 | 2,304.2 | 14.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.3 | 158.3 | 14.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,937.5 | 333.0 | 14.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,020.5 | 333.0 | 15.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,797.9 | 450.0 | 15.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,185.4 | 341.7 | 15.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,416.0 | 354.5 | 15.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,779.2 | 820.8 | 15.57× faster |
| Arguments: var correction | 8 × 3, float64 | 5,116.7 | 325.0 | 15.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,297.9 | 1,708.3 | 15.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.0 | 354.5 | 15.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,714.6 | 1,714.5 | 16.16× faster |
| nanmin | 3 elements, finite/NaN | 1,519.2 | 92.5 | 16.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,852.1 | 1,691.7 | 16.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,077.1 | 308.3 | 16.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,725.0 | 1,683.3 | 16.47× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,493.7 | 333.4 | 16.48× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 333.5 | 16.49× faster |
| nanmax | 3 elements, finite/NaN | 1,510.8 | 91.3 | 16.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,259.8 | 1,639.4 | 16.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,666.5 | 333.5 | 16.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.5 | 333.5 | 16.99× faster |
| random.seed | seed value | 1,512.1 | 88.3 | 17.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,433.3 | 310.4 | 17.50× faster |
| Arguments: std correction | 8 × 3, float64 | 5,477.0 | 312.5 | 17.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,637.5 | 1,450.0 | 17.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,581.3 | 1,441.7 | 17.74× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,202.1 | 704.2 | 18.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,600.0 | 1,412.5 | 18.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,775.0 | 1,416.7 | 18.90× faster |
| Array protocol: contains | 3 int64 elements | 955.8 | 50.4 | 18.96× faster |
| unique | 3 elements | 3,875.0 | 192.4 | 20.14× faster |
| std | 3 elements | 4,667.1 | 176.0 | 26.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,793.7 | 585.5 | 26.97× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,225.6 | 1,297.1 | 28.70× faster |
| unique: axis=0, return index | 8 × 2 | 12,914.6 | 433.4 | 29.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,014.6 | 600.0 | 30.02× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,004.2 | 5,433.4 | 31.66× faster |
| unique: axis=0, return counts | 512 × 2 | 126,122.9 | 3,950.0 | 31.93× faster |
| unique: axis=0, return counts | 8 × 2 | 14,672.9 | 445.8 | 32.91× faster |
| isclose | 3 elements | 7,303.1 | 218.1 | 33.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,283.4 | 4,023.0 | 35.12× faster |
| unique: axis=0, return index | 512 × 2 | 133,854.2 | 3,410.4 | 39.25× faster |
| allclose | 3 elements | 8,231.0 | 122.7 | 67.08× faster |
| 3D vector cross product | pre-existing rows | 9,495.8 | 87.0 | 109.15× faster |
| cross | 3 elements | 9,514.1 | 86.8 | 109.61× faster |
| Array protocol: repr | 3 int64 elements | 9,960.4 | 82.1 | 121.32× faster |
| coplanar | 4 points | 11,741.2 | 49.2 | 238.64× faster |
| coplanar | 1,024 points | 690,741.0 | 1,082.3 | 638.22× faster |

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

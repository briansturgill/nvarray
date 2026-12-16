# nvarray full benchmark (arm64, darwin)

**2026-12-16 03:08 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.08× faster** · Average nvarray vs NumPy: **4.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 302.0 | 316.6 | 1.05× slower |
| exp **NumPy wins** | 1,024 elements | 2,752.5 | 2,843.1 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,029.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.6 | 60.4 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 59.8 | 59.6 | 1.00× faster |
| ascontiguousarray | 3 elements | 60.8 | 60.4 | 1.01× faster |
| asarray | 3 elements | 60.2 | 59.8 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,025.0 | 9,937.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,112.5 | 11,850.0 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.3 | 139.9 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.2 | 204.8 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 206.1 | 195.7 | 1.05× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,667.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,022.9 | 10,866.7 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 6,875.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,647.9 | 46,780.4 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,869.4 | 51,416.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,745.0 | 58,249.2 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 792.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.4 | 1,077.4 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,458.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,965.4 | 38,551.9 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 6,625.0 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 18,645.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 150.2 | 126.5 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.0 | 18,770.5 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 345.9 | 1.19× faster |
| Array method: reshape | 3 elements | 143.1 | 118.6 | 1.21× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,741.7 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,312.5 | 5,135.4 | 1.23× faster |
| Array method: transpose | 3 elements | 156.5 | 126.7 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,265.4 | 5,856.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 77.2 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.2 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,808.4 | 5,362.5 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.2 | 133.1 | 1.28× faster |
| vecdot | 1,024 elements | 618.3 | 480.8 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 587.5 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 7,417.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 101.5 | 1.30× faster |
| zeros | 1,024 elements | 238.8 | 181.2 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,167.0 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,333.3 | 11,541.7 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,354.1 | 11,504.2 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,556.3 | 11,641.7 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 325.0 | 1.35× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 2,787.5 | 1.35× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,708.0 | 1.36× faster |
| squeeze | 1 × 3 | 199.0 | 145.8 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,709.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.6 | 1,080.2 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,000.0 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,812.5 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,200.0 | 866.7 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 6,792.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 7,458.5 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,083.5 | 7,250.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,729.5 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 193.8 | 1.40× faster |
| float64 | scalar 1,024 | 86.3 | 61.7 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 417.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 833.0 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.7 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 416.0 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 566.7 | 1.40× faster |
| left shift | 1,024 elements | 467.4 | 332.4 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,675.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,709.0 | 1.41× faster |
| right shift | 1,024 elements | 496.4 | 350.6 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.8 | 225.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 508.4 | 355.4 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.3 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 508.8 | 355.2 | 1.43× faster |
| Output reuse: log10 | 8 × 3, float64 | 322.9 | 225.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.5 | 216.6 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,167.0 | 1.45× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 175.0 | 1.45× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.4 | 229.2 | 1.45× faster |
| divide | 1,024 elements | 487.5 | 334.4 | 1.46× faster |
| true divide | 1,024 elements | 487.9 | 334.1 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,710.4 | 3,225.0 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 554.2 | 1.47× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 520.5 | 354.5 | 1.47× faster |
| operator.right shift | 1,024 elements | 509.1 | 346.6 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.0 | 1.48× faster |
| operator.left shift | 1,024 elements | 484.0 | 327.2 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 233.3 | 1.48× faster |
| atleast 1d | 3 elements | 162.3 | 109.4 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,602.8 | 1,079.7 | 1.48× faster |
| frombuffer.writable | 3 elements | 138.8 | 93.3 | 1.49× faster |
| log | 1,024 elements | 3,247.9 | 2,181.0 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 823.0 | 552.1 | 1.49× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 139.2 | 93.3 | 1.49× faster |
| nvarray | 1,024 elements | 240.8 | 160.8 | 1.50× faster |
| atleast 1d | 1,024 elements | 162.1 | 108.1 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 220.8 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 225.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 208.3 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,066.0 | 1,376.9 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 8,187.5 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,616.4 | 1,075.3 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| flip | 1,024 elements | 267.1 | 177.3 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,752.1 | 2,487.5 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| flip | 3 elements | 268.3 | 176.7 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.1 | 3,125.0 | 1.52× faster |
| logical xor | 1,024 elements | 977.3 | 642.2 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 8,354.5 | 1.52× faster |
| cos | 1,024 elements | 2,852.7 | 1,872.2 | 1.52× faster |
| sqrt | 1,024 elements | 600.2 | 392.1 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 208.3 | 1.54× faster |
| sin | 1,024 elements | 2,772.1 | 1,796.8 | 1.54× faster |
| Output reuse: trunc | 512 × 3, float64 | 443.8 | 287.5 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,379.2 | 891.7 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 7,834.0 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 7,625.0 | 1.55× faster |
| iterable | 3 elements | 92.9 | 59.6 | 1.56× faster |
| log2 | 1,024 elements | 3,304.6 | 2,115.4 | 1.56× faster |
| maximum | 1,024 elements | 500.6 | 320.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 662.5 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,084.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,209.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 1,083.0 | 1.58× faster |
| repeat | 1,024 elements | 1,293.5 | 820.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,166.5 | 1.59× faster |
| minimum | 1,024 elements | 501.2 | 314.7 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,750.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,750.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 216.7 | 1.60× faster |
| iterable | 1,024 elements | 94.8 | 59.4 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 417.0 | 1.60× faster |
| zeros | 3 elements | 129.5 | 81.0 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,208.0 | 2,000.0 | 1.60× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 266.7 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,708.5 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 3,225.0 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 558.4 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,166.0 | 1,958.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,333.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,333.0 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,375.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,333.0 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.0 | 6,334.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 1,708.0 | 1.63× faster |
| Output reuse: tan | 512 × 3, float64 | 4,531.3 | 2,770.8 | 1.64× faster |
| log10 | 1,024 elements | 3,574.8 | 2,180.6 | 1.64× faster |
| pow | 3 elements | 272.3 | 166.1 | 1.64× faster |
| power | 3 elements | 272.3 | 166.1 | 1.64× faster |
| isnan | 1,024 elements | 390.6 | 238.1 | 1.64× faster |
| var | 1,024 elements | 5,234.8 | 3,190.4 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| isinf | 1,024 elements | 390.2 | 237.1 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 445.9 | 270.8 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.2 | 2,852.1 | 1.65× faster |
| empty | 1,024 elements | 146.9 | 88.8 | 1.65× faster |
| var | 3 elements | 4,429.0 | 2,660.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 162.5 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 1,895.0 | 1,134.9 | 1.67× faster |
| expm1 | 1,024 elements | 3,234.2 | 1,934.4 | 1.67× faster |
| nvarray | 3 elements | 127.6 | 76.2 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 258.4 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 454.2 | 270.8 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 6,208.0 | 1.68× faster |
| sinh | 1,024 elements | 3,500.4 | 2,085.2 | 1.68× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,135.4 | 1,262.5 | 1.69× faster |
| sqrt out | 512 elements | 437.5 | 258.3 | 1.69× faster |
| Array method: flatten | 1,024 elements | 338.8 | 199.7 | 1.70× faster |
| array | 3 elements | 224.7 | 132.4 | 1.70× faster |
| square | 3 elements | 238.3 | 140.4 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,563.0 | 6,208.0 | 1.70× faster |
| square | 1,024 elements | 409.6 | 239.8 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 216.7 | 1.71× faster |
| Array method: copy | 1,024 elements | 338.9 | 197.7 | 1.71× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 254.2 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 718.8 | 416.7 | 1.72× faster |
| empty | 3 elements | 121.0 | 70.0 | 1.73× faster |
| frombuffer | 1,024 elements | 159.6 | 92.3 | 1.73× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 254.2 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,000.0 | 5,750.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 167.0 | 1.74× faster |
| trunc | 1,024 elements | 409.2 | 234.8 | 1.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 647.9 | 370.9 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 589.6 | 337.5 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,562.5 | 1.75× faster |
| arccos | 1,024 elements | 4,176.2 | 2,384.8 | 1.75× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 370.9 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 387.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.5 | 166.0 | 1.76× faster |
| trunc | 3 elements | 239.6 | 136.3 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 652.1 | 370.8 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 166.0 | 1.76× faster |
| round.decimals | 1,024 elements | 1,947.5 | 1,106.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| frombuffer | 3 elements | 162.5 | 91.9 | 1.77× faster |
| ndim | 3 elements | 124.6 | 70.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.5 | 2,583.0 | 1.77× faster |
| around.decimals | 1,024 elements | 1,944.4 | 1,095.0 | 1.78× faster |
| ndim | 1,024 elements | 124.8 | 70.2 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.2 | 3,079.2 | 1.78× faster |
| sin out | 512 elements | 1,773.0 | 995.9 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Array method: flatten | 3 elements | 174.3 | 97.6 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,187.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,583.5 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 583.4 | 325.0 | 1.80× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 141.6 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.7 | 3,245.8 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,688.0 | 937.5 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,055.5 | 1,695.7 | 1.80× faster |
| add | 1,024 elements | 460.4 | 255.3 | 1.80× faster |
| linalg.norm | 1,024 elements | 816.8 | 452.0 | 1.81× faster |
| arctan | 1,024 elements | 3,983.7 | 2,195.8 | 1.81× faster |
| isfinite | 1,024 elements | 378.5 | 207.7 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.3 | 141.7 | 1.82× faster |
| logical not | 1,024 elements | 640.1 | 349.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Array method: copy | 3 elements | 170.2 | 92.5 | 1.84× faster |
| remainder | 3 elements | 266.2 | 144.4 | 1.84× faster |
| mod | 3 elements | 266.6 | 144.4 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 441.6 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| arange | 1,024 elements | 446.9 | 240.3 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 449.5 | 241.5 | 1.86× faster |
| multiply | 1,024 elements | 459.0 | 246.5 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| subtract | 1,024 elements | 459.4 | 246.1 | 1.87× faster |
| fmax | 1,024 elements | 507.1 | 271.3 | 1.87× faster |
| fmin | 1,024 elements | 508.5 | 271.7 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 333.0 | 1.88× faster |
| diagonal | 32 × 32 | 406.5 | 215.6 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| concatenate | 1,024 elements | 706.5 | 373.5 | 1.89× faster |
| rint | 1,024 elements | 401.0 | 211.7 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,416.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,083.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,537.5 | 808.3 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,520.5 | 2,375.0 | 1.90× faster |
| fromiter | 3 elements | 353.8 | 185.6 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,125.0 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,491.7 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 6,916.5 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| tan | 1,024 elements | 3,565.5 | 1,861.3 | 1.92× faster |
| diagonal | 1 × 3 | 413.3 | 215.6 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,042.0 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 208.3 | 1.92× faster |
| arange | 3 elements | 259.7 | 135.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,334.0 | 1.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 333.0 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 333.0 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| fmin.different | 1,024 elements | 483.5 | 249.2 | 1.94× faster |
| log1p | 1,024 elements | 4,583.8 | 2,361.3 | 1.94× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 156.3 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,625.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,625.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,292.0 | 1,687.5 | 1.95× faster |
| bitwise xor | 1,024 elements | 455.0 | 233.1 | 1.95× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.8 | 266.7 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 279.2 | 1.95× faster |
| bincount | 3 elements | 236.0 | 120.6 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 850.6 | 434.2 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,104.5 | 1,583.5 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.0 | 1,104.5 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 225.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,354.5 | 1,708.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,125.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 310.2 | 157.9 | 1.96× faster |
| atleast 2d | 3 elements | 310.8 | 158.1 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 465.1 | 236.4 | 1.97× faster |
| size | 3 elements | 146.2 | 74.2 | 1.97× faster |
| bitwise and | 1,024 elements | 457.1 | 231.6 | 1.97× faster |
| bitwise or | 1,024 elements | 456.8 | 231.4 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 162.5 | 1.97× faster |
| size | 1,024 elements | 146.3 | 74.0 | 1.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 725.2 | 365.6 | 1.98× faster |
| normalize | 1,024 elements | 1,475.6 | 743.8 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 417.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 354.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 1,791.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 395.5 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| copysign | 3 elements | 258.8 | 128.5 | 2.01× faster |
| arcsinh | 3 elements | 253.5 | 125.8 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 233.4 | 2.02× faster |
| add | 3 elements | 261.7 | 129.6 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,450.0 | 2,200.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,770.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 233.4 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,240.1 | 1,104.7 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,221.7 | 1,093.6 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 258.3 | 2.03× faster |
| fmin | 3 elements | 268.1 | 131.7 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,083.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 979.5 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,812.9 | 1,377.3 | 2.04× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 279.2 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 279.1 | 2.05× faster |
| fmax | 3 elements | 268.1 | 131.0 | 2.05× faster |
| signbit | 1,024 elements | 359.0 | 175.2 | 2.05× faster |
| fabs | 3 elements | 236.9 | 115.6 | 2.05× faster |
| empty like | 3 elements | 188.3 | 91.7 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,623.1 | 790.4 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,084.0 | 1,500.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 409.4 | 198.6 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.8 | 360.4 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 430.9 | 208.2 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,632.3 | 788.3 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| Output reuse: add | 512 × 3, float64 | 604.1 | 291.6 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 162.5 | 2.08× faster |
| divmod | 1,024 elements | 5,210.1 | 2,508.0 | 2.08× faster |
| integer less | 1,024 elements, int64 | 432.9 | 208.2 | 2.08× faster |
| pow | 1,024 elements | 7,681.9 | 3,694.4 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.8 | 208.1 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,816.7 | 8,085.5 | 2.08× faster |
| power | 1,024 elements | 7,682.7 | 3,690.2 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 474.4 | 227.7 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 409.0 | 196.3 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 1,458.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 479.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 1,458.0 | 2.09× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 287.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.5 | 459.0 | 2.09× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 473.7 | 226.8 | 2.09× faster |
| subtract | 3 elements | 259.6 | 124.2 | 2.09× faster |
| operator.xor | 1,024 elements | 474.6 | 227.0 | 2.09× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 287.5 | 2.09× faster |
| copy | 1,024 elements | 456.9 | 218.1 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 436.0 | 208.1 | 2.10× faster |
| rad2deg | 3 elements | 230.8 | 110.1 | 2.10× faster |
| integer abs | 1,024 elements, int64 | 412.3 | 196.5 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 436.7 | 208.1 | 2.10× faster |
| floor divide | 3 elements | 270.1 | 128.7 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 120.8 | 2.10× faster |
| degrees | 3 elements | 231.7 | 109.9 | 2.11× faster |
| reshape | 1,024 elements | 412.5 | 195.6 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 441.2 | 209.2 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 958.0 | 2.11× faster |
| arcsin | 3 elements | 241.3 | 114.4 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| multiply | 3 elements | 261.1 | 123.6 | 2.11× faster |
| deg2rad | 3 elements | 231.2 | 109.3 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,729.5 | 2,229.5 | 2.12× faster |
| arctan2 | 1,024 elements | 6,905.2 | 3,254.7 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.5 | 2.12× faster |
| abs | 1,024 elements | 409.2 | 192.4 | 2.13× faster |
| Array method: astype | 3 elements | 212.0 | 99.6 | 2.13× faster |
| log1p | 3 elements | 242.7 | 114.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| radians | 3 elements | 230.3 | 108.0 | 2.13× faster |
| absolute | 1,024 elements | 415.0 | 194.6 | 2.13× faster |
| negative | 1,024 elements | 418.9 | 196.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 1,334.0 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.6 | 107.7 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| integer add | 1,024 elements, int64 | 450.3 | 210.1 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 116.6 | 2.14× faster |
| sqrt out | 8 elements | 241.7 | 112.5 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,254.2 | 1,979.1 | 2.15× faster |
| integer absolute | 1,024 elements, int64 | 413.0 | 191.5 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,770.5 | 2,209.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| ceil | 1,024 elements | 405.3 | 186.8 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 450.7 | 207.6 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 389.6 | 179.2 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 415.7 | 191.1 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 452.0 | 207.7 | 2.18× faster |
| logical xor | 3 elements | 260.1 | 119.5 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.7 | 207.7 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 345.9 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,416.5 | 5,229.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| floor | 1,024 elements | 407.1 | 186.4 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 334.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.5 | 207.6 | 2.18× faster |
| bitwise not | 1,024 elements | 408.0 | 186.4 | 2.19× faster |
| invert | 1,024 elements | 408.0 | 186.4 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 455.1 | 207.7 | 2.19× faster |
| bitwise invert | 1,024 elements | 408.8 | 186.2 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,848.0 | 841.6 | 2.20× faster |
| sign | 1,024 elements | 981.3 | 446.6 | 2.20× faster |
| arctan | 3 elements | 241.5 | 109.8 | 2.20× faster |
| integer add | 3 elements, int64 | 254.7 | 115.8 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| logical or | 3 elements | 262.7 | 118.9 | 2.21× faster |
| rint | 3 elements | 232.5 | 105.2 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,520.5 | 5,208.5 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,083.0 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 395.5 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.0 | 208.2 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.0 | 4,416.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,334.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 770.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 4,395.5 | 2.22× faster |
| expm1 | 3 elements | 239.4 | 107.9 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.6 | 412.5 | 2.22× faster |
| Array method: max | 1,024 elements | 467.1 | 210.0 | 2.22× faster |
| fmin.different | 3 elements | 243.8 | 109.4 | 2.23× faster |
| sinh | 3 elements | 241.9 | 108.5 | 2.23× faster |
| Array method: min | 1,024 elements | 468.0 | 209.8 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 4,229.5 | 2.23× faster |
| exp | 3 elements | 239.0 | 107.1 | 2.23× faster |
| true divide | 3 elements | 247.8 | 111.0 | 2.23× faster |
| log2 | 3 elements | 240.0 | 107.5 | 2.23× faster |
| unique | 1,024 elements | 13,599.2 | 6,088.4 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.8 | 127.5 | 2.23× faster |
| log | 3 elements | 239.6 | 107.1 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,016.7 | 454.2 | 2.24× faster |
| integer operator.negative | 1,024 elements, int64 | 417.5 | 186.5 | 2.24× faster |
| log10 | 3 elements | 240.4 | 107.3 | 2.24× faster |
| random.rand | 1,024 elements | 3,780.2 | 1,684.8 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 4,209.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,941.7 | 8,862.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,292.0 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 166.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,125.0 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 112.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,770.5 | 5,208.5 | 2.26× faster |
| squeeze | 1 × 16 × 64 | 204.4 | 90.4 | 2.26× faster |
| concatenate | 3 elements | 402.1 | 177.7 | 2.26× faster |
| integer operator.add | 1,024 elements, int64 | 469.6 | 206.7 | 2.27× faster |
| 3D vector addition | pre-existing rows | 279.8 | 123.1 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,041.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 3D vector subtraction | pre-existing rows | 272.9 | 119.8 | 2.28× faster |
| Array method: all | 1,024 elements | 1,065.5 | 467.5 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,875.0 | 5,208.0 | 2.28× faster |
| logical and | 1,024 elements | 1,065.0 | 466.4 | 2.28× faster |
| 2D vector addition | pre-existing rows | 278.6 | 121.9 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| 2D vector subtraction | pre-existing rows | 271.4 | 118.5 | 2.29× faster |
| divide | 3 elements | 254.6 | 111.1 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,459.0 | 5,000.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,517.5 | 1,967.5 | 2.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,042.0 | 2.30× faster |
| shape | 1,024 elements | 136.7 | 59.4 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,209.0 | 2.31× faster |
| signbit | 3 elements | 232.7 | 100.6 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| Output reuse: var | 512 × 3, float64 | 13,118.8 | 5,666.7 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 589.6 | 254.2 | 2.32× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.2 | 119.5 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 417.6 | 180.0 | 2.32× faster |
| shape | 3 elements | 137.7 | 59.2 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,904.2 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| integer multiply | 3 elements, int64 | 257.6 | 110.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 424.4 | 181.9 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.8 | 117.8 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,595.2 | 680.1 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,597.7 | 680.5 | 2.35× faster |
| integer subtract | 3 elements, int64 | 256.3 | 109.1 | 2.35× faster |
| empty like | 1,024 elements | 219.6 | 93.3 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,120.8 | 5,570.8 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 116.7 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,197.9 | 5,597.9 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,158.3 | 5,572.9 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| isnan | 3 elements | 241.7 | 102.3 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,917.0 | 5,042.0 | 2.36× faster |
| operator.divmod | 3 elements | 606.4 | 256.2 | 2.37× faster |
| minimum | 3 elements | 257.1 | 108.6 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,542.0 | 4,875.0 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,937.5 | 5,042.0 | 2.37× faster |
| copy | 3 elements | 281.2 | 118.7 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 1,167.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,479.5 | 4,833.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 333.0 | 2.38× faster |
| maximum | 3 elements | 257.2 | 108.2 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| isinf | 3 elements | 240.0 | 100.8 | 2.38× faster |
| vstack | 1,024 elements | 1,510.8 | 633.5 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 895.5 | 375.0 | 2.39× faster |
| arctan2 | 3 elements | 269.2 | 112.6 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,609.5 | 673.0 | 2.39× faster |
| isfinite | 3 elements | 241.7 | 101.0 | 2.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,579.1 | 5,666.7 | 2.40× faster |
| interp.periodic | 1,024 elements | 21,687.5 | 9,048.5 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.5 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,281.2 | 529.2 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,167.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,459.0 | 4,708.5 | 2.43× faster |
| integer power | 3 elements, int64 | 256.5 | 105.2 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,606.2 | 5,579.2 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,687.5 | 2.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,916.0 | 4,875.0 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,622.9 | 5,572.9 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,395.8 | 570.8 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 4,854.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,791.0 | 1,958.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 834.0 | 2.45× faster |
| integer pow | 3 elements, int64 | 256.8 | 104.9 | 2.45× faster |
| reshape | 3 elements | 420.6 | 171.7 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,062.5 | 433.3 | 2.45× faster |
| integer divmod | 3 elements, int64 | 602.9 | 245.7 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,735.5 | 5,591.6 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,020.5 | 3,666.5 | 2.46× faster |
| tan | 3 elements | 231.2 | 93.9 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,500.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,250.0 | 912.5 | 2.47× faster |
| arccos | 3 elements | 234.5 | 95.1 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 241.6 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,729.5 | 1,917.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| sin | 3 elements | 230.3 | 93.0 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,479.0 | 4,625.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,431.3 | 3,793.7 | 2.49× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| cos | 3 elements | 235.8 | 94.8 | 2.49× faster |
| unravel index | 3 elements | 467.3 | 187.7 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,479.5 | 2.49× faster |
| Output reuse: round | 8 × 3, float64 | 623.0 | 250.0 | 2.49× faster |
| transpose | 16 × 64 | 239.2 | 95.8 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 272.5 | 109.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| transpose | 1 × 3 | 240.8 | 95.8 | 2.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 258.3 | 2.52× faster |
| squared distance | 1,024 elements | 972.0 | 385.9 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,866.7 | 2,718.7 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,020.5 | 2,375.0 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 255.8 | 100.9 | 2.54× faster |
| column stack | 1,024 elements | 1,881.0 | 741.9 | 2.54× faster |
| hypot | 3 elements | 258.4 | 101.8 | 2.54× faster |
| left shift | 3 elements | 256.0 | 100.8 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,233.4 | 879.2 | 2.54× faster |
| integer mod | 3 elements, int64 | 255.9 | 100.7 | 2.54× faster |
| integer remainder | 3 elements, int64 | 256.3 | 100.8 | 2.54× faster |
| unique: return counts | 512 elements | 7,564.6 | 2,975.0 | 2.54× faster |
| nonzero | 3 elements | 339.2 | 132.7 | 2.56× faster |
| right shift | 3 elements | 254.8 | 99.6 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 268.1 | 104.5 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 292.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 254.2 | 2.57× faster |
| count nonzero | 3 elements | 169.0 | 65.6 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 250.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 570.9 | 2.58× faster |
| logical and | 3 elements | 264.9 | 102.5 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 270.8 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 156.3 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,208.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,270.5 | 875.0 | 2.59× faster |
| invert | 3 elements | 235.7 | 90.7 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| positive | 3 elements | 234.6 | 90.2 | 2.60× faster |
| integer positive | 3 elements, int64 | 235.0 | 90.3 | 2.60× faster |
| integer operator.multiply | 3 elements, int64 | 273.6 | 105.0 | 2.61× faster |
| bitwise xor | 3 elements | 258.9 | 99.2 | 2.61× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 150.0 | 2.61× faster |
| result type | 1,024 elements | 134.5 | 51.5 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 267.7 | 102.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,770.5 | 2.61× faster |
| sign | 3 elements | 238.5 | 91.2 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| result type | 3 elements | 134.5 | 51.2 | 2.63× faster |
| integer negative | 3 elements, int64 | 233.9 | 89.0 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 267.0 | 101.3 | 2.64× faster |
| isscalar | 3 elements | 470.0 | 178.3 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.5 | 2.64× faster |
| bitwise and | 3 elements | 262.3 | 99.4 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.5 | 2.64× faster |
| bitwise or | 3 elements | 262.0 | 99.1 | 2.64× faster |
| isscalar | 1,024 elements | 469.6 | 177.5 | 2.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 366.6 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 3,937.5 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| unravel index | 1,024 elements | 1,890.0 | 708.1 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,285.4 | 1,979.2 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 96.4 | 2.67× faster |
| searchsorted | 1,024 elements | 8,108.8 | 3,032.1 | 2.67× faster |
| integer abs | 3 elements, int64 | 235.1 | 87.8 | 2.68× faster |
| bitwise invert | 3 elements | 236.0 | 88.1 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 267.5 | 99.8 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| integer not equal | 3 elements, int64 | 257.5 | 95.8 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,084.0 | 2.69× faster |
| integer absolute | 3 elements, int64 | 235.8 | 87.6 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 137.5 | 2.70× faster |
| count nonzero | 1,024 elements | 518.1 | 191.9 | 2.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 362.5 | 2.70× faster |
| integer less | 3 elements, int64 | 257.7 | 95.4 | 2.70× faster |
| bitwise not | 3 elements | 238.4 | 88.2 | 2.70× faster |
| integer maximum | 3 elements, int64 | 255.3 | 94.4 | 2.70× faster |
| logical not | 3 elements | 237.7 | 87.8 | 2.71× faster |
| integer equal | 3 elements, int64 | 257.7 | 95.1 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,167.0 | 2.71× faster |
| copysign | 1,024 elements | 705.6 | 260.0 | 2.71× faster |
| integer less equal | 3 elements, int64 | 257.8 | 94.9 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| integer greater | 3 elements, int64 | 258.3 | 94.9 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,833.4 | 672.9 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,083.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 792.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 792.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,145.5 | 3,708.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,604.0 | 3,875.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 255.5 | 93.3 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.5 | 2.74× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.4 | 1,262.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,333.5 | 2.74× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 145.9 | 2.74× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 145.9 | 2.74× faster |
| Array method: sum | 1,024 elements | 574.3 | 209.2 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 167.0 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,833.0 | 667.3 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 167.0 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,583.5 | 4,937.5 | 2.75× faster |
| greater equal | 3 elements | 265.5 | 96.5 | 2.75× faster |
| diag | 32 elements | 908.1 | 330.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 3,250.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,854.5 | 4,291.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,583.0 | 4,916.5 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.0 | 3,250.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,145.5 | 4,750.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,813.7 | 654.1 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,813.3 | 653.8 | 2.77× faster |
| not equal | 3 elements | 266.0 | 95.9 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 266.1 | 95.8 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.5 | 4,750.0 | 2.78× faster |
| less | 3 elements | 265.7 | 95.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,847.2 | 663.7 | 2.78× faster |
| greater | 3 elements | 264.8 | 95.1 | 2.78× faster |
| abs | 3 elements | 232.4 | 83.4 | 2.79× faster |
| equal | 3 elements | 265.4 | 95.2 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,291.5 | 3,687.5 | 2.79× faster |
| less equal | 3 elements | 265.7 | 95.2 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| ix  | 1,024 elements | 1,298.9 | 464.4 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 145.8 | 2.80× faster |
| sqrt | 3 elements | 228.9 | 81.7 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,062.5 | 2.80× faster |
| operator.floordiv | 3 elements | 273.3 | 97.5 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| column stack | 3 elements | 1,084.4 | 385.8 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 312.5 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.2 | 648.8 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,687.5 | 3,083.0 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 229.0 | 2.82× faster |
| absolute | 3 elements | 236.6 | 83.9 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,739.6 | 616.6 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,743.7 | 616.7 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| negative | 3 elements | 236.7 | 83.5 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,112.5 | 2,858.4 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 236.1 | 83.0 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 570.9 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.6 | 145.8 | 2.86× faster |
| stack | 1,024 elements | 1,565.8 | 547.5 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,104.2 | 735.4 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 272.8 | 95.2 | 2.87× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.6 | 529.2 | 2.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.9 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 239.5 | 83.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,271.0 | 791.0 | 2.87× faster |
| vstack | 3 elements | 1,177.1 | 409.6 | 2.87× faster |
| operator.right shift | 3 elements | 273.6 | 95.2 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 273.8 | 95.2 | 2.88× faster |
| bool | scalar 1,024 | 162.5 | 56.5 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 273.0 | 94.9 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 273.0 | 94.9 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 273.1 | 94.9 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,427.0 | 495.8 | 2.88× faster |
| round.decimals | 3 elements | 1,417.7 | 492.3 | 2.88× faster |
| around.decimals | 3 elements | 1,424.8 | 494.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,291.5 | 2.89× faster |
| floor divide | 1,024 elements | 5,181.4 | 1,793.5 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.1 | 95.8 | 2.89× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 358.4 | 2.89× faster |
| bool | scalar 3 | 162.7 | 56.2 | 2.90× faster |
| integer operator.greater | 3 elements, int64 | 273.5 | 94.4 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 791.0 | 2.90× faster |
| matmul | 1,024 elements | 655.0 | 225.9 | 2.90× faster |
| operator.left shift | 3 elements | 276.4 | 95.3 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 833.0 | 2.90× faster |
| take | 1,024 elements | 2,904.6 | 1,000.8 | 2.90× faster |
| Array method: astype | 1,024 elements | 653.0 | 224.8 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 916.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.5 | 94.9 | 2.91× faster |
| operator.xor | 3 elements | 277.2 | 94.9 | 2.92× faster |
| ix  | 3 elements | 1,301.0 | 445.3 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 270.5 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 246.1 | 84.1 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 1,209.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 1,209.0 | 2.93× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 429.2 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 244.7 | 83.3 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 248.3 | 84.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 225.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,485.4 | 504.2 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 792.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 792.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 791.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 947.9 | 320.8 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,312.5 | 4,500.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,333.0 | 4,500.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,104.6 | 1,721.5 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 792.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 243.5 | 81.7 | 2.98× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 266.7 | 2.98× faster |
| integer operator.positive | 3 elements, int64 | 252.9 | 84.7 | 2.99× faster |
| dot | 1,024 elements | 506.5 | 169.5 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,646.0 | 4,562.5 | 2.99× faster |
| fliplr | 3 elements | 230.2 | 76.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| ceil | 3 elements | 235.0 | 78.4 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,292.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 625.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| array | 1,024 elements | 20,069.2 | 6,689.2 | 3.00× faster |
| fliplr | 1,024 elements | 230.2 | 76.7 | 3.00× faster |
| floor | 3 elements | 236.4 | 78.7 | 3.00× faster |
| linalg.det | 32 × 32 | 4,811.5 | 1,601.6 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 247.5 | 82.3 | 3.01× faster |
| determinant | 32 × 32 | 4,809.7 | 1,598.9 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.0 | 4,292.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,087.5 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 4,500.0 | 3.03× faster |
| diff | 1,024 elements | 1,330.0 | 438.7 | 3.03× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 241.7 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,735.5 | 1,558.4 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,025.0 | 3,952.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,645.5 | 3,167.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| integer operator.absolute | 3 elements, int64 | 246.6 | 80.9 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 792.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,229.5 | 4,333.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 791.0 | 3.05× faster |
| Array method: max | 3 elements | 372.6 | 121.7 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,658.3 | 541.6 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 591.7 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,229.5 | 4,292.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,562.5 | 1,479.5 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 209.0 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| in-place bitwise and | 1,024 elements | 645.5 | 209.0 | 3.09× faster |
| Array protocol: repr | 1,024 int64 elements | 14,111.5 | 4,564.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,645.5 | 1,500.0 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 834.0 | 3.10× faster |
| Array method: min | 3 elements | 373.6 | 120.4 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 241.7 | 3.10× faster |
| broadcast arrays | 3 elements | 759.2 | 244.6 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 979.5 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,167.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 750.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,673.0 | 537.5 | 3.11× faster |
| broadcast arrays | 1,024 elements | 756.7 | 242.9 | 3.12× faster |
| random.rand | 3 elements | 351.9 | 112.9 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 625.0 | 3.13× faster |
| diag | 3 elements | 666.2 | 212.5 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 520.5 | 166.0 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.2 | 304.2 | 3.14× faster |
| flatnonzero | 3 elements | 589.4 | 187.9 | 3.14× faster |
| array equiv | 3 elements | 938.1 | 299.0 | 3.14× faster |
| Array method: prod | 3 elements | 428.5 | 136.5 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,420.9 | 2,362.5 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| inner | 1,024 elements | 610.4 | 192.9 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,277.2 | 718.1 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.5 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,208.3 | 695.8 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 304.2 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,167.0 | 3.18× faster |
| distance | 1,024 elements | 1,319.0 | 413.6 | 3.19× faster |
| sort | 3 elements, non-monotonic | 528.8 | 165.8 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 208.5 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,318.7 | 1,975.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| eye | 32 × 32 | 993.3 | 310.4 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| hstack | 1,024 elements | 1,154.0 | 360.3 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.8 | 310.4 | 3.21× faster |
| not equal | 1,024 elements | 673.4 | 209.2 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.9 | 379.1 | 3.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 618.7 | 191.7 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,833.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.5 | 683.3 | 3.24× faster |
| less | 1,024 elements | 674.0 | 208.1 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,254.1 | 695.9 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 541.0 | 167.0 | 3.24× faster |
| greater | 1,024 elements | 674.7 | 208.2 | 3.24× faster |
| greater equal | 1,024 elements | 675.1 | 208.3 | 3.24× faster |
| less equal | 1,024 elements | 674.8 | 208.2 | 3.24× faster |
| positive | 1,024 elements | 635.5 | 195.9 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 937.5 | 3.24× faster |
| frombuffer.offset | 3 elements | 318.5 | 98.1 | 3.25× faster |
| equal | 1,024 elements | 675.8 | 208.1 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,137.5 | 350.0 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 300.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 318.3 | 97.7 | 3.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,675.0 | 820.8 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 166.0 | 3.26× faster |
| squared length | 1,024 elements | 521.5 | 160.0 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 958.5 | 3.26× faster |
| 3D vector negation | pre-existing rows | 248.3 | 76.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,334.0 | 4,083.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,475.8 | 1,366.0 | 3.28× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 125.0 | 3.28× faster |
| Output reuse: less | 8 × 3, float64 | 410.4 | 125.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,271.0 | 4,041.0 | 3.28× faster |
| 2D vector negation | pre-existing rows | 248.5 | 75.6 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 583.0 | 3.29× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 229.2 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 125.0 | 3.30× faster |
| moveaxis | 1 × 3 | 1,568.5 | 474.6 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 3,000.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.6 | 1,562.5 | 3.31× faster |
| moveaxis | 16 × 64 | 1,570.2 | 474.6 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,172.9 | 354.1 | 3.31× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 125.0 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,042.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,937.5 | 3,875.0 | 3.34× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 133.4 | 3.34× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 381.2 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 958.0 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 458.5 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 3,875.0 | 3.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.8 | 125.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,229.5 | 959.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 541.5 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 209.0 | 3.39× faster |
| all | 1,024 elements | 1,473.1 | 433.5 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 1,042.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,395.8 | 3.40× faster |
| eye | 2 × 2 | 680.8 | 200.0 | 3.40× faster |
| array equiv | 1,024 elements | 1,397.7 | 410.6 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,533.3 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| full | 1,024 elements | 646.9 | 189.2 | 3.42× faster |
| int64 | scalar 3 | 188.8 | 55.2 | 3.42× faster |
| rollaxis | 16 × 64 | 389.6 | 113.8 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,747.9 | 2,554.1 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,156.2 | 337.5 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 917.0 | 3.43× faster |
| intp | scalar 3 | 192.1 | 56.0 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 1,508.3 | 439.6 | 3.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,833.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 625.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.0 | 958.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,266.6 | 658.4 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| rollaxis | 1 × 3 | 391.0 | 113.3 | 3.45× faster |
| int64 | scalar 1,024 | 189.4 | 54.8 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| intp | scalar 1,024 | 193.3 | 55.8 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| trace | 32 × 32 | 695.6 | 200.6 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,717.7 | 495.2 | 3.47× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 275.0 | 3.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,584.0 | 3,042.0 | 3.48× faster |
| array equal | 3 elements | 788.1 | 226.2 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,625.0 | 3.49× faster |
| operator.matmul | 1,024 elements | 672.5 | 192.7 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 209.0 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 917.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,083.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,041.0 | 583.0 | 3.50× faster |
| logical or | 1,024 elements | 1,063.7 | 303.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,167.0 | 1,750.0 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 425.5 | 120.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 952.0 | 266.7 | 3.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,937.5 | 541.0 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 709.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,416.5 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| divmod | 3 elements | 606.9 | 168.8 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,573.0 | 437.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,416.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| diff | 3 elements | 1,129.8 | 313.3 | 3.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 864.6 | 239.6 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.8 | 275.0 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,187.5 | 1,708.0 | 3.62× faster |
| Array method: any | 3 elements | 729.4 | 201.3 | 3.62× faster |
| meshgrid | two 32-element vectors | 6,488.8 | 1,789.2 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,584.0 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,308.3 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 2,375.0 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,183.3 | 1,975.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,189.6 | 1,975.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 834.0 | 3.65× faster |
| where | 1,024 elements | 1,047.6 | 287.2 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,845.9 | 504.2 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 625.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,729.5 | 2,375.0 | 3.68× faster |
| array equal | 1,024 elements | 1,249.2 | 339.8 | 3.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,833.5 | 1,042.0 | 3.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,283.3 | 6,600.0 | 3.68× faster |
| full like | 1,024 elements | 759.2 | 206.3 | 3.68× faster |
| take | 3 elements | 597.5 | 162.3 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,804.2 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,583.0 | 3.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,304.2 | 6,595.8 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,834.0 | 1,583.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| trace | 1 × 3 | 689.6 | 186.7 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,187.0 | 1,667.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,458.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,520.5 | 1,750.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,709.0 | 458.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,729.5 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 708.0 | 3.77× faster |
| Output reuse: not equal | 512 × 3, float64 | 972.9 | 258.3 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,081.2 | 1,875.0 | 3.78× faster |
| ones | 1,024 elements | 711.7 | 188.4 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,823.0 | 6,564.6 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,541.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,312.5 | 875.0 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 216.6 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,881.3 | 6,560.4 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,770.5 | 1,520.5 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 417.0 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 854.5 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.5 | 3.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 916.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,542.0 | 1,708.0 | 3.83× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,102.1 | 287.5 | 3.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 875.0 | 3.83× faster |
| identity | 32 × 32 | 1,257.5 | 327.5 | 3.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,520.5 | 916.5 | 3.84× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 212.5 | 3.84× faster |
| stack | 3 elements | 1,233.2 | 320.7 | 3.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 464.6 | 120.8 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,375.0 | 1,395.5 | 3.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,381.2 | 6,585.4 | 3.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 120.9 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.5 | 1,500.0 | 3.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 250.0 | 3.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,541.7 | 6,600.0 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,856.3 | 995.8 | 3.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,727.1 | 445.9 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,667.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.5 | 1,416.0 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,241.7 | 833.3 | 3.89× faster |
| isneginf | 1,024 elements | 1,156.9 | 296.9 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,702.1 | 6,591.7 | 3.90× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,508.4 | 1,412.5 | 3.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,512.5 | 1,412.5 | 3.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,222.9 | 825.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,583.0 | 917.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,270.5 | 834.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 583.0 | 3.93× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 245.9 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,802.1 | 6,554.1 | 3.94× faster |
| round | 1,024 elements | 774.5 | 196.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 708.0 | 3.94× faster |
| around | 1,024 elements | 777.3 | 197.1 | 3.94× faster |
| bincount | 1,024 elements | 1,551.0 | 392.7 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 854.5 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 458.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 643.7 | 162.5 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.0 | 131.0 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,618.7 | 408.3 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,541.0 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.1 | 545.9 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,542.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,166.5 | 1,542.0 | 4.00× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.5 | 166.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| expand dims | 3 elements | 929.0 | 231.7 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 450.7 | 112.4 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.9 | 131.1 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 666.0 | 166.0 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,541.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| expand dims | 1,024 elements | 936.7 | 233.1 | 4.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,041.0 | 4.02× faster |
| ravel multi index | 3 elements | 606.7 | 150.8 | 4.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,709.0 | 1,416.0 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 528.4 | 130.9 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,416.0 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.0 | 124.6 | 4.06× faster |
| broadcast shapes | 3 elements | 760.2 | 186.7 | 4.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.6 | 132.7 | 4.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.2 | 133.6 | 4.10× faster |
| broadcast shapes | 1,024 elements | 767.3 | 186.7 | 4.11× faster |
| integer true divide | 3 elements, int64 | 527.0 | 128.1 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 166.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 126.9 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.9 | 125.5 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 542.0 | 4.15× faster |
| fromiter | 1,024 elements | 11,820.0 | 2,838.5 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.4 | 404.2 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.9 | 132.5 | 4.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,020.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,679.2 | 402.1 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.4 | 187.5 | 4.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,385.4 | 808.3 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.7 | 126.9 | 4.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.8 | 195.8 | 4.19× faster |
| integer divide | 3 elements, int64 | 536.6 | 128.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,470.0 | 1,065.4 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,143.7 | 510.4 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 529.7 | 126.0 | 4.20× faster |
| argmax | 1,024 elements | 1,305.8 | 310.2 | 4.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,856.3 | 4,698.9 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.1 | 121.5 | 4.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,091.7 | 493.8 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| ptp | 1,024 elements | 1,500.4 | 352.5 | 4.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 875.0 | 4.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 875.0 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,250.0 | 4.28× faster |
| Array method: sum | 3 elements | 379.8 | 88.6 | 4.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 187.5 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.5 | 417.0 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,250.0 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.3 | 126.5 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,166.6 | 270.8 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,422.9 | 329.1 | 4.32× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.9 | 127.5 | 4.33× faster |
| Array protocol: iter | 1,024 int64 elements | 20,125.8 | 4,636.4 | 4.34× faster |
| identity | 2 × 2 | 936.2 | 215.2 | 4.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.9 | 126.4 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| Array method: mean | 1,024 elements | 1,368.3 | 313.5 | 4.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,183.3 | 270.9 | 4.37× faster |
| interp.unordered | 3 elements | 518.5 | 118.7 | 4.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.5 | 123.1 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 209.0 | 4.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 917.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.9 | 477.1 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,520.5 | 2,167.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 916.5 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 604.5 | 4.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 916.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 608.4 | 137.5 | 4.42× faster |
| array split | 1,024 elements | 3,550.6 | 801.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| meshgrid | two 3-element vectors | 5,863.5 | 1,316.9 | 4.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,270.8 | 954.2 | 4.48× faster |
| interp | 3 elements | 519.2 | 116.0 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 667.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 937.5 | 208.0 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,995.8 | 1,104.1 | 4.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 625.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,646.0 | 583.0 | 4.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.0 | 917.0 | 4.54× faster |
| broadcast to | 3 elements | 1,382.7 | 303.8 | 4.55× faster |
| broadcast to | 1,024 elements | 1,376.9 | 302.3 | 4.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.5 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 708.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| split | 1,024 elements | 3,909.8 | 855.2 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 291.0 | 4.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.0 | 99.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 562.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 562.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 562.5 | 4.59× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| integer operator.true divide | 3 elements, int64 | 560.8 | 121.6 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.9 | 97.7 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,143.7 | 462.5 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 773.0 | 166.6 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 583.5 | 4.64× faster |
| prod | 1,024 elements | 2,175.2 | 468.5 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,354.1 | 291.6 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| indices | 32 × 32 | 2,075.8 | 444.8 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 456.8 | 97.7 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,131.3 | 454.2 | 4.69× faster |
| array split | 3 elements | 3,078.1 | 655.8 | 4.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,208.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,833.4 | 1,450.0 | 4.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.5 | 875.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 583.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 458.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 475.0 | 4.74× faster |
| full | 3 elements | 482.1 | 101.7 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,587.5 | 545.8 | 4.74× faster |
| ones like | 1,024 elements | 884.6 | 186.2 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| matmul | 3 elements | 514.0 | 108.1 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.9 | 325.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 958.0 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.4 | 92.0 | 4.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 600.0 | 4.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 916.5 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 417.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 458.0 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 604.5 | 4.83× faster |
| split | 3 elements | 3,427.5 | 710.2 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| zeros like | 1,024 elements | 795.9 | 164.3 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.9 | 98.3 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.6 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.5 | 4.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,964.6 | 6,783.4 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.8 | 1,002.0 | 4.86× faster |
| where | 3 elements | 520.5 | 107.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,650.0 | 543.7 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D vector addition | existing row, tuple as right operand | 456.0 | 93.3 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.7 | 91.7 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.5 | 97.5 | 4.91× faster |
| full like | 3 elements | 593.1 | 120.8 | 4.91× faster |
| vecdot | 3 elements | 469.4 | 95.6 | 4.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 585.5 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,667.0 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 812.5 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.1 | 89.8 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 625.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 708.0 | 4.94× faster |
| nonzero | 1,024 elements | 2,414.6 | 488.3 | 4.94× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,325.0 | 6,737.5 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.7 | 93.8 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 916.5 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.2 | 90.9 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 625.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 480.5 | 96.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,604.0 | 917.0 | 5.02× faster |
| repeat | 3 elements | 565.2 | 112.5 | 5.02× faster |
| remainder | 1,024 elements | 5,230.0 | 1,039.6 | 5.03× faster |
| mod | 1,024 elements | 5,231.6 | 1,039.1 | 5.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 583.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 479.5 | 5.04× faster |
| sum | 1,024 elements | 1,065.6 | 210.8 | 5.06× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 479.2 | 94.5 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.4 | 558.3 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| std | 1,024 elements | 5,539.0 | 1,084.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 583.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.9 | 91.5 | 5.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,272.9 | 443.8 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.7 | 92.6 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 458.0 | 5.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,843.7 | 358.3 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,987.5 | 5,820.8 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 864.6 | 5.16× faster |
| Output reuse: stack | 512 × 3, float64 | 6,108.3 | 1,181.2 | 5.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.5 | 92.1 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 458.0 | 5.23× faster |
| rad2deg | 1,024 elements | 1,273.9 | 243.5 | 5.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,679.2 | 320.9 | 5.23× faster |
| degrees | 1,024 elements | 1,272.4 | 243.0 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,188.0 | 417.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 250.0 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 506.4 | 96.1 | 5.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,104.0 | 1,917.0 | 5.27× faster |
| amax | 1,024 elements | 925.6 | 175.5 | 5.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| amin | 1,024 elements | 924.8 | 175.1 | 5.28× faster |
| zeros like: dtype=bool | 8 elements | 704.2 | 133.3 | 5.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,579.2 | 5,787.5 | 5.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,820.8 | 533.3 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 304.0 | 57.4 | 5.30× faster |
| clip | 1,024 elements | 1,908.1 | 359.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.5 | 125.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,896.0 | 542.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,792.0 | 5.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 542.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,166.5 | 1,875.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 325.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| zeros like: dtype=float | 8 elements | 704.2 | 129.2 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 706.3 | 129.2 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 792.0 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 792.0 | 5.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,792.0 | 5.49× faster |
| interp.unordered | 1,024 elements | 51,859.8 | 9,438.1 | 5.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.5 | 5.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 625.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 437.5 | 5.54× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.0 | 275.0 | 5.55× faster |
| Array method: any | 1,024 elements | 1,113.3 | 200.4 | 5.56× faster |
| random.randint | 1,024 elements | 8,527.9 | 1,532.5 | 5.56× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,533.3 | 275.0 | 5.58× faster |
| Array method: all | 3 elements | 664.7 | 119.2 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,649.0 | 648.1 | 5.63× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 212.5 | 5.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| linspace: dtype=float64 | 512 samples | 2,993.8 | 529.2 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.0 | 542.0 | 5.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 542.0 | 5.69× faster |
| radians | 1,024 elements | 1,273.9 | 223.9 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,395.8 | 770.9 | 5.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 167.0 | 5.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,085.4 | 537.5 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 1,154.2 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,646.0 | 459.0 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,834.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 417.0 | 5.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 459.0 | 5.81× faster |
| deg2rad | 1,024 elements | 1,273.2 | 218.8 | 5.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| fabs | 1,024 elements | 1,287.9 | 220.6 | 5.84× faster |
| argwhere | 1,024 elements | 3,736.6 | 639.7 | 5.84× faster |
| Output reuse: sum | 8 × 3, float64 | 1,195.9 | 204.2 | 5.86× faster |
| argmax | 3 elements | 616.0 | 104.2 | 5.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,170.8 | 366.7 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 667.0 | 5.93× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 295.8 | 5.97× faster |
| argmin | 3 elements | 622.1 | 104.2 | 5.97× faster |
| Array method: mean | 3 elements | 1,174.4 | 196.7 | 5.97× faster |
| searchsorted | 3 elements | 573.3 | 96.0 | 5.97× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,541.7 | 425.0 | 5.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| unique: return index | 512 elements | 13,643.7 | 2,275.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,229.2 | 370.8 | 6.01× faster |
| tile | 1,024 elements | 1,927.3 | 320.4 | 6.02× faster |
| in-place right shift | 3 elements | 500.0 | 83.0 | 6.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,795.8 | 1,291.7 | 6.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 417.0 | 6.04× faster |
| inner | 3 elements | 467.9 | 77.3 | 6.05× faster |
| ones | 3 elements | 541.3 | 89.4 | 6.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 500.0 | 6.08× faster |
| hstack | 3 elements | 822.5 | 135.0 | 6.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,400.0 | 391.7 | 6.13× faster |
| operator.matmul | 3 elements | 520.8 | 84.6 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 156.3 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 229.5 | 6.17× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.4 | 187.5 | 6.18× faster |
| Output reuse: logical xor | 8 × 3, float64 | 931.3 | 150.0 | 6.21× faster |
| argsort | 3 elements, non-monotonic | 739.4 | 118.3 | 6.25× faster |
| around | 3 elements | 610.6 | 97.5 | 6.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 943.7 | 150.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 195.9 | 6.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,658.3 | 262.5 | 6.32× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,106.3 | 175.0 | 6.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 229.5 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 209.0 | 6.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,354.1 | 6.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 500.0 | 6.42× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 145.9 | 6.43× faster |
| mean | 1,024 elements | 1,581.5 | 245.6 | 6.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,959.0 | 458.0 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.0 | 458.0 | 6.50× faster |
| linspace: dtype=int64 | 512 samples | 3,741.6 | 575.0 | 6.51× faster |
| unique: return index | 8 elements | 2,662.5 | 408.3 | 6.52× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 187.5 | 6.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 854.2 | 6.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 437.5 | 6.57× faster |
| dot | 3 elements | 364.5 | 55.4 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 365.3 | 55.5 | 6.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 417.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 416.5 | 6.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.5 | 791.5 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.5 | 792.0 | 6.63× faster |
| 2D vector dot product | pre-existing rows | 364.6 | 54.7 | 6.67× faster |
| diagflat | 32 elements | 2,519.2 | 375.4 | 6.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,183.4 | 175.0 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 4,510.4 | 666.6 | 6.77× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 260.5 | 6.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,187.5 | 175.0 | 6.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 625.0 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 458.0 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| Arguments: unique options | 512 elements | 20,231.2 | 2,950.0 | 6.86× faster |
| Output reuse: take | 8 × 3, float64 | 1,033.4 | 150.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,479.0 | 791.0 | 6.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 416.0 | 6.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 116.7 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 209.0 | 6.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.5 | 459.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 711.5 | 100.8 | 7.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 291.5 | 7.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,506.2 | 1,766.7 | 7.08× faster |
| squared length | 3 elements | 382.4 | 53.9 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 3,370.9 | 475.0 | 7.10× faster |
| 3D vector squared length | pre-existing rows | 382.8 | 53.9 | 7.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| 2D vector squared length | pre-existing rows | 381.0 | 53.2 | 7.16× faster |
| round | 3 elements | 607.3 | 84.7 | 7.17× faster |
| isclose | 1,024 elements | 9,771.7 | 1,361.9 | 7.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,445.8 | 339.6 | 7.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,277.1 | 1,704.2 | 7.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,500.0 | 345.8 | 7.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,308.4 | 1,700.0 | 7.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,512.5 | 208.4 | 7.26× faster |
| argmin | 1,024 elements | 1,306.0 | 179.8 | 7.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 458.0 | 7.28× faster |
| linspace: dtype=int64 | 8 samples | 2,964.6 | 398.0 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.0 | 1,584.0 | 7.47× faster |
| linspace: dtype=float64 | 8 samples | 2,564.6 | 341.7 | 7.51× faster |
| outer | 3 elements | 1,085.4 | 144.6 | 7.51× faster |
| ptp | 3 elements | 1,309.8 | 174.2 | 7.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,854.1 | 379.1 | 7.53× faster |
| allclose | 1,024 elements | 10,728.3 | 1,424.2 | 7.53× faster |
| isposinf | 1,024 elements | 1,482.5 | 195.4 | 7.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,506.3 | 197.9 | 7.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 458.0 | 7.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,958.3 | 2,716.7 | 7.71× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 123.0 | 7.72× faster |
| cumsum | 3 elements | 864.0 | 111.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,466.6 | 700.0 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,172.7 | 149.4 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,208.1 | 533.5 | 7.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 667.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| random.uniform | 3 elements | 1,071.3 | 133.7 | 8.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 375.0 | 8.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.8 | 204.1 | 8.06× faster |
| outer | 1,024 elements | 8,662.1 | 1,072.7 | 8.08× faster |
| isneginf | 3 elements | 798.8 | 98.5 | 8.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 292.0 | 8.13× faster |
| squared distance | 3 elements | 626.5 | 77.0 | 8.14× faster |
| zeros like | 3 elements | 634.5 | 77.9 | 8.15× faster |
| 3D vector squared distance | pre-existing rows | 629.9 | 77.2 | 8.16× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,633.3 | 200.0 | 8.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.2 | 118.8 | 8.24× faster |
| cross | 1,024 × 3 | 14,844.2 | 1,797.8 | 8.26× faster |
| linspace: retstep=True | 512 samples | 2,820.8 | 341.6 | 8.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,183.3 | 504.2 | 8.30× faster |
| linspace: dtype=bool | 8 samples | 2,737.5 | 329.2 | 8.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,216.7 | 145.9 | 8.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 375.0 | 8.39× faster |
| diagflat | 3 elements | 2,214.0 | 263.8 | 8.39× faster |
| prod | 3 elements | 864.0 | 102.7 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 626.2 | 74.4 | 8.42× faster |
| linspace: endpoint=False | 512 samples | 2,635.4 | 312.5 | 8.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 375.0 | 8.44× faster |
| indices | 2 × 2 | 1,490.8 | 176.0 | 8.47× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,102.1 | 129.2 | 8.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,545.8 | 650.0 | 8.53× faster |
| cumprod | 3 elements | 819.8 | 95.7 | 8.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,154.2 | 133.4 | 8.65× faster |
| linspace: retstep=True | 8 samples | 2,391.6 | 275.0 | 8.70× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,041.5 | 1,375.0 | 8.76× faster |
| Output reuse: take | 512 × 3, float64 | 3,895.8 | 441.7 | 8.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,125.0 | 354.2 | 8.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 333.0 | 8.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,039.6 | 116.6 | 8.92× faster |
| linspace: endpoint=False | 8 samples | 2,212.5 | 245.9 | 9.00× faster |
| any | 3 elements | 1,127.9 | 125.2 | 9.01× faster |
| interp.periodic | 3 elements | 5,206.9 | 570.4 | 9.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 3D vector distance | pre-existing rows | 957.0 | 103.3 | 9.26× faster |
| distance | 3 elements | 959.5 | 103.1 | 9.31× faster |
| amax | 3 elements | 826.7 | 87.0 | 9.50× faster |
| linspace | 1,024 elements | 2,971.4 | 312.6 | 9.51× faster |
| sum | 3 elements | 852.8 | 89.6 | 9.52× faster |
| 2D vector distance | pre-existing rows | 958.1 | 100.0 | 9.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.5 | 250.0 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,172.9 | 225.0 | 9.66× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| amin | 3 elements | 827.0 | 85.5 | 9.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,212.5 | 125.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,145.5 | 625.0 | 9.83× faster |
| clip | 3 elements | 1,177.9 | 117.0 | 10.07× faster |
| Output reuse: mean | 8 × 3, float64 | 2,058.3 | 204.2 | 10.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 604.5 | 10.13× faster |
| roll | 1,024 elements | 3,572.9 | 351.7 | 10.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 167.0 | 10.23× faster |
| isposinf | 3 elements | 1,030.4 | 99.2 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.5 | 584.0 | 10.42× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 175.0 | 10.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,689.5 | 158.3 | 10.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 292.0 | 10.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,479.5 | 604.5 | 10.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 604.5 | 10.72× faster |
| linalg.norm | 3 elements | 672.9 | 62.0 | 10.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,285.4 | 668.7 | 10.89× faster |
| mean | 3 elements | 1,380.6 | 124.4 | 11.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 583.0 | 11.15× faster |
| 3D vector length (norm) | pre-existing rows | 692.1 | 62.0 | 11.16× faster |
| 2D vector length (norm) | pre-existing rows | 690.3 | 61.0 | 11.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.5 | 11.39× faster |
| nansum | 3 elements, finite/NaN | 2,134.2 | 182.5 | 11.69× faster |
| random.randint | 3 elements | 2,178.8 | 185.2 | 11.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 125.0 | 11.90× faster |
| interp | 1,024 elements | 4,968.5 | 412.9 | 12.03× faster |
| any | 1,024 elements | 1,525.4 | 125.2 | 12.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,954.2 | 1,216.7 | 12.29× faster |
| all | 3 elements | 1,063.5 | 84.8 | 12.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,771.0 | 458.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,589.6 | 204.2 | 12.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| linalg.det | 3 × 3 | 1,417.5 | 111.6 | 12.70× faster |
| unique: return counts | 8 elements | 4,445.9 | 350.0 | 12.70× faster |
| Output reuse: var | 8 × 3, float64 | 5,093.7 | 400.0 | 12.73× faster |
| determinant | 3 × 3 | 1,413.6 | 111.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| roll | 3 elements | 3,336.5 | 254.2 | 13.13× faster |
| Output reuse: std | 8 × 3, float64 | 5,375.0 | 408.4 | 13.16× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,883.3 | 2,325.0 | 13.28× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,645.8 | 570.8 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 459.0 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,209.0 | 458.0 | 13.56× faster |
| argwhere | 3 elements | 1,250.6 | 92.2 | 13.56× faster |
| Arguments: unique equal nan | 8 elements | 4,327.1 | 312.5 | 13.85× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,450.0 | 2,256.3 | 13.94× faster |
| tile | 3 elements | 1,623.1 | 116.0 | 13.99× faster |
| normalize | 3 elements | 1,074.1 | 76.4 | 14.06× faster |
| linspace | 3 elements | 2,274.6 | 161.2 | 14.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,334.0 | 375.0 | 14.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 129.2 | 14.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,306.3 | 158.4 | 14.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,885.4 | 2,325.0 | 14.57× faster |
| Arguments: unique options | 8 elements | 7,552.1 | 516.7 | 14.62× faster |
| 3D vector normalization | pre-existing rows | 1,123.7 | 76.5 | 14.69× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,629.2 | 1,873.0 | 14.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 417.0 | 14.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,827.1 | 1,875.0 | 14.84× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,168.8 | 2,300.0 | 14.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,760.4 | 454.2 | 14.88× faster |
| 2D vector normalization | pre-existing rows | 1,122.9 | 75.3 | 14.91× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,786.7 | 1,852.7 | 15.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,187.5 | 345.8 | 15.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,954.2 | 1,850.0 | 15.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 375.0 | 15.22× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,270.8 | 1,854.2 | 15.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,125.0 | 333.0 | 15.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,812.5 | 375.0 | 15.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,166.0 | 333.0 | 15.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,775.0 | 816.7 | 15.64× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,922.9 | 1,616.6 | 16.04× faster |
| Arguments: var correction | 8 × 3, float64 | 5,150.0 | 320.8 | 16.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 334.0 | 16.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,991.7 | 1,610.4 | 16.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.0 | 333.0 | 16.26× faster |
| nanmin | 3 elements, finite/NaN | 1,528.7 | 92.9 | 16.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,120.8 | 308.3 | 16.61× faster |
| nanmax | 3 elements, finite/NaN | 1,523.7 | 91.5 | 16.65× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,522.9 | 329.2 | 16.78× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.5 | 333.0 | 16.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,810.5 | 1,585.5 | 16.91× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,866.7 | 1,587.5 | 16.92× faster |
| random.seed | seed value | 1,512.3 | 88.3 | 17.13× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,410.4 | 308.3 | 17.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,539.5 | 308.3 | 17.97× faster |
| Array protocol: contains | 3 int64 elements | 967.1 | 51.7 | 18.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,718.7 | 695.8 | 19.72× faster |
| unique | 3 elements | 3,709.0 | 182.8 | 20.29× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,850.0 | 616.7 | 25.70× faster |
| std | 3 elements | 4,741.7 | 173.5 | 27.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,961.3 | 1,321.9 | 28.72× faster |
| unique: axis=0, return index | 8 × 2 | 12,987.5 | 450.0 | 28.86× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,927.0 | 604.2 | 29.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,187.5 | 5,425.0 | 31.74× faster |
| unique: axis=0, return counts | 512 × 2 | 125,343.8 | 3,945.8 | 31.77× faster |
| unique: axis=0, return counts | 8 × 2 | 14,685.4 | 452.0 | 32.49× faster |
| isclose | 3 elements | 7,345.0 | 216.2 | 33.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,237.5 | 3,987.5 | 35.42× faster |
| unique: axis=0, return index | 512 × 2 | 133,725.0 | 3,400.0 | 39.33× faster |
| allclose | 3 elements | 8,252.5 | 122.9 | 67.15× faster |
| 3D vector cross product | pre-existing rows | 9,542.7 | 81.0 | 117.81× faster |
| cross | 3 elements | 9,564.3 | 80.9 | 118.22× faster |
| Array protocol: repr | 3 int64 elements | 10,102.3 | 82.7 | 122.16× faster |
| coplanar | 4 points | 11,826.0 | 49.4 | 239.39× faster |
| coplanar | 1,024 points | 694,910.8 | 1,082.1 | 642.19× faster |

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

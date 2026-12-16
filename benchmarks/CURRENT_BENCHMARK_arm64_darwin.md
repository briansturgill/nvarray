# nvarray full benchmark (arm64, darwin)

**2026-12-16 03:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.13× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 314.6 | 1.03× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.7 | 2,835.2 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 4,033.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 3 elements | 59.0 | 59.0 | same speed |
| asarray | 3 elements | 59.2 | 59.0 | 1.00× faster |
| asarray | 1,024 elements | 59.0 | 58.7 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,937.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 209.1 | 206.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.9 | 11,850.0 | 1.02× faster |
| Array method: reshape | 1,024 elements | 144.1 | 134.6 | 1.07× faster |
| Array method: tolist | 3 elements | 110.6 | 102.7 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 209.6 | 192.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,708.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,061.3 | 10,899.6 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.5 | 6,875.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,505.4 | 46,550.8 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,466.0 | 51,071.5 | 1.14× faster |
| repeat | 1,024 elements | 1,266.5 | 1,106.3 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,626.7 | 58,119.2 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 792.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.6 | 1,075.3 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,458.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,739.6 | 38,312.9 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.5 | 6,625.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 1,024 elements | 152.1 | 128.3 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,625.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 18,791.0 | 1.19× faster |
| Array method: transpose | 3 elements | 151.9 | 127.5 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 345.8 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,677.0 | 8,741.7 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,281.3 | 5,135.4 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 112.5 | 91.7 | 1.23× faster |
| Array method: ravel | 3 elements | 96.1 | 77.5 | 1.24× faster |
| Array method: reshape | 3 elements | 144.3 | 115.3 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.4 | 77.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,745.8 | 5,362.5 | 1.26× faster |
| arcsinh | 1,024 elements | 7,367.3 | 5,854.4 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 593.8 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.2 | 136.0 | 1.28× faster |
| vecdot | 1,024 elements | 612.9 | 478.1 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 102.3 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 7,417.0 | 1.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,167.0 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,404.2 | 11,541.7 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,429.2 | 11,543.8 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,539.6 | 11,616.6 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 327.0 | 1.34× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,787.5 | 1.35× faster |
| squeeze | 1 × 3 | 194.6 | 143.1 | 1.36× faster |
| zeros | 1,024 elements | 243.8 | 179.2 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,104.5 | 6,666.5 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 1,708.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 395.5 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,187.5 | 866.7 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,833.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,000.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.9 | 1,076.1 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 229.1 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 195.8 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 6,792.0 | 1.38× faster |
| left shift | 1,024 elements | 461.4 | 332.9 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,125.0 | 1.39× faster |
| float64 | scalar 1,024 | 86.3 | 62.1 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 7,417.0 | 1.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 570.8 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,083.0 | 7,208.5 | 1.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 187.5 | 1.40× faster |
| float64 | scalar 3 | 86.7 | 61.9 | 1.40× faster |
| right shift | 1,024 elements | 492.9 | 350.7 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,679.1 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,709.0 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 325.0 | 229.1 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 506.3 | 355.7 | 1.42× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 225.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 1,709.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 506.9 | 354.5 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 1,708.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: arctan | 8 × 3, float64 | 331.2 | 229.1 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,208.5 | 1.45× faster |
| true divide | 1,024 elements | 486.8 | 335.7 | 1.45× faster |
| operator.left shift | 1,024 elements | 473.9 | 326.6 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,167.0 | 1.45× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 175.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,166.5 | 1.45× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 416.0 | 1.45× faster |
| operator.right shift | 1,024 elements | 504.1 | 346.3 | 1.46× faster |
| divide | 1,024 elements | 487.6 | 334.4 | 1.46× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 729.5 | 500.0 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 3,227.1 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 816.6 | 558.3 | 1.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,375.0 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 220.8 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 792.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 308.3 | 208.4 | 1.48× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.5 | 212.5 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 554.1 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 339.6 | 229.1 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 233.3 | 1.48× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 210.4 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,044.1 | 1,374.8 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,606.2 | 1,079.9 | 1.49× faster |
| log | 1,024 elements | 3,246.0 | 2,180.8 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 141.9 | 95.0 | 1.49× faster |
| atleast 1d | 3 elements | 158.8 | 106.2 | 1.50× faster |
| frombuffer.writable | 3 elements | 142.5 | 95.2 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| flip | 1,024 elements | 267.3 | 178.3 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,615.7 | 1,075.1 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.8 | 2,475.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 8,167.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 159.6 | 105.8 | 1.51× faster |
| flip | 3 elements | 269.4 | 178.1 | 1.51× faster |
| nvarray | 1,024 elements | 243.3 | 160.6 | 1.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,125.0 | 1.52× faster |
| logical xor | 1,024 elements | 978.7 | 642.7 | 1.52× faster |
| cos | 1,024 elements | 2,850.6 | 1,871.0 | 1.52× faster |
| sqrt | 1,024 elements | 598.5 | 392.5 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 8,334.0 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,368.7 | 889.5 | 1.54× faster |
| iterable | 3 elements | 93.7 | 60.8 | 1.54× faster |
| sin | 1,024 elements | 2,772.7 | 1,797.3 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 331.2 | 214.6 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Output reuse: tan | 8 × 3, float64 | 322.9 | 208.4 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 7,792.0 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 7,625.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| log2 | 1,024 elements | 3,300.2 | 2,117.9 | 1.56× faster |
| maximum | 1,024 elements | 499.7 | 320.3 | 1.56× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 662.5 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 220.8 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,729.5 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 454.1 | 289.6 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 6,209.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,208.0 | 1.58× faster |
| iterable | 1,024 elements | 93.5 | 59.2 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,709.0 | 1.58× faster |
| minimum | 1,024 elements | 500.0 | 314.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,958.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,729.5 | 1.60× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,229.2 | 1.61× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 266.6 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,729.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,312.5 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,898.7 | 1,170.6 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 558.3 | 1.63× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,777.1 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 8,333.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 270.9 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,541.0 | 3,395.5 | 1.63× faster |
| var | 1,024 elements | 5,126.5 | 3,136.5 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.0 | 6,333.0 | 1.63× faster |
| log10 | 1,024 elements | 3,572.9 | 2,181.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,292.0 | 1.64× faster |
| power | 3 elements | 273.6 | 166.3 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 270.9 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.1 | 2,854.1 | 1.65× faster |
| pow | 3 elements | 273.7 | 166.1 | 1.65× faster |
| isnan | 1,024 elements | 384.2 | 233.1 | 1.65× faster |
| empty | 1,024 elements | 146.4 | 88.8 | 1.65× faster |
| isinf | 1,024 elements | 384.4 | 232.9 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 268.7 | 162.5 | 1.65× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,106.2 | 1,262.5 | 1.67× faster |
| expm1 | 1,024 elements | 3,232.1 | 1,933.1 | 1.67× faster |
| Array method: flatten | 1,024 elements | 339.6 | 202.9 | 1.67× faster |
| square | 1,024 elements | 409.2 | 244.4 | 1.67× faster |
| var | 3 elements | 4,381.9 | 2,614.6 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 258.4 | 1.68× faster |
| sinh | 1,024 elements | 3,497.9 | 2,083.3 | 1.68× faster |
| empty | 3 elements | 120.1 | 71.2 | 1.69× faster |
| Array method: copy | 1,024 elements | 342.1 | 202.8 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.5 | 6,208.0 | 1.69× faster |
| square | 3 elements | 236.0 | 139.4 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,521.0 | 6,208.0 | 1.69× faster |
| array | 3 elements | 225.2 | 132.4 | 1.70× faster |
| ndim | 1,024 elements | 120.6 | 70.8 | 1.70× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.8 | 216.7 | 1.71× faster |
| frombuffer | 1,024 elements | 160.0 | 93.5 | 1.71× faster |
| frombuffer | 3 elements | 160.2 | 93.5 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.2 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 254.1 | 1.72× faster |
| Output reuse: power | 8 × 3, float64 | 581.3 | 337.5 | 1.72× faster |
| zeros | 3 elements | 129.7 | 75.1 | 1.73× faster |
| sqrt out | 512 elements | 454.1 | 262.5 | 1.73× faster |
| nvarray | 3 elements | 128.8 | 74.2 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 391.7 | 1.74× faster |
| arccos | 1,024 elements | 4,173.9 | 2,385.0 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,554.2 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 370.8 | 1.75× faster |
| trunc | 1,024 elements | 409.0 | 232.3 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.9 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.1 | 370.8 | 1.76× faster |
| round.decimals | 1,024 elements | 1,963.8 | 1,112.1 | 1.77× faster |
| trunc | 3 elements | 237.1 | 134.2 | 1.77× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 368.7 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,093.5 | 1,742.7 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,666.0 | 2,625.0 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,477.1 | 3,079.2 | 1.78× faster |
| sin out | 512 elements | 1,772.9 | 995.8 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| around.decimals | 1,024 elements | 1,976.2 | 1,107.9 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,583.0 | 1.79× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,985.4 | 5,554.2 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 262.5 | 145.9 | 1.80× faster |
| Array method: flatten | 3 elements | 174.2 | 96.6 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,852.1 | 3,241.7 | 1.81× faster |
| arctan | 1,024 elements | 3,980.8 | 2,197.7 | 1.81× faster |
| add | 1,024 elements | 458.6 | 252.0 | 1.82× faster |
| isfinite | 1,024 elements | 371.7 | 204.2 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 743.7 | 408.3 | 1.82× faster |
| concatenate | 1,024 elements | 695.8 | 381.7 | 1.82× faster |
| Array method: copy | 3 elements | 170.6 | 93.4 | 1.83× faster |
| logical not | 1,024 elements | 639.2 | 349.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| linalg.norm | 1,024 elements | 831.5 | 451.8 | 1.84× faster |
| diagonal | 32 × 32 | 401.2 | 216.7 | 1.85× faster |
| arange | 1,024 elements | 425.2 | 229.6 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,166.0 | 1.86× faster |
| diagonal | 1 × 3 | 401.5 | 216.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 917.0 | 1.86× faster |
| fmin | 1,024 elements | 507.5 | 272.3 | 1.86× faster |
| fmax | 1,024 elements | 506.7 | 271.7 | 1.86× faster |
| multiply | 1,024 elements | 459.0 | 246.0 | 1.87× faster |
| subtract | 1,024 elements | 459.9 | 246.4 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 441.7 | 1.87× faster |
| remainder | 3 elements | 269.8 | 144.4 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 500.0 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 439.6 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 829.2 | 441.7 | 1.88× faster |
| mod | 3 elements | 271.8 | 144.3 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,125.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 375.0 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 456.9 | 241.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,167.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 7,125.0 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 320.8 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,547.9 | 812.5 | 1.91× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 437.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 917.0 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,487.5 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 208.3 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,375.0 | 1.91× faster |
| fromiter | 3 elements | 348.7 | 182.3 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 6,916.0 | 1.91× faster |
| tan | 1,024 elements | 3,564.4 | 1,861.6 | 1.91× faster |
| atleast 2d | 1,024 elements | 303.7 | 157.9 | 1.92× faster |
| fmin.different | 1,024 elements | 481.9 | 249.4 | 1.93× faster |
| bitwise or | 1,024 elements | 449.2 | 231.7 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| log1p | 1,024 elements | 4,582.7 | 2,359.0 | 1.94× faster |
| bitwise and | 1,024 elements | 450.5 | 231.9 | 1.94× faster |
| bitwise xor | 1,024 elements | 451.2 | 231.8 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,375.0 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 158.3 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 162.5 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.6 | 212.5 | 1.95× faster |
| bincount | 3 elements | 235.4 | 120.6 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 212.5 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 849.2 | 433.1 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 225.0 | 1.96× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,583.0 | 2,333.0 | 1.96× faster |
| size | 1,024 elements | 146.0 | 74.2 | 1.97× faster |
| normalize | 1,024 elements | 1,467.8 | 745.8 | 1.97× faster |
| size | 3 elements | 145.8 | 74.0 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 277.0 | 1.97× faster |
| atleast 2d | 3 elements | 304.8 | 154.6 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.8 | 162.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.0 | 1,667.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| copysign | 3 elements | 258.1 | 130.6 | 1.98× faster |
| empty like | 3 elements | 177.5 | 89.8 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 1,042.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 726.4 | 366.8 | 1.98× faster |
| integer operator.subtract | 1,024 elements, int64 | 468.7 | 236.6 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 237.5 | 1.98× faster |
| integer positive | 1,024 elements, int64 | 401.5 | 202.0 | 1.99× faster |
| rint | 1,024 elements | 408.1 | 205.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 125.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.6 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 403.5 | 200.7 | 2.01× faster |
| add | 3 elements | 261.2 | 129.6 | 2.02× faster |
| fabs | 3 elements | 236.7 | 117.3 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 1,750.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,770.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,584.0 | 1,770.5 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 233.4 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,187.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,459.0 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 279.2 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,223.9 | 1,095.5 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 541.7 | 266.7 | 2.03× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 129.2 | 2.03× faster |
| arcsinh | 3 elements | 251.9 | 123.7 | 2.04× faster |
| copy | 1,024 elements | 445.0 | 218.5 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,104.5 | 2.04× faster |
| operator.divmod | 1,024 elements | 2,252.3 | 1,105.4 | 2.04× faster |
| fmax | 3 elements | 266.2 | 130.6 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.2 | 227.2 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,458.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,790.2 | 1,365.2 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 279.2 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,615.8 | 789.4 | 2.05× faster |
| fmin | 3 elements | 267.9 | 130.8 | 2.05× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 854.5 | 417.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,621.9 | 790.2 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.1 | 361.0 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.2 | 233.4 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.8 | 226.1 | 2.06× faster |
| operator.xor | 1,024 elements | 467.3 | 227.3 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.3 | 258.3 | 2.06× faster |
| abs | 1,024 elements | 416.0 | 201.4 | 2.07× faster |
| integer less | 1,024 elements, int64 | 429.3 | 207.8 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.9 | 2.07× faster |
| divmod | 1,024 elements | 5,225.8 | 2,523.1 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| arange | 3 elements | 257.9 | 124.5 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 430.7 | 207.8 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 431.5 | 207.9 | 2.08× faster |
| degrees | 3 elements | 230.3 | 110.9 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| signbit | 1,024 elements | 352.9 | 169.8 | 2.08× faster |
| Output reuse: add | 512 × 3, float64 | 606.2 | 291.6 | 2.08× faster |
| pow | 1,024 elements | 7,680.3 | 3,690.9 | 2.08× faster |
| power | 1,024 elements | 7,680.7 | 3,690.4 | 2.08× faster |
| subtract | 3 elements | 258.4 | 124.1 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 434.3 | 207.8 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| reshape | 1,024 elements | 403.7 | 192.9 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 434.9 | 207.8 | 2.09× faster |
| floor divide | 3 elements | 270.0 | 128.9 | 2.09× faster |
| arctan2 | 1,024 elements | 6,829.1 | 3,255.8 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,062.5 | 1,459.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| absolute | 1,024 elements | 411.5 | 195.9 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 416.5 | 2.10× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 287.5 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 287.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,104.5 | 1,000.0 | 2.10× faster |
| negative | 1,024 elements | 415.3 | 197.3 | 2.10× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| arcsin | 3 elements | 241.9 | 114.8 | 2.11× faster |
| rad2deg | 3 elements | 231.8 | 110.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| multiply | 3 elements | 261.1 | 123.6 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.5 | 2.12× faster |
| radians | 3 elements | 230.5 | 108.8 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 441.2 | 208.2 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| Array method: astype | 3 elements | 212.7 | 100.3 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,850.0 | 7,912.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,218.8 | 1,979.2 | 2.13× faster |
| deg2rad | 3 elements | 232.4 | 108.7 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.6 | 107.8 | 2.14× faster |
| integer add | 1,024 elements, int64 | 449.8 | 210.0 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,106.3 | 6,110.4 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.9 | 207.7 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 446.4 | 207.5 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 447.0 | 207.6 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 792.0 | 2.16× faster |
| Arguments: var correction | 512 × 3, float64 | 13,062.5 | 6,047.9 | 2.16× faster |
| arctan | 3 elements | 241.7 | 111.9 | 2.16× faster |
| log2 | 3 elements | 239.0 | 110.4 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.0 | 2,229.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| ceil | 1,024 elements | 411.0 | 189.5 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.3 | 207.6 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,792.0 | 2,208.0 | 2.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.8 | 193.3 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 958.5 | 2.17× faster |
| integer add | 3 elements, int64 | 254.7 | 117.0 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.1 | 207.6 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 762.5 | 350.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| integer operator.positive | 1,024 elements, int64 | 420.1 | 192.8 | 2.18× faster |
| rint | 3 elements | 232.1 | 106.5 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| bitwise invert | 1,024 elements | 407.0 | 186.6 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,459.0 | 5,250.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,584.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer absolute | 1,024 elements, int64 | 423.4 | 193.9 | 2.18× faster |
| log1p | 3 elements | 242.5 | 111.0 | 2.18× faster |
| bitwise not | 1,024 elements | 408.2 | 186.7 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,829.1 | 835.4 | 2.19× faster |
| log | 3 elements | 239.0 | 109.0 | 2.19× faster |
| sinh | 3 elements | 240.8 | 109.8 | 2.19× faster |
| logical xor | 3 elements | 260.7 | 118.8 | 2.19× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.2 | 116.7 | 2.20× faster |
| floor | 1,024 elements | 409.7 | 186.6 | 2.20× faster |
| expm1 | 3 elements | 240.2 | 109.4 | 2.20× faster |
| integer abs | 1,024 elements, int64 | 422.5 | 192.4 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 312.5 | 2.20× faster |
| sign | 1,024 elements | 983.3 | 446.7 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.1 | 208.1 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| invert | 1,024 elements | 411.3 | 186.5 | 2.21× faster |
| concatenate | 3 elements | 387.1 | 175.4 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 179.1 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| log10 | 3 elements | 239.2 | 108.1 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 116.6 | 2.22× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 116.6 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 5,208.5 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,420.9 | 6,041.6 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 112.5 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 112.5 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 202.1 | 90.8 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,416.5 | 2.23× faster |
| fmin.different | 3 elements | 243.1 | 109.0 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,083.0 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 448.0 | 2.23× faster |
| unique | 1,024 elements | 13,634.6 | 6,107.1 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,334.0 | 2.23× faster |
| integer operator.negative | 1,024 elements, int64 | 411.7 | 184.2 | 2.24× faster |
| random.rand | 1,024 elements | 3,776.3 | 1,686.5 | 2.24× faster |
| exp | 3 elements | 237.1 | 105.8 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.5 | 4,208.0 | 2.24× faster |
| 3D vector addition | pre-existing rows | 277.9 | 123.9 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 4,375.0 | 2.25× faster |
| Array method: min | 1,024 elements | 473.8 | 210.8 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,629.1 | 6,056.3 | 2.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,964.6 | 5,758.3 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.3 | 127.5 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 466.0 | 206.8 | 2.25× faster |
| empty like | 1,024 elements | 203.8 | 90.4 | 2.25× faster |
| 2D vector addition | pre-existing rows | 277.2 | 122.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,292.0 | 2.26× faster |
| shape | 1,024 elements | 134.8 | 59.6 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,521.0 | 4,208.5 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 914.6 | 404.1 | 2.26× faster |
| Array method: all | 1,024 elements | 1,055.8 | 466.4 | 2.26× faster |
| logical or | 3 elements | 267.6 | 118.2 | 2.26× faster |
| Array method: max | 1,024 elements | 473.8 | 209.1 | 2.27× faster |
| true divide | 3 elements | 253.5 | 111.8 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,292.0 | 2.27× faster |
| divide | 3 elements | 254.2 | 111.7 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,041.6 | 8,802.1 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 750.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,771.0 | 5,166.5 | 2.28× faster |
| shape | 3 elements | 135.0 | 59.2 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,895.5 | 5,208.0 | 2.28× faster |
| 3D vector subtraction | pre-existing rows | 275.2 | 120.3 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,956.3 | 5,658.4 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,000.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,000.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| logical and | 1,024 elements | 1,069.3 | 465.7 | 2.30× faster |
| arcsin | 1,024 elements | 4,538.1 | 1,968.1 | 2.31× faster |
| 2D vector subtraction | pre-existing rows | 273.5 | 118.4 | 2.31× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.5 | 119.2 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 416.4 | 180.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| integer multiply | 3 elements, int64 | 257.5 | 111.0 | 2.32× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.8 | 116.7 | 2.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,906.2 | 2.32× faster |
| isfinite | 3 elements | 235.0 | 101.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,791.5 | 5,062.5 | 2.33× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.7 | 119.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| signbit | 3 elements | 226.5 | 97.1 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,000.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| vstack | 1,024 elements | 1,478.8 | 632.5 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,593.7 | 681.1 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,592.9 | 680.7 | 2.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,209.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,834.0 | 5,041.0 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,456.3 | 5,712.5 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,041.0 | 2.36× faster |
| isnan | 3 elements | 234.4 | 99.2 | 2.36× faster |
| operator.divmod | 3 elements | 606.4 | 256.4 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,541.0 | 4,875.0 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,854.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 334.0 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 333.5 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 281.5 | 118.5 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 333.0 | 2.38× faster |
| isinf | 3 elements | 234.6 | 98.7 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,600.1 | 672.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,750.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 875.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| arctan2 | 3 elements | 269.2 | 112.9 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 645.5 | 270.5 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 895.5 | 375.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,167.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,075.0 | 9,222.3 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| integer power | 3 elements, int64 | 254.9 | 106.1 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 245.8 | 2.41× faster |
| integer subtract | 3 elements, int64 | 264.6 | 109.8 | 2.41× faster |
| Arguments: std correction | 512 × 3, float64 | 13,491.6 | 5,583.4 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,383.4 | 570.8 | 2.42× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 245.8 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| integer pow | 3 elements, int64 | 255.1 | 105.2 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| reshape | 3 elements | 415.8 | 171.2 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,222.9 | 912.5 | 2.44× faster |
| maximum | 3 elements | 263.1 | 108.0 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 333.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,271.0 | 1,750.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.0 | 375.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 375.0 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.5 | 375.0 | 2.44× faster |
| integer divmod | 3 elements, int64 | 599.1 | 245.1 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 375.0 | 2.45× faster |
| minimum | 3 elements | 262.9 | 107.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,917.0 | 2.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 4,833.0 | 2.46× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.9 | 516.7 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,021.0 | 3,666.5 | 2.46× faster |
| arccos | 3 elements | 234.6 | 95.3 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,396.0 | 4,625.0 | 2.46× faster |
| in-place power | 1,024 elements | 667.0 | 270.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,666.5 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| unravel index | 3 elements | 468.3 | 189.4 | 2.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,062.5 | 429.2 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 272.5 | 110.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,917.0 | 2.48× faster |
| transpose | 16 × 64 | 237.7 | 95.8 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 4,583.0 | 2.48× faster |
| transpose | 1 × 3 | 237.9 | 95.8 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,412.5 | 3,789.6 | 2.48× faster |
| hypot | 3 elements | 258.8 | 103.8 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,729.0 | 3,500.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,854.5 | 4,750.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| integer floor divide | 3 elements, int64 | 254.3 | 101.7 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,666.0 | 3,459.0 | 2.51× faster |
| integer mod | 3 elements, int64 | 254.3 | 101.5 | 2.51× faster |
| integer remainder | 3 elements, int64 | 254.5 | 101.5 | 2.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| Output reuse: round | 8 × 3, float64 | 629.1 | 250.0 | 2.52× faster |
| tan | 3 elements | 237.6 | 94.3 | 2.52× faster |
| squared distance | 1,024 elements | 975.1 | 386.4 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 162.5 | 2.53× faster |
| column stack | 1,024 elements | 1,871.9 | 739.8 | 2.53× faster |
| cos | 3 elements | 237.7 | 93.9 | 2.53× faster |
| count nonzero | 3 elements | 165.6 | 65.4 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 258.3 | 2.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 258.3 | 2.53× faster |
| unique: return counts | 512 elements | 7,547.9 | 2,979.2 | 2.53× faster |
| Output reuse: clip | 512 × 3, float64 | 2,243.7 | 883.3 | 2.54× faster |
| left shift | 3 elements | 257.6 | 101.3 | 2.54× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 429.1 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.9 | 575.0 | 2.56× faster |
| sin | 3 elements | 237.7 | 92.9 | 2.56× faster |
| nonzero | 3 elements | 336.0 | 131.3 | 2.56× faster |
| integer negative | 3 elements, int64 | 228.7 | 89.3 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,979.5 | 2,334.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| bitwise xor | 3 elements | 256.3 | 99.7 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,900.0 | 2,683.3 | 2.57× faster |
| bitwise or | 3 elements | 256.5 | 99.7 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| integer positive | 3 elements, int64 | 230.8 | 89.4 | 2.58× faster |
| bitwise and | 3 elements | 257.7 | 99.8 | 2.58× faster |
| right shift | 3 elements | 257.1 | 99.4 | 2.59× faster |
| integer absolute | 3 elements, int64 | 229.3 | 88.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 274.2 | 105.5 | 2.60× faster |
| isscalar | 1,024 elements | 469.8 | 180.6 | 2.60× faster |
| 3D vector component-wise division | pre-existing rows | 268.0 | 102.9 | 2.60× faster |
| result type | 1,024 elements | 134.5 | 51.5 | 2.61× faster |
| result type | 3 elements | 134.6 | 51.5 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 141.6 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 231.2 | 88.2 | 2.62× faster |
| positive | 3 elements | 235.6 | 89.8 | 2.62× faster |
| isscalar | 3 elements | 471.0 | 179.4 | 2.63× faster |
| logical and | 3 elements | 268.0 | 102.0 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 267.1 | 101.5 | 2.63× faster |
| sign | 3 elements | 238.5 | 90.6 | 2.63× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 150.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,750.0 | 2.64× faster |
| unravel index | 1,024 elements | 1,875.2 | 708.7 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| logical not | 3 elements | 234.1 | 88.4 | 2.65× faster |
| invert | 3 elements | 233.1 | 88.0 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,258.3 | 1,983.4 | 2.65× faster |
| bitwise invert | 3 elements | 234.2 | 88.1 | 2.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 366.6 | 2.66× faster |
| bitwise not | 3 elements | 235.7 | 88.6 | 2.66× faster |
| integer operator.subtract | 3 elements, int64 | 276.5 | 103.9 | 2.66× faster |
| count nonzero | 1,024 elements | 510.8 | 191.9 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,333.0 | 875.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 262.5 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,750.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 972.9 | 364.6 | 2.67× faster |
| copysign | 1,024 elements | 702.3 | 263.1 | 2.67× faster |
| searchsorted | 1,024 elements | 8,112.3 | 3,033.5 | 2.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 895.5 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 3,917.0 | 2.68× faster |
| diag | 32 elements | 882.9 | 329.8 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 268.1 | 100.0 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 334.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,812.5 | 4,375.0 | 2.70× faster |
| integer equal | 3 elements, int64 | 256.7 | 95.0 | 2.70× faster |
| integer not equal | 3 elements, int64 | 256.3 | 94.8 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.0 | 4,375.0 | 2.70× faster |
| integer less | 3 elements, int64 | 257.7 | 95.2 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,822.2 | 672.9 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer less equal | 3 elements, int64 | 257.1 | 94.8 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 258.0 | 95.1 | 2.71× faster |
| integer maximum | 3 elements, int64 | 255.3 | 94.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,833.1 | 674.6 | 2.72× faster |
| integer greater | 3 elements, int64 | 257.1 | 94.6 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,562.5 | 3,875.0 | 2.73× faster |
| integer minimum | 3 elements, int64 | 254.8 | 93.4 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 3,708.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 3,708.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,583.0 | 4,958.5 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,312.5 | 1,209.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,917.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 575.6 | 209.2 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.5 | 3,250.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,187.5 | 791.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 4,729.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,083.0 | 2.77× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 145.9 | 2.77× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 145.9 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,167.0 | 4,750.0 | 2.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,844.3 | 665.3 | 2.77× faster |
| absolute | 3 elements | 234.6 | 84.6 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,813.1 | 653.5 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,813.8 | 653.4 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 616.7 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.0 | 937.5 | 2.78× faster |
| greater equal | 3 elements | 265.6 | 95.6 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 265.7 | 95.6 | 2.78× faster |
| less | 3 elements | 266.1 | 95.7 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 959.0 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 618.7 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| equal | 3 elements | 265.4 | 95.3 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,062.0 | 3,250.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| greater | 3 elements | 265.3 | 95.1 | 2.79× faster |
| abs | 3 elements | 234.4 | 84.0 | 2.79× faster |
| not equal | 3 elements | 266.3 | 95.4 | 2.79× faster |
| less equal | 3 elements | 266.2 | 95.3 | 2.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 873.0 | 312.5 | 2.79× faster |
| sqrt | 3 elements | 228.9 | 81.7 | 2.80× faster |
| operator.floordiv | 3 elements | 273.5 | 97.5 | 2.81× faster |
| column stack | 3 elements | 1,070.2 | 381.2 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| around.decimals | 3 elements | 1,449.2 | 514.8 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 236.9 | 84.1 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.2 | 648.1 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| ix  | 1,024 elements | 1,299.3 | 461.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,584.0 | 3,041.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 238.8 | 84.6 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| vstack | 3 elements | 1,157.7 | 410.0 | 2.82× faster |
| negative | 3 elements | 236.5 | 83.7 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,106.2 | 2,866.6 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,604.5 | 3,042.0 | 2.83× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 145.8 | 2.83× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 145.8 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| operator.right shift | 3 elements | 270.7 | 95.5 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.4 | 531.3 | 2.84× faster |
| operator.left shift | 3 elements | 272.6 | 96.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 270.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 570.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 271.9 | 95.2 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| round.decimals | 3 elements | 1,453.3 | 508.3 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 271.6 | 94.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 291.0 | 2.86× faster |
| bool | scalar 3 | 162.5 | 56.7 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.3 | 95.3 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 273.3 | 95.2 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 272.8 | 94.9 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 242.0 | 84.1 | 2.88× faster |
| operator.xor | 3 elements | 274.7 | 95.4 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 273.5 | 94.9 | 2.88× faster |
| bool | scalar 1,024 | 162.3 | 56.3 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 273.6 | 94.6 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| integer operator.negative | 3 elements, int64 | 240.5 | 83.1 | 2.89× faster |
| take | 1,024 elements | 2,896.9 | 1,000.6 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,208.5 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.0 | 93.9 | 2.90× faster |
| floor divide | 1,024 elements | 5,195.7 | 1,793.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| matmul | 1,024 elements | 654.5 | 225.1 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,916.5 | 1,000.0 | 2.92× faster |
| Array method: astype | 1,024 elements | 654.2 | 224.2 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,141.7 | 733.3 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| stack | 1,024 elements | 1,576.1 | 537.6 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.5 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 246.7 | 84.1 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 247.9 | 84.4 | 2.94× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 270.9 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,291.5 | 4,520.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,500.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,175.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 833.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,047.9 | 354.2 | 2.96× faster |
| ix  | 3 elements | 1,293.1 | 437.0 | 2.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,433.3 | 483.4 | 2.97× faster |
| random.uniform | 1,024 elements | 5,117.9 | 1,724.0 | 2.97× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,485.4 | 500.0 | 2.97× faster |
| fliplr | 1,024 elements | 228.5 | 76.9 | 2.97× faster |
| dot | 1,024 elements | 503.2 | 169.2 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 244.2 | 82.1 | 2.97× faster |
| fliplr | 3 elements | 229.0 | 76.9 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,917.0 | 4,333.0 | 2.98× faster |
| Arguments: searchsorted right | 512 elements | 664.5 | 222.9 | 2.98× faster |
| ceil | 3 elements | 236.5 | 79.2 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,583.0 | 4,542.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,583.0 | 4,541.0 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 245.2 | 81.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| floor | 3 elements | 233.7 | 78.0 | 3.00× faster |
| integer operator.absolute | 3 elements, int64 | 242.1 | 80.8 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,895.5 | 4,292.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,030.4 | 6,651.5 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,166.0 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 770.5 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,722.9 | 1,558.3 | 3.03× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.4 | 316.7 | 3.03× faster |
| linalg.det | 32 × 32 | 4,847.7 | 1,598.5 | 3.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 604.5 | 3.03× faster |
| determinant | 32 × 32 | 4,849.7 | 1,598.4 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,166.5 | 4,333.0 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,291.0 | 1,083.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| diff | 1,024 elements | 1,321.0 | 434.4 | 3.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 595.9 | 3.04× faster |
| diag | 3 elements | 643.5 | 211.3 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,018.8 | 3,945.8 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 4,333.5 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.5 | 792.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 245.8 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 1,208.5 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.4 | 412.5 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| broadcast arrays | 1,024 elements | 749.4 | 244.6 | 3.06× faster |
| broadcast arrays | 3 elements | 750.6 | 244.6 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 537.5 | 3.08× faster |
| eye | 32 × 32 | 949.8 | 308.5 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 270.5 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 722.9 | 233.3 | 3.10× faster |
| array equiv | 3 elements | 933.5 | 301.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,459.0 | 792.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,667.0 | 1,500.0 | 3.11× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,209.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 959.0 | 3.13× faster |
| sort | 3 elements, non-monotonic | 519.4 | 166.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,437.5 | 459.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| Array method: max | 3 elements | 383.6 | 122.3 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,673.0 | 533.3 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.5 | 292.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,441.7 | 2,362.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| Array method: prod | 3 elements | 439.2 | 139.0 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.3 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,268.8 | 1,979.1 | 3.17× faster |
| hypot | 1,024 elements | 2,276.5 | 718.6 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| distance | 1,024 elements | 1,316.0 | 415.4 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 316.7 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,625.0 | 1,458.5 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,875.0 | 3.17× faster |
| inner | 1,024 elements | 611.7 | 192.7 | 3.17× faster |
| frombuffer.offset | 3 elements | 316.9 | 99.8 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 317.3 | 99.8 | 3.18× faster |
| random.rand | 3 elements | 350.4 | 110.2 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 679.2 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,193.7 | 687.4 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| flatnonzero | 3 elements | 583.5 | 182.3 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,254.2 | 704.2 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| positive | 1,024 elements | 634.3 | 197.8 | 3.21× faster |
| Array method: min | 3 elements | 384.8 | 119.7 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 979.2 | 304.2 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.5 | 750.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,125.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 975.0 | 302.1 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,020.5 | 625.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| not equal | 1,024 elements | 674.9 | 208.5 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 875.0 | 3.24× faster |
| less | 1,024 elements | 675.5 | 208.4 | 3.24× faster |
| greater | 1,024 elements | 676.1 | 208.3 | 3.25× faster |
| less equal | 1,024 elements | 676.1 | 208.3 | 3.25× faster |
| equal | 1,024 elements | 675.8 | 208.1 | 3.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,308.3 | 1,018.7 | 3.25× faster |
| greater equal | 1,024 elements | 676.4 | 208.2 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.9 | 375.0 | 3.26× faster |
| Output reuse: hypot | 8 × 3, float64 | 448.0 | 137.5 | 3.26× faster |
| moveaxis | 1 × 3 | 1,543.5 | 473.1 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.5 | 4,083.5 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,042.0 | 625.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| 3D vector negation | pre-existing rows | 249.8 | 76.4 | 3.27× faster |
| cumprod | 1,024 elements | 4,471.2 | 1,365.8 | 3.27× faster |
| moveaxis | 16 × 64 | 1,553.5 | 473.5 | 3.28× faster |
| squared length | 1,024 elements | 525.3 | 160.1 | 3.28× faster |
| 2D vector negation | pre-existing rows | 249.4 | 76.0 | 3.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 3,020.5 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 14,009.2 | 4,266.1 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.5 | 1,000.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,020.5 | 3.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,664.5 | 808.3 | 3.30× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 125.0 | 3.30× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 125.0 | 3.30× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,141.7 | 345.8 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,562.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 604.5 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 917.0 | 3.32× faster |
| hstack | 1,024 elements | 1,174.3 | 353.7 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 354.2 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 625.0 | 3.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.6 | 125.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,125.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 834.0 | 250.0 | 3.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.5 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,212.5 | 1,554.1 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,875.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,959.0 | 583.0 | 3.36× faster |
| array equal | 3 elements | 776.2 | 230.8 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 3,875.0 | 3.37× faster |
| array equiv | 1,024 elements | 1,390.6 | 413.1 | 3.37× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.4 | 225.0 | 3.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,062.5 | 3.37× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.7 | 375.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.8 | 1,395.8 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 208.5 | 3.40× faster |
| intp | scalar 3 | 188.3 | 55.4 | 3.40× faster |
| eye | 2 × 2 | 657.1 | 193.1 | 3.40× faster |
| rollaxis | 16 × 64 | 387.1 | 113.7 | 3.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,137.5 | 333.3 | 3.41× faster |
| int64 | scalar 3 | 188.5 | 55.2 | 3.41× faster |
| operator.matmul | 1,024 elements | 658.1 | 192.7 | 3.42× faster |
| all | 1,024 elements | 1,485.0 | 433.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,554.2 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.5 | 652.1 | 3.43× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 120.9 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,291.5 | 959.0 | 3.43× faster |
| trace | 32 × 32 | 693.1 | 201.9 | 3.43× faster |
| intp | scalar 1,024 | 189.6 | 55.2 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 958.0 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| rollaxis | 1 × 3 | 390.6 | 113.1 | 3.45× faster |
| full | 1,024 elements | 634.0 | 183.3 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| int64 | scalar 1,024 | 190.4 | 55.0 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.5 | 1,792.0 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 179.2 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,752.3 | 505.0 | 3.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 179.2 | 3.49× faster |
| Output reuse: stack | 8 × 3, float64 | 1,512.5 | 433.4 | 3.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.0 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 270.8 | 3.51× faster |
| logical or | 1,024 elements | 1,070.0 | 304.3 | 3.52× faster |
| where | 1,024 elements | 1,043.6 | 296.5 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,000.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 917.0 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 427.9 | 121.3 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| diff | 3 elements | 1,124.6 | 317.5 | 3.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 833.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,390.0 | 1,793.1 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.5 | 292.0 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,750.0 | 3.57× faster |
| Array method: any | 3 elements | 730.8 | 204.6 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,104.5 | 1,708.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 833.0 | 3.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 279.2 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 1,417.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.5 | 1,708.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 521.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,416.5 | 3.60× faster |
| divmod | 3 elements | 608.0 | 168.7 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,943.8 | 6,606.2 | 3.62× faster |
| full like | 1,024 elements | 732.1 | 201.9 | 3.63× faster |
| take | 3 elements | 591.5 | 163.1 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,733.3 | 1,304.1 | 3.63× faster |
| trace | 1 × 3 | 681.3 | 187.7 | 3.63× faster |
| array equal | 1,024 elements | 1,250.8 | 344.2 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,191.7 | 1,975.0 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 1,041.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 709.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,206.2 | 1,977.1 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,997.9 | 6,583.4 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 2,375.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.7 | 420.8 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.5 | 875.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,583.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,808.3 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,562.5 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,584.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,563.0 | 3.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,541.0 | 958.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,666.0 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.2 | 237.5 | 3.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,687.5 | 454.2 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,558.4 | 6,575.1 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,837.5 | 491.7 | 3.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 875.0 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,292.0 | 3,020.5 | 3.74× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 258.3 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,792.0 | 1,542.0 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,639.5 | 6,552.1 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 520.5 | 3.76× faster |
| identity | 32 × 32 | 1,205.2 | 320.2 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 216.7 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,813.0 | 1,541.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 916.5 | 3.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.5 | 458.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,052.1 | 1,866.6 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,459.0 | 1,708.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,542.0 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 820.9 | 216.7 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,125.0 | 6,625.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 416.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,708.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 917.0 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 916.5 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 709.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,417.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,416.5 | 1,416.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.5 | 1,687.5 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,227.0 | 6,587.5 | 3.83× faster |
| Output reuse: prod | 512 × 3, float64 | 3,829.1 | 995.9 | 3.84× faster |
| expand dims | 3 elements | 902.9 | 234.4 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,792.0 | 1,500.0 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.4 | 1,412.5 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 916.0 | 3.87× faster |
| expand dims | 1,024 elements | 905.2 | 234.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,412.5 | 6,568.8 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.8 | 1,412.5 | 3.87× faster |
| around | 1,024 elements | 779.0 | 200.4 | 3.89× faster |
| ones | 1,024 elements | 711.8 | 182.9 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,554.2 | 6,539.5 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.5 | 1,395.5 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,520.5 | 1,667.0 | 3.91× faster |
| isneginf | 1,024 elements | 1,163.3 | 296.9 | 3.92× faster |
| stack | 3 elements | 1,245.8 | 317.7 | 3.92× faster |
| ravel multi index | 3 elements | 596.9 | 151.9 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,108.3 | 281.2 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.5 | 131.7 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.5 | 132.6 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,438.0 | 1,375.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,813.0 | 458.0 | 3.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 545.8 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.1 | 120.8 | 3.97× faster |
| Output reuse: right shift | 8 × 3, int64 | 479.2 | 120.8 | 3.97× faster |
| round | 1,024 elements | 774.9 | 195.3 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.9 | 132.0 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,608.4 | 404.2 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 241.7 | 4.00× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,166.0 | 1,541.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.5 | 166.5 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.7 | 126.0 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 968.8 | 241.7 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.5 | 135.3 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.0 | 1,542.0 | 4.03× faster |
| broadcast shapes | 3 elements | 752.5 | 186.9 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.4 | 112.5 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.0 | 135.0 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.9 | 406.2 | 4.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,145.5 | 1,020.5 | 4.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| broadcast shapes | 1,024 elements | 767.3 | 187.7 | 4.09× faster |
| Arguments: searchsorted right | 8 elements | 648.0 | 158.3 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 833.5 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 408.4 | 4.10× faster |
| argmax | 1,024 elements | 1,285.2 | 312.7 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,500.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.5 | 542.0 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.2 | 132.8 | 4.13× faster |
| integer true divide | 3 elements, int64 | 535.8 | 129.2 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.0 | 127.6 | 4.15× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.7 | 126.3 | 4.15× faster |
| fromiter | 1,024 elements | 11,807.3 | 2,835.8 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 250.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| integer divide | 3 elements, int64 | 536.2 | 128.7 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 808.3 | 4.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.6 | 124.4 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 667.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.4 | 124.7 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.1 | 122.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 504.2 | 4.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,812.5 | 1,375.0 | 4.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,813.0 | 1,375.0 | 4.23× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,000.0 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 709.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,840.8 | 4,686.3 | 4.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 875.0 | 4.24× faster |
| interp.unordered | 3 elements | 499.6 | 117.7 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,450.0 | 1,047.7 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.5 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,222.9 | 758.3 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,212.5 | 754.1 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| ptp | 1,024 elements | 1,507.3 | 353.3 | 4.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.2 | 329.1 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.6 | 185.4 | 4.27× faster |
| identity | 2 × 2 | 886.9 | 207.7 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| Array method: sum | 3 elements | 379.9 | 88.6 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,382.3 | 322.1 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,164.6 | 270.8 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.4 | 126.8 | 4.30× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.1 | 127.4 | 4.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 266.7 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 2,208.0 | 4.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.0 | 875.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.5 | 1,250.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.9 | 126.3 | 4.34× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.9 | 183.4 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.6 | 123.6 | 4.35× faster |
| bincount | 1,024 elements | 1,550.2 | 356.3 | 4.35× faster |
| interp | 3 elements | 495.0 | 113.7 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,113.1 | 4,615.2 | 4.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.4 | 185.4 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.5 | 875.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,127.1 | 485.4 | 4.38× faster |
| meshgrid | two 3-element vectors | 5,823.1 | 1,324.8 | 4.40× faster |
| array split | 1,024 elements | 3,543.1 | 804.8 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 606.3 | 137.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| integer operator.true divide | 3 elements, int64 | 537.9 | 121.6 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,166.6 | 941.7 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 583.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 854.5 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 291.0 | 4.44× faster |
| split | 1,024 elements | 3,828.3 | 857.9 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 312.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,975.0 | 1,112.5 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 604.5 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 937.5 | 209.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 466.7 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 562.5 | 125.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 625.0 | 4.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,479.5 | 1,208.0 | 4.54× faster |
| where | 3 elements | 529.9 | 116.5 | 4.55× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.3 | 99.1 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| array split | 3 elements | 3,036.9 | 665.2 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.0 | 917.0 | 4.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.5 | 834.0 | 4.60× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.3 | 98.6 | 4.60× faster |
| indices | 32 × 32 | 2,038.1 | 443.1 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 334.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,122.9 | 458.3 | 4.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,895.5 | 625.0 | 4.63× faster |
| broadcast to | 3 elements | 1,396.9 | 301.5 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 454.1 | 97.7 | 4.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,292.0 | 708.0 | 4.65× faster |
| prod | 1,024 elements | 2,175.6 | 467.7 | 4.65× faster |
| broadcast to | 1,024 elements | 1,401.7 | 301.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| split | 3 elements | 3,393.1 | 726.0 | 4.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 779.2 | 166.7 | 4.67× faster |
| ones like | 1,024 elements | 856.7 | 182.7 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.5 | 542.0 | 4.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 875.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,566.7 | 545.8 | 4.70× faster |
| full | 3 elements | 471.3 | 100.2 | 4.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.5 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 475.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,852.0 | 1,447.9 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,667.0 | 562.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.6 | 92.3 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 541.5 | 4.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 916.0 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 917.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.0 | 2,167.0 | 4.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.7 | 99.0 | 4.83× faster |
| 2D vector addition | existing row, tuple as right operand | 452.6 | 93.7 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,727.1 | 6,775.0 | 4.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.0 | 917.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| matmul | 3 elements | 522.2 | 107.8 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.3 | 98.7 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,856.2 | 1,000.0 | 4.86× faster |
| full like | 3 elements | 574.6 | 118.3 | 4.86× faster |
| zeros like | 1,024 elements | 800.5 | 164.7 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.1 | 92.6 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 291.0 | 4.87× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,381.3 | 283.4 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,627.1 | 537.7 | 4.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,589.5 | 325.0 | 4.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.4 | 441.7 | 4.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,010.4 | 6,741.7 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,877.1 | 587.5 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 166.7 | 4.90× faster |
| nonzero | 1,024 elements | 2,381.7 | 485.8 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.6 | 90.1 | 4.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,887.5 | 587.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 541.5 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 541.5 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 820.8 | 166.7 | 4.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.3 | 91.6 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.8 | 94.1 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,291.5 | 667.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 478.3 | 96.3 | 4.97× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| vecdot | 3 elements | 464.2 | 92.9 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 475.7 | 95.2 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,125.0 | 625.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| mod | 1,024 elements | 5,197.3 | 1,039.4 | 5.00× faster |
| std | 1,024 elements | 5,439.2 | 1,087.7 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 541.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| repeat | 3 elements | 565.2 | 112.7 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.2 | 1,220.9 | 5.02× faster |
| remainder | 1,024 elements | 5,218.5 | 1,039.4 | 5.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,604.5 | 916.5 | 5.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 917.0 | 5.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 875.0 | 5.05× faster |
| sum | 1,024 elements | 1,062.2 | 209.9 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.0 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.5 | 91.6 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,683.3 | 5,825.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.1 | 93.1 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 187.5 | 5.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 708.0 | 5.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.5 | 625.0 | 5.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.0 | 917.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,858.4 | 554.2 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.8 | 92.1 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.8 | 864.6 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.8 | 437.5 | 5.19× faster |
| degrees | 1,024 elements | 1,273.4 | 245.1 | 5.20× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,958.0 | 1,916.5 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 625.0 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 494.9 | 95.1 | 5.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 584.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,287.5 | 5,785.4 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,583.0 | 875.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.0 | 1,916.0 | 5.25× faster |
| rad2deg | 1,024 elements | 1,273.5 | 242.3 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.0 | 875.0 | 5.26× faster |
| clip | 1,024 elements | 1,877.9 | 356.7 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| amax | 1,024 elements | 924.2 | 175.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 542.0 | 5.30× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,835.4 | 345.9 | 5.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,683.3 | 316.7 | 5.32× faster |
| amin | 1,024 elements | 929.4 | 174.7 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.0 | 458.0 | 5.32× faster |
| 2D vector cross product | pre-existing rows | 304.9 | 57.2 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 458.5 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 541.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 270.5 | 5.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,814.6 | 520.9 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,354.5 | 250.0 | 5.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 325.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,583.5 | 291.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,000.0 | 5.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.5 | 542.0 | 5.46× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 131.3 | 5.46× faster |
| interp.unordered | 1,024 elements | 51,837.3 | 9,488.5 | 5.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,792.0 | 875.0 | 5.48× faster |
| Array method: any | 1,024 elements | 1,116.2 | 203.3 | 5.49× faster |
| Array method: all | 3 elements | 650.3 | 118.4 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,854.5 | 1,791.5 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| random.randint | 1,024 elements | 8,463.3 | 1,531.7 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 791.5 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,510.4 | 272.9 | 5.53× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 129.1 | 5.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 584.0 | 5.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,531.2 | 275.0 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 137.5 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,396.0 | 250.0 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 417.0 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.4 | 429.2 | 5.62× faster |
| linspace: dtype=float64 | 512 samples | 3,020.8 | 537.5 | 5.62× faster |
| ravel multi index | 1,024 elements | 3,648.3 | 649.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 458.0 | 5.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,395.9 | 779.1 | 5.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.2 | 212.5 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 542.0 | 5.69× faster |
| argmax | 3 elements | 608.5 | 106.9 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 562.5 | 5.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 708.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,583.0 | 625.0 | 5.73× faster |
| tile | 1,024 elements | 1,862.9 | 324.2 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,273.9 | 221.0 | 5.76× faster |
| argmin | 3 elements | 602.3 | 104.4 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,672.9 | 1,154.2 | 5.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 604.5 | 5.79× faster |
| radians | 1,024 elements | 1,272.7 | 219.7 | 5.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,834.0 | 5.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,183.3 | 204.2 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 437.5 | 5.81× faster |
| fabs | 1,024 elements | 1,286.2 | 221.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 250.0 | 5.83× faster |
| argwhere | 1,024 elements | 3,767.1 | 638.5 | 5.90× faster |
| Array method: mean | 3 elements | 1,185.2 | 200.2 | 5.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,479.5 | 417.0 | 5.95× faster |
| searchsorted | 3 elements | 568.8 | 95.6 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 295.9 | 5.96× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,143.8 | 525.0 | 5.99× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,847.9 | 1,308.4 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 666.0 | 6.01× faster |
| operator.matmul | 3 elements | 510.4 | 84.6 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.9 | 395.8 | 6.05× faster |
| unique: return index | 512 elements | 13,695.9 | 2,262.5 | 6.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,225.0 | 366.7 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,292.0 | 541.0 | 6.09× faster |
| inner | 3 elements | 469.8 | 77.1 | 6.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 417.0 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 154.2 | 6.13× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 229.5 | 6.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,216.7 | 358.3 | 6.19× faster |
| Output reuse: prod | 8 × 3, float64 | 1,162.5 | 187.5 | 6.20× faster |
| argsort | 3 elements, non-monotonic | 717.9 | 115.4 | 6.22× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,566.7 | 412.5 | 6.22× faster |
| around | 3 elements | 612.3 | 98.3 | 6.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.8 | 175.0 | 6.26× faster |
| hstack | 3 elements | 839.7 | 134.1 | 6.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 939.6 | 150.0 | 6.26× faster |
| Output reuse: amax | 8 × 3, float64 | 1,256.2 | 200.0 | 6.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 437.5 | 6.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.9 | 150.0 | 6.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 792.0 | 6.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 458.0 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,635.4 | 258.3 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 250.0 | 6.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 183.4 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.5 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 417.0 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 208.0 | 6.41× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,354.1 | 6.41× faster |
| mean | 1,024 elements | 1,574.6 | 243.3 | 6.47× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.8 | 145.9 | 6.48× faster |
| Output reuse: any | 8 × 3, float64 | 1,191.7 | 183.3 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 458.0 | 6.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 416.0 | 6.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| diagflat | 32 elements | 2,485.0 | 379.8 | 6.54× faster |
| linspace: dtype=int64 | 512 samples | 3,787.5 | 577.1 | 6.56× faster |
| unique: return index | 8 elements | 2,627.0 | 400.0 | 6.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.5 | 792.0 | 6.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 850.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.2 | 54.9 | 6.62× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.9 | 154.1 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 364.3 | 54.9 | 6.64× faster |
| Output reuse: amin | 8 × 3, float64 | 1,254.2 | 187.5 | 6.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,291.5 | 791.0 | 6.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.5 | 625.0 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 364.0 | 54.2 | 6.72× faster |
| ones | 3 elements | 540.9 | 80.5 | 6.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 262.5 | 6.73× faster |
| Output reuse: all | 512 × 3, float64 | 4,497.9 | 666.6 | 6.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.0 | 458.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 458.0 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 416.5 | 6.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.5 | 500.0 | 6.92× faster |
| Arguments: unique options | 512 elements | 20,289.6 | 2,931.3 | 6.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| ones like | 3 elements | 690.0 | 98.5 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 291.0 | 7.01× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.3 | 114.6 | 7.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 667.0 | 7.06× faster |
| isclose | 1,024 elements | 9,672.5 | 1,364.0 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 3D vector squared length | pre-existing rows | 383.2 | 53.9 | 7.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,545.8 | 1,762.5 | 7.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,271.0 | 458.0 | 7.14× faster |
| squared length | 3 elements | 385.1 | 53.8 | 7.16× faster |
| round | 3 elements | 607.2 | 84.7 | 7.17× faster |
| 2D vector squared length | pre-existing rows | 381.4 | 53.2 | 7.17× faster |
| argmin | 1,024 elements | 1,292.7 | 180.2 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.5 | 7.19× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,506.3 | 208.4 | 7.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,508.4 | 345.8 | 7.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,350.0 | 1,702.0 | 7.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 333.0 | 7.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,318.8 | 1,693.8 | 7.27× faster |
| linspace: dtype=bool | 512 samples | 3,429.1 | 470.8 | 7.28× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,854.0 | 1,625.0 | 7.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 208.0 | 7.41× faster |
| cumsum | 3 elements | 842.9 | 113.5 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,489.6 | 333.3 | 7.47× faster |
| allclose | 1,024 elements | 10,659.4 | 1,424.6 | 7.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,841.6 | 379.1 | 7.50× faster |
| ptp | 3 elements | 1,295.4 | 172.7 | 7.50× faster |
| outer | 3 elements | 1,088.1 | 144.6 | 7.52× faster |
| linspace: dtype=float64 | 8 samples | 2,593.7 | 341.6 | 7.59× faster |
| isposinf | 1,024 elements | 1,477.5 | 194.4 | 7.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 229.5 | 7.63× faster |
| linspace: dtype=int64 | 8 samples | 3,012.5 | 393.8 | 7.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,502.1 | 195.8 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 122.9 | 7.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 459.0 | 7.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,163.3 | 149.3 | 7.79× faster |
| Arguments: interp period | 8 elements | 5,487.5 | 695.9 | 7.89× faster |
| nansum | 1,024 elements, finite/NaN | 4,184.2 | 530.4 | 7.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,275.0 | 2,693.7 | 7.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.9 | 141.7 | 7.91× faster |
| isneginf | 3 elements | 791.9 | 99.4 | 7.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| zeros like | 3 elements | 634.2 | 78.9 | 8.04× faster |
| 3D vector squared distance | pre-existing rows | 628.4 | 78.1 | 8.05× faster |
| squared distance | 3 elements | 627.9 | 77.7 | 8.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 204.1 | 8.08× faster |
| random.uniform | 3 elements | 1,071.3 | 132.3 | 8.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,041.0 | 375.0 | 8.11× faster |
| outer | 1,024 elements | 8,708.7 | 1,071.7 | 8.13× faster |
| diagflat | 3 elements | 2,184.0 | 265.4 | 8.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,685.4 | 204.1 | 8.26× faster |
| linspace: endpoint=False | 512 samples | 2,656.2 | 320.8 | 8.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 504.2 | 8.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 116.7 | 8.32× faster |
| cross | 1,024 × 3 | 14,910.2 | 1,789.7 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 629.7 | 75.4 | 8.35× faster |
| linspace: retstep=True | 512 samples | 2,870.8 | 341.6 | 8.40× faster |
| prod | 3 elements | 854.8 | 101.7 | 8.41× faster |
| indices | 2 × 2 | 1,487.1 | 176.7 | 8.42× faster |
| linspace: dtype=bool | 8 samples | 2,770.9 | 329.2 | 8.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,464.6 | 645.8 | 8.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.2 | 8.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.0 | 1,375.0 | 8.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 375.0 | 8.55× faster |
| cumprod | 3 elements | 811.9 | 94.8 | 8.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,254.2 | 145.9 | 8.60× faster |
| any | 3 elements | 1,087.9 | 125.2 | 8.69× faster |
| linspace: retstep=True | 8 samples | 2,431.2 | 275.0 | 8.84× faster |
| Output reuse: take | 512 × 3, float64 | 3,906.2 | 441.7 | 8.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,033.3 | 116.6 | 8.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 333.0 | 8.89× faster |
| linspace: endpoint=False | 8 samples | 2,225.0 | 250.0 | 8.90× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,127.1 | 350.0 | 8.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,021.0 | 667.0 | 9.03× faster |
| interp.periodic | 3 elements | 5,201.9 | 571.0 | 9.11× faster |
| distance | 3 elements | 954.4 | 104.6 | 9.12× faster |
| 3D vector distance | pre-existing rows | 956.0 | 104.7 | 9.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D vector distance | pre-existing rows | 952.2 | 101.5 | 9.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,181.2 | 125.0 | 9.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,152.1 | 225.0 | 9.56× faster |
| sum | 3 elements | 854.8 | 89.3 | 9.57× faster |
| linspace | 1,024 elements | 2,994.5 | 312.6 | 9.58× faster |
| amax | 3 elements | 843.1 | 87.8 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,164.5 | 225.0 | 9.62× faster |
| amin | 3 elements | 827.9 | 85.5 | 9.68× faster |
| clip | 3 elements | 1,157.3 | 117.4 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,187.5 | 625.0 | 9.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,085.4 | 208.3 | 10.01× faster |
| roll | 1,024 elements | 3,493.5 | 347.7 | 10.05× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,822.9 | 179.2 | 10.17× faster |
| isposinf | 3 elements | 1,014.4 | 98.7 | 10.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.0 | 167.0 | 10.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,084.0 | 583.5 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 584.0 | 10.49× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,662.5 | 158.3 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 584.0 | 10.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 292.0 | 10.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,541.5 | 604.5 | 10.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,354.2 | 670.8 | 10.96× faster |
| linalg.norm | 3 elements | 677.8 | 61.7 | 10.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,437.5 | 583.0 | 11.04× faster |
| mean | 3 elements | 1,356.9 | 122.7 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 584.0 | 11.13× faster |
| 3D vector length (norm) | pre-existing rows | 687.8 | 61.7 | 11.15× faster |
| 2D vector length (norm) | pre-existing rows | 685.0 | 60.7 | 11.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 209.0 | 11.56× faster |
| nansum | 3 elements, finite/NaN | 2,131.5 | 181.9 | 11.72× faster |
| any | 1,024 elements | 1,473.8 | 125.2 | 11.77× faster |
| random.randint | 3 elements | 2,176.5 | 184.8 | 11.78× faster |
| interp | 1,024 elements | 4,846.0 | 406.3 | 11.93× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,835.4 | 1,220.8 | 12.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,512.5 | 120.8 | 12.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 459.0 | 12.62× faster |
| all | 3 elements | 1,074.8 | 84.6 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 459.0 | 12.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,600.0 | 204.2 | 12.73× faster |
| Output reuse: var | 8 × 3, float64 | 5,079.1 | 398.0 | 12.76× faster |
| unique: return counts | 8 elements | 4,464.6 | 345.9 | 12.91× faster |
| roll | 3 elements | 3,256.5 | 250.8 | 12.98× faster |
| determinant | 3 × 3 | 1,459.0 | 111.3 | 13.11× faster |
| linalg.det | 3 × 3 | 1,465.5 | 111.3 | 13.17× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,695.9 | 2,320.9 | 13.23× faster |
| Output reuse: std | 8 × 3, float64 | 5,383.3 | 406.3 | 13.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 437.5 | 13.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.0 | 437.5 | 13.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,654.2 | 566.7 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.0 | 458.0 | 13.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,289.6 | 2,300.0 | 13.60× faster |
| argwhere | 3 elements | 1,270.1 | 91.9 | 13.82× faster |
| tile | 3 elements | 1,610.2 | 116.5 | 13.82× faster |
| normalize | 3 elements | 1,075.5 | 77.5 | 13.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,854.1 | 133.3 | 13.91× faster |
| Arguments: unique equal nan | 8 elements | 4,368.7 | 312.5 | 13.98× faster |
| linspace | 3 elements | 2,272.2 | 161.7 | 14.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,677.1 | 2,320.9 | 14.51× faster |
| 3D vector normalization | pre-existing rows | 1,114.9 | 76.8 | 14.52× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.4 | 158.3 | 14.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 417.0 | 14.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,991.7 | 2,298.0 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,120.3 | 75.7 | 14.80× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,959.0 | 333.0 | 14.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,810.4 | 445.8 | 15.28× faster |
| Arguments: unique options | 8 elements | 7,639.6 | 500.0 | 15.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,779.2 | 820.8 | 15.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,233.3 | 333.4 | 15.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,141.6 | 320.8 | 16.03× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,541.6 | 1,708.3 | 16.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.0 | 312.5 | 16.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 354.5 | 16.22× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,875.0 | 1,710.4 | 16.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,437.5 | 333.5 | 16.30× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,533.4 | 1,685.4 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,323.3 | 1,660.8 | 16.45× faster |
| nanmax | 3 elements, finite/NaN | 1,518.7 | 92.1 | 16.49× faster |
| nanmin | 3 elements, finite/NaN | 1,521.0 | 92.1 | 16.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,893.7 | 1,685.4 | 16.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,520.5 | 333.0 | 16.58× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,583.5 | 333.0 | 16.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,112.5 | 304.1 | 16.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,562.5 | 329.1 | 16.90× faster |
| random.seed | seed value | 1,511.9 | 88.3 | 17.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,771.0 | 333.0 | 17.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,506.3 | 1,450.0 | 17.59× faster |
| Arguments: std correction | 8 × 3, float64 | 5,445.8 | 304.2 | 17.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,395.9 | 300.0 | 17.99× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,939.6 | 1,437.5 | 18.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,241.7 | 1,416.6 | 18.52× faster |
| Array protocol: contains | 3 int64 elements | 961.2 | 51.7 | 18.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,608.4 | 1,412.5 | 18.84× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,422.9 | 708.3 | 18.95× faster |
| unique | 3 elements | 3,708.0 | 183.1 | 20.25× faster |
| std | 3 elements | 4,718.1 | 175.8 | 26.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,927.1 | 570.8 | 27.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,134.6 | 1,295.2 | 28.67× faster |
| unique: axis=0, return index | 8 × 2 | 13,006.2 | 433.4 | 30.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,970.8 | 595.9 | 30.16× faster |
| unique: axis=0, return counts | 512 × 2 | 127,179.2 | 3,920.8 | 32.44× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,777.1 | 5,400.0 | 32.92× faster |
| unique: axis=0, return counts | 8 × 2 | 14,683.3 | 441.7 | 33.24× faster |
| isclose | 3 elements | 7,349.8 | 217.9 | 33.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,852.0 | 4,000.0 | 35.71× faster |
| unique: axis=0, return index | 512 × 2 | 135,393.8 | 3,377.0 | 40.09× faster |
| allclose | 3 elements | 8,293.5 | 122.9 | 67.48× faster |
| 3D vector cross product | pre-existing rows | 9,536.5 | 81.3 | 117.30× faster |
| cross | 3 elements | 9,540.3 | 81.3 | 117.35× faster |
| Array protocol: repr | 3 int64 elements | 9,958.8 | 81.8 | 121.75× faster |
| coplanar | 4 points | 11,737.9 | 49.4 | 237.61× faster |
| coplanar | 1,024 points | 691,719.0 | 1,082.3 | 639.12× faster |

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

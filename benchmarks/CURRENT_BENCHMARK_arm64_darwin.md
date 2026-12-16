# nvarray full benchmark (arm64, darwin)

**2026-12-16 01:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.87× faster** · Average nvarray vs NumPy: **4.53× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 308.3 | 333.3 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,012.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.4 | 1.01× slower |
| exp **NumPy wins** | 1,024 elements | 2,779.8 | 2,791.3 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,958.4 | 1.01× faster |
| asarray | 1,024 elements | 59.0 | 58.5 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 8,333.5 | 1.01× faster |
| asarray | 3 elements | 59.6 | 59.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 8,125.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,097.9 | 11,870.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 216.1 | 209.9 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 205.1 | 191.1 | 1.07× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 383.4 | 1.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,583.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,895.5 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,687.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,846.3 | 10,676.3 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,296.7 | 46,459.2 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,542.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,877.7 | 57,984.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,372.5 | 51,056.3 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 792.0 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 1,295.8 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,666.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,719.0 | 38,313.3 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,437.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,255.4 | 1,070.5 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,285.4 | 5,316.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,042.0 | 18,625.0 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 18,834.0 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.1 | 2,850.0 | 1.19× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 266.7 | 1.19× faster |
| Array method: transpose | 3 elements | 149.2 | 125.4 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| floor divide | 1,024 elements | 5,159.0 | 4,311.0 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 262.5 | 1.21× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.7 | 8,779.1 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.4 | 5,037.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,758.3 | 5,545.9 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 262.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,728.7 | 1,395.2 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.2 | 78.4 | 1.24× faster |
| arcsinh | 1,024 elements | 7,287.7 | 5,869.4 | 1.24× faster |
| Array method: ravel | 3 elements | 97.5 | 78.4 | 1.24× faster |
| Array method: transpose | 1,024 elements | 148.3 | 119.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| vecdot | 1,024 elements | 626.5 | 500.4 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 606.3 | 1.26× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 275.0 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 258.3 | 1.26× faster |
| fromiter | 1,024 elements | 11,783.8 | 9,312.7 | 1.27× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.6 | 250.0 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.2 | 1,066.7 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,097.9 | 4,779.2 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 345.8 | 1.28× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.7 | 266.7 | 1.28× faster |
| arctan2 | 1,024 elements | 6,871.0 | 5,321.6 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.4 | 131.9 | 1.29× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 241.7 | 1.29× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 241.7 | 1.29× faster |
| mod | 1,024 elements | 5,233.0 | 4,035.0 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 7,375.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| remainder | 1,024 elements | 5,255.3 | 4,036.5 | 1.30× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 258.4 | 1.31× faster |
| concatenate | 3 elements | 386.5 | 295.2 | 1.31× faster |
| Array method: reshape | 1,024 elements | 143.9 | 109.7 | 1.31× faster |
| squeeze | 1 × 3 | 193.5 | 145.6 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 4,167.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,381.3 | 11,543.8 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| zeros | 1,024 elements | 236.9 | 177.5 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,477.1 | 11,583.3 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 272.9 | 204.2 | 1.34× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 2,816.7 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,610.4 | 11,614.6 | 1.34× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 241.7 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.7 | 101.3 | 1.35× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.9 | 254.2 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 458.0 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,854.5 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 7,041.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 6,687.5 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 185.4 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.6 | 1,073.8 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,187.5 | 862.5 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,750.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 7,459.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,791.5 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.5 | 1.39× faster |
| Output reuse: sin | 512 × 3, float64 | 3,772.9 | 2,708.4 | 1.39× faster |
| float64 | scalar 1,024 | 84.6 | 60.6 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,250.0 | 1.40× faster |
| concatenate | 1,024 elements | 684.2 | 489.6 | 1.40× faster |
| float64 | scalar 3 | 85.0 | 60.8 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 833.0 | 1.40× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,083.0 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 439.6 | 312.5 | 1.41× faster |
| left shift | 1,024 elements | 464.9 | 330.0 | 1.41× faster |
| right shift | 1,024 elements | 492.7 | 349.6 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,709.0 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,979.5 | 6,333.0 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 562.5 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 6,333.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,291.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 509.8 | 355.4 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 509.9 | 355.1 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,036.4 | 1,414.7 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,250.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Output reuse: log | 512 × 3, float64 | 4,710.4 | 3,262.5 | 1.44× faster |
| Output reuse: floor | 512 × 3, float64 | 439.6 | 304.2 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,042.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 181.2 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 2,042.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 304.2 | 1.45× faster |
| operator.right shift | 1,024 elements | 504.7 | 345.7 | 1.46× faster |
| divide | 1,024 elements | 485.7 | 332.5 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 816.7 | 558.3 | 1.46× faster |
| true divide | 1,024 elements | 486.1 | 332.3 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 541.0 | 1.46× faster |
| operator.left shift | 1,024 elements | 477.0 | 325.8 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 139.6 | 94.6 | 1.48× faster |
| frombuffer.writable | 3 elements | 139.8 | 94.6 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,333.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,598.8 | 1,079.9 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 827.1 | 558.3 | 1.48× faster |
| nvarray | 1,024 elements | 239.0 | 161.2 | 1.48× faster |
| log | 1,024 elements | 3,197.3 | 2,153.7 | 1.48× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 167.0 | 1.50× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,333.0 | 1.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 3,162.5 | 1.50× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 285.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| Array method: reshape | 3 elements | 143.9 | 95.5 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 295.8 | 1.51× faster |
| sqrt out | 512 elements | 420.8 | 279.1 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.1 | 2,470.8 | 1.51× faster |
| sqrt | 1,024 elements | 595.6 | 394.4 | 1.51× faster |
| logical xor | 1,024 elements | 969.9 | 641.6 | 1.51× faster |
| cos | 1,024 elements | 2,851.1 | 1,884.1 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,630.5 | 1,075.4 | 1.52× faster |
| flip | 3 elements | 269.8 | 177.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,417.0 | 2,250.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,437.5 | 8,187.5 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.6 | 1.52× faster |
| atleast 1d | 3 elements | 160.2 | 105.4 | 1.52× faster |
| atleast 1d | 1,024 elements | 160.2 | 105.4 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 520.5 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 8,375.0 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 679.1 | 1.53× faster |
| flip | 1,024 elements | 271.3 | 177.5 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 177.0 | 1.53× faster |
| sin | 1,024 elements | 2,772.4 | 1,810.7 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,520.5 | 2,291.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.0 | 2,250.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 541.0 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,834.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 2,250.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 212.5 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,312.5 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 7,625.0 | 1.55× faster |
| repeat | 1,024 elements | 1,277.9 | 821.9 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.0 | 6,312.5 | 1.56× faster |
| maximum | 1,024 elements | 498.1 | 319.6 | 1.56× faster |
| log2 | 1,024 elements | 3,316.9 | 2,127.9 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,333.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 162.5 | 1.56× faster |
| empty | 1,024 elements | 141.9 | 90.7 | 1.56× faster |
| prod | 1,024 elements | 2,124.6 | 1,357.5 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 287.5 | 1.57× faster |
| iterable | 1,024 elements | 93.1 | 59.4 | 1.57× faster |
| iterable | 3 elements | 93.1 | 59.0 | 1.58× faster |
| minimum | 1,024 elements | 498.6 | 314.8 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 275.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,937.5 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 235.4 | 1.59× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,262.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,750.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,750.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 1,845.4 | 1,151.3 | 1.60× faster |
| Output reuse: rint | 512 × 3, float64 | 454.1 | 283.3 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 897.9 | 558.4 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,709.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,833.0 | 1.61× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 2,804.2 | 1.61× faster |
| empty | 3 elements | 117.5 | 72.7 | 1.62× faster |
| isinf | 1,024 elements | 378.8 | 234.2 | 1.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,416.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,770.5 | 1,708.0 | 1.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,396.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 8,333.5 | 1.63× faster |
| isnan | 1,024 elements | 378.8 | 232.9 | 1.63× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,887.5 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,375.0 | 1.63× faster |
| zeros | 3 elements | 123.7 | 75.9 | 1.63× faster |
| log10 | 1,024 elements | 3,588.3 | 2,194.6 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| nvarray | 3 elements | 123.0 | 75.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,125.0 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 354.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,833.0 | 1.65× faster |
| add | 1,024 elements | 456.6 | 276.6 | 1.65× faster |
| array | 3 elements | 222.9 | 134.7 | 1.65× faster |
| multiply | 1,024 elements | 456.7 | 275.6 | 1.66× faster |
| pow | 3 elements | 273.2 | 164.8 | 1.66× faster |
| subtract | 1,024 elements | 456.0 | 275.0 | 1.66× faster |
| power | 3 elements | 273.3 | 164.8 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,833.0 | 1.66× faster |
| expm1 | 1,024 elements | 3,245.0 | 1,949.8 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.3 | 1,266.7 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 387.5 | 1.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,375.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| var | 1,024 elements | 5,186.7 | 3,106.3 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,770.5 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.5 | 202.3 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 387.5 | 1.68× faster |
| sinh | 1,024 elements | 3,512.7 | 2,092.7 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 679.1 | 404.2 | 1.68× faster |
| square | 3 elements | 232.1 | 138.1 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 520.5 | 1.68× faster |
| frombuffer | 1,024 elements | 156.9 | 93.3 | 1.68× faster |
| integer mod | 1,024 elements, int64 | 1,826.5 | 1,084.9 | 1.68× faster |
| Array method: copy | 1,024 elements | 336.5 | 199.5 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 1,281.2 | 1.69× faster |
| frombuffer | 3 elements | 157.3 | 93.1 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,750.0 | 1.69× faster |
| var | 3 elements | 4,443.1 | 2,622.1 | 1.69× faster |
| integer remainder | 1,024 elements, int64 | 1,827.7 | 1,078.2 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,791.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| square | 1,024 elements | 399.2 | 234.2 | 1.70× faster |
| ndim | 1,024 elements | 120.0 | 70.2 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.2 | 1.72× faster |
| sin out | 8 elements | 264.6 | 154.2 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,875.0 | 6,333.0 | 1.72× faster |
| sin out | 512 elements | 1,773.0 | 1,025.0 | 1.73× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,227.1 | 3,593.8 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 479.5 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 479.5 | 1.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,809.3 | 1,040.1 | 1.74× faster |
| arccos | 1,024 elements | 4,176.2 | 2,395.5 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,021.0 | 6,291.0 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 722.9 | 412.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 166.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.9 | 154.1 | 1.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.2 | 3,114.6 | 1.76× faster |
| trunc | 1,024 elements | 408.7 | 231.7 | 1.76× faster |
| trunc | 3 elements | 237.3 | 134.2 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,987.5 | 5,643.8 | 1.77× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 225.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,625.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,852.1 | 3,287.5 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 479.5 | 1.78× faster |
| around.decimals | 1,024 elements | 1,941.9 | 1,087.5 | 1.79× faster |
| fromiter | 3 elements | 352.5 | 197.3 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,583.5 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 241.7 | 1.79× faster |
| round.decimals | 1,024 elements | 1,946.9 | 1,085.6 | 1.79× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 300.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,029.3 | 1,682.4 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| logical not | 1,024 elements | 634.3 | 351.5 | 1.80× faster |
| isfinite | 1,024 elements | 366.3 | 202.9 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 527.0 | 291.6 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 656.3 | 362.5 | 1.81× faster |
| arctan | 1,024 elements | 3,996.9 | 2,207.5 | 1.81× faster |
| Array method: flatten | 3 elements | 174.0 | 96.1 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 398.0 | 1.81× faster |
| linalg.norm | 1,024 elements | 818.8 | 451.8 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 183.4 | 1.82× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 229.2 | 1.82× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 229.2 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| Array method: copy | 3 elements | 169.1 | 92.9 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.1 | 358.4 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 375.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 416.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| fmax | 1,024 elements | 497.3 | 267.7 | 1.86× faster |
| fmin | 1,024 elements | 497.1 | 267.1 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 818.7 | 439.6 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,875.0 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.7 | 250.0 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,533.3 | 820.9 | 1.87× faster |
| arange | 1,024 elements | 425.6 | 227.8 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 5,375.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 141.7 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 250.0 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 7,145.5 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,437.5 | 5,541.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 183.4 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,533.3 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,833.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 5,562.5 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| floor | 1,024 elements | 400.8 | 212.2 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| diagonal | 32 × 32 | 396.9 | 210.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Output reuse: signbit | 8 × 3, float64 | 252.1 | 133.3 | 1.89× faster |
| diagonal | 1 × 3 | 397.5 | 210.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,167.0 | 1.89× faster |
| hypot | 1,024 elements | 2,278.4 | 1,203.3 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,166.0 | 1.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.9 | 275.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,416.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.5 | 1.90× faster |
| mod | 3 elements | 270.7 | 142.4 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 208.0 | 1.90× faster |
| tan | 1,024 elements | 3,564.4 | 1,873.7 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| ceil | 1,024 elements | 404.1 | 212.2 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 459.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,166.5 | 5,333.0 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,395.5 | 1.91× faster |
| remainder | 3 elements | 272.3 | 142.2 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 6,895.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,562.5 | 2,375.0 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| fmin.different | 1,024 elements | 471.2 | 245.2 | 1.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 383.4 | 1.92× faster |
| rint | 1,024 elements | 391.9 | 203.7 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,125.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.0 | 1,708.0 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.3 | 158.3 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 133.3 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 133.3 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,375.0 | 1.94× faster |
| log1p | 1,024 elements | 4,597.9 | 2,370.4 | 1.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.4 | 520.8 | 1.94× faster |
| integer add | 1,024 elements, int64 | 452.1 | 233.0 | 1.94× faster |
| atleast 2d | 3 elements | 301.0 | 155.0 | 1.94× faster |
| add | 3 elements | 259.1 | 133.4 | 1.94× faster |
| size | 3 elements | 144.2 | 74.2 | 1.94× faster |
| subtract | 3 elements | 258.5 | 133.0 | 1.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| multiply | 3 elements | 258.6 | 132.8 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 448.9 | 230.5 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.4 | 158.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.3 | 433.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 1,708.0 | 1.95× faster |
| size | 1,024 elements | 144.6 | 74.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 302.5 | 154.8 | 1.95× faster |
| bincount | 3 elements | 233.1 | 118.5 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 129.2 | 1.97× faster |
| bitwise xor | 1,024 elements | 452.5 | 229.4 | 1.97× faster |
| bitwise or | 1,024 elements | 453.1 | 229.4 | 1.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,902.1 | 17,160.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,792.0 | 1.98× faster |
| empty like | 3 elements | 177.1 | 89.6 | 1.98× faster |
| normalize | 1,024 elements | 1,467.7 | 742.3 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,958.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.0 | 2,292.0 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,216.6 | 17,129.2 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 1,042.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.5 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 287.5 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| fmax | 3 elements | 261.9 | 130.6 | 2.01× faster |
| copysign | 3 elements | 254.0 | 126.0 | 2.02× faster |
| fabs | 3 elements | 230.8 | 114.2 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 1,020.5 | 2.02× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 564.5 | 279.2 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,242.0 | 1,108.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,750.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,625.0 | 1,791.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,187.5 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,223.2 | 1,094.9 | 2.03× faster |
| arcsinh | 3 elements | 251.3 | 123.7 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 1,958.0 | 2.03× faster |
| fmin | 3 elements | 261.9 | 128.8 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 2,291.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,104.5 | 2.04× faster |
| bitwise and | 1,024 elements | 468.1 | 229.3 | 2.04× faster |
| degrees | 3 elements | 229.1 | 112.2 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 466.2 | 228.3 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,220.9 | 1,087.5 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 937.5 | 459.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,834.0 | 5,792.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,458.0 | 2.04× faster |
| divmod | 1,024 elements | 5,209.2 | 2,548.1 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 1,750.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,750.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 726.5 | 354.8 | 2.05× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 854.5 | 417.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 834.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 834.0 | 2.05× faster |
| copy | 1,024 elements | 445.0 | 217.1 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.4 | 226.5 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 5,750.0 | 2.05× faster |
| signbit | 1,024 elements | 351.2 | 171.2 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,416.5 | 5,562.0 | 2.05× faster |
| abs | 1,024 elements | 411.2 | 200.3 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.5 | 2,292.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,479.5 | 5,584.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,625.6 | 789.0 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 430.7 | 208.9 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.3 | 2.06× faster |
| integer less | 1,024 elements, int64 | 431.4 | 209.1 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.1 | 226.1 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| operator.xor | 1,024 elements | 468.3 | 226.4 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,167.0 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 432.3 | 208.8 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,667.0 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,636.9 | 788.8 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| absolute | 1,024 elements | 410.1 | 197.5 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 409.5 | 197.2 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,083.5 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,804.9 | 1,349.8 | 2.08× faster |
| power | 1,024 elements | 7,678.4 | 3,693.2 | 2.08× faster |
| arange | 3 elements | 257.2 | 123.7 | 2.08× faster |
| pow | 1,024 elements | 7,676.4 | 3,689.4 | 2.08× faster |
| 3D vector subtraction | pre-existing rows | 271.8 | 130.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 500.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 1,459.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,459.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 436.1 | 208.8 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 459.0 | 2.09× faster |
| rad2deg | 3 elements | 230.0 | 109.9 | 2.09× faster |
| arcsin | 3 elements | 240.6 | 114.8 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 437.8 | 208.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,020.5 | 1,917.0 | 2.10× faster |
| negative | 1,024 elements | 411.1 | 196.0 | 2.10× faster |
| integer positive | 1,024 elements, int64 | 405.3 | 193.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,645.5 | 2.10× faster |
| radians | 3 elements | 230.3 | 109.2 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| Array method: astype | 3 elements | 212.4 | 100.6 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 443.2 | 209.6 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,062.5 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,845.8 | 7,947.9 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 334.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.7 | 350.8 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,770.5 | 2,250.0 | 2.12× faster |
| expm1 | 3 elements | 239.0 | 112.7 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.5 | 2.12× faster |
| deg2rad | 3 elements | 229.4 | 108.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 333.5 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 850.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,396.0 | 5,333.0 | 2.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.5 | 129.8 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.4 | 209.7 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 272.9 | 127.6 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,233.3 | 1,979.1 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 448.4 | 209.5 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 5,312.5 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 598.0 | 279.2 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.0 | 108.3 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 448.8 | 209.5 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,541.0 | 2.14× faster |
| 3D vector addition | pre-existing rows | 278.2 | 129.7 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 411.0 | 191.2 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,208.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,375.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,834.0 | 5,500.0 | 2.15× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 486.1 | 225.9 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 164.6 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 958.0 | 2.15× faster |
| bitwise not | 1,024 elements | 403.4 | 187.2 | 2.15× faster |
| floor divide | 3 elements | 272.4 | 126.3 | 2.16× faster |
| 2D vector addition | pre-existing rows | 276.3 | 128.1 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,437.5 | 5,291.5 | 2.16× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.5 | 127.9 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,459.0 | 5,291.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 1,000.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 345.9 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,125.0 | 979.5 | 2.17× faster |
| integer absolute | 1,024 elements, int64 | 411.0 | 189.4 | 2.17× faster |
| log1p | 3 elements | 241.0 | 111.0 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 216.7 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 959.0 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 455.7 | 209.7 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.3 | 209.5 | 2.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.9 | 190.8 | 2.17× faster |
| rint | 3 elements | 226.7 | 104.2 | 2.18× faster |
| invert | 1,024 elements | 410.2 | 188.0 | 2.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 472.9 | 216.7 | 2.18× faster |
| bitwise invert | 1,024 elements | 409.7 | 187.3 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.6 | 210.1 | 2.19× faster |
| sign | 1,024 elements | 979.3 | 447.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,770.5 | 4,458.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,771.0 | 4,458.0 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 417.5 | 190.3 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 415.2 | 189.2 | 2.19× faster |
| logical xor | 3 elements | 259.9 | 118.4 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 209.0 | 2.20× faster |
| log2 | 3 elements | 238.1 | 108.3 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 4,292.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,459.0 | 4,291.5 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| Array method: max | 1,024 elements | 467.6 | 211.6 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| sinh | 3 elements | 241.0 | 109.0 | 2.21× faster |
| log | 3 elements | 233.5 | 105.6 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 791.0 | 2.21× faster |
| arctan | 3 elements | 241.5 | 109.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,334.0 | 2.22× faster |
| log10 | 3 elements | 239.4 | 107.9 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.3 | 454.2 | 2.22× faster |
| unique | 1,024 elements | 13,612.9 | 6,130.8 | 2.22× faster |
| fmin.different | 3 elements | 238.3 | 107.1 | 2.23× faster |
| Array method: min | 1,024 elements | 467.7 | 210.2 | 2.23× faster |
| logical or | 3 elements | 263.0 | 118.2 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,764.8 | 1,683.5 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.4 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,250.0 | 2.24× faster |
| exp | 3 elements | 236.7 | 105.6 | 2.24× faster |
| true divide | 3 elements | 251.6 | 112.2 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| divide | 3 elements | 251.8 | 112.1 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,229.5 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.5 | 127.3 | 2.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,937.5 | 8,854.2 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,542.0 | 3,791.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,052.9 | 467.1 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,542.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,979.5 | 2.26× faster |
| shape | 1,024 elements | 134.8 | 59.6 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 3,959.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,416.5 | 5,042.0 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,541.0 | 2.27× faster |
| shape | 3 elements | 135.0 | 59.4 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,041.0 | 2.27× faster |
| logical and | 1,024 elements | 1,057.0 | 465.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 413.5 | 181.4 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,166.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,104.2 | 918.8 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,541.5 | 1,979.4 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,750.0 | 2.30× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,783.3 | 2,945.9 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 770.5 | 334.0 | 2.31× faster |
| Output reuse: var | 512 × 3, float64 | 13,043.8 | 5,652.0 | 2.31× faster |
| empty like | 1,024 elements | 208.7 | 90.4 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,208.0 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,571.8 | 679.9 | 2.31× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 3,500.0 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 1,167.0 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,578.0 | 679.9 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,041.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.6 | 254.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| squared distance | 1,024 elements | 972.1 | 416.2 | 2.34× faster |
| signbit | 3 elements | 230.4 | 98.3 | 2.34× faster |
| operator.divmod | 3 elements | 613.7 | 261.1 | 2.35× faster |
| isinf | 3 elements | 234.6 | 99.6 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,167.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,586.2 | 671.5 | 2.36× faster |
| isnan | 3 elements | 234.0 | 99.0 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,525.0 | 5,716.7 | 2.37× faster |
| vstack | 1,024 elements | 1,453.7 | 614.0 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| isfinite | 3 elements | 234.2 | 98.7 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 166.6 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 279.6 | 117.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.8 | 533.3 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,634.6 | 9,055.2 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,150.0 | 5,495.9 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 1,750.0 | 2.39× faster |
| arctan2 | 3 elements | 267.3 | 111.7 | 2.39× faster |
| Arguments: var correction | 512 × 3, float64 | 13,214.6 | 5,508.3 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,270.8 | 5,529.2 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.4 | 108.3 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.6 | 245.8 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,000.0 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| integer divmod | 3 elements, int64 | 598.4 | 247.5 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.8 | 566.7 | 2.42× faster |
| maximum | 3 elements | 261.5 | 108.1 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.7 | 183.4 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,250.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,708.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,167.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| minimum | 3 elements | 261.5 | 107.6 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,041.5 | 3,709.0 | 2.44× faster |
| integer power | 3 elements, int64 | 257.0 | 105.3 | 2.44× faster |
| integer pow | 3 elements, int64 | 257.2 | 105.3 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,666.0 | 3,542.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,542.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 416.5 | 2.45× faster |
| Arguments: interp period | 512 elements | 9,272.9 | 3,779.2 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 895.9 | 364.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,693.7 | 5,560.5 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 270.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,875.0 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,787.5 | 5,583.4 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.0 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,631.2 | 5,500.0 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,041.0 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| cos | 3 elements | 237.6 | 95.3 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| unravel index | 3 elements | 458.1 | 183.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.5 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 417.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.0 | 1,041.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| transpose | 16 × 64 | 239.8 | 95.8 | 2.50× faster |
| arccos | 3 elements | 236.5 | 94.4 | 2.51× faster |
| transpose | 1 × 3 | 239.6 | 95.6 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,604.5 | 1,833.0 | 2.51× faster |
| floor | 3 elements | 231.0 | 91.9 | 2.51× faster |
| column stack | 1,024 elements | 1,841.5 | 732.3 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,209.0 | 2.52× faster |
| count nonzero | 3 elements | 162.7 | 64.6 | 2.52× faster |
| hypot | 3 elements | 259.7 | 103.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 875.0 | 2.52× faster |
| Output reuse: round | 8 × 3, float64 | 620.9 | 245.9 | 2.53× faster |
| unique: return counts | 512 elements | 7,512.5 | 2,975.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.4 | 162.5 | 2.53× faster |
| tan | 3 elements | 236.4 | 93.4 | 2.53× faster |
| sin | 3 elements | 235.9 | 93.2 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,020.5 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 383.3 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,843.8 | 2,700.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.0 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 257.1 | 101.3 | 2.54× faster |
| nonzero | 3 elements | 331.9 | 130.6 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,041.5 | 2,375.0 | 2.54× faster |
| ceil | 3 elements | 233.8 | 91.9 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,231.3 | 875.0 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 575.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,542.0 | 5,291.0 | 2.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 379.2 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| sign | 3 elements | 236.4 | 92.2 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 229.6 | 89.2 | 2.57× faster |
| integer add | 3 elements, int64 | 256.2 | 99.4 | 2.58× faster |
| logical and | 3 elements | 263.0 | 102.0 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,091.6 | 422.9 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 3D vector component-wise division | pre-existing rows | 267.9 | 103.7 | 2.58× faster |
| invert | 3 elements | 233.8 | 90.5 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| integer mod | 3 elements, int64 | 257.1 | 99.3 | 2.59× faster |
| integer remainder | 3 elements, int64 | 257.1 | 99.3 | 2.59× faster |
| integer positive | 3 elements, int64 | 233.3 | 90.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| positive | 3 elements | 234.2 | 90.3 | 2.59× faster |
| integer multiply | 3 elements, int64 | 256.5 | 98.6 | 2.60× faster |
| bincount | 1,024 elements | 1,546.7 | 594.0 | 2.60× faster |
| right shift | 3 elements | 255.0 | 97.9 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 5,083.0 | 2.61× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 95.9 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,770.5 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,020.5 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 5,042.0 | 2.62× faster |
| bitwise invert | 3 elements | 232.8 | 89.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 5,208.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 875.0 | 2.62× faster |
| integer absolute | 3 elements, int64 | 232.1 | 88.6 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| left shift | 3 elements | 257.7 | 98.3 | 2.62× faster |
| result type | 1,024 elements | 134.3 | 51.2 | 2.62× faster |
| result type | 3 elements | 134.4 | 51.2 | 2.62× faster |
| integer abs | 3 elements, int64 | 231.4 | 88.1 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,708.0 | 1,791.0 | 2.63× faster |
| bitwise not | 3 elements | 233.6 | 88.8 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 266.3 | 101.2 | 2.63× faster |
| isscalar | 3 elements | 472.9 | 179.2 | 2.64× faster |
| isscalar | 1,024 elements | 470.8 | 178.3 | 2.64× faster |
| integer subtract | 3 elements, int64 | 256.5 | 97.1 | 2.64× faster |
| logical not | 3 elements | 235.5 | 89.0 | 2.65× faster |
| bitwise xor | 3 elements | 258.5 | 97.5 | 2.65× faster |
| unravel index | 1,024 elements | 1,843.1 | 694.6 | 2.65× faster |
| integer less | 3 elements, int64 | 257.1 | 96.7 | 2.66× faster |
| bitwise and | 3 elements | 258.8 | 97.3 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| bitwise or | 3 elements | 259.8 | 97.5 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,264.6 | 1,975.0 | 2.67× faster |
| copysign | 1,024 elements | 688.1 | 258.1 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| integer not equal | 3 elements, int64 | 258.7 | 97.0 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 257.8 | 96.4 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| count nonzero | 1,024 elements | 502.7 | 187.7 | 2.68× faster |
| integer less equal | 3 elements, int64 | 257.6 | 96.1 | 2.68× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 895.5 | 334.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,791.5 | 4,396.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 637.5 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 895.5 | 333.0 | 2.69× faster |
| reshape | 1,024 elements | 405.2 | 150.6 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,270.5 | 2.70× faster |
| integer equal | 3 elements, int64 | 259.6 | 96.1 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,250.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| integer greater | 3 elements, int64 | 259.2 | 95.7 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,562.5 | 5,000.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 270.5 | 99.7 | 2.71× faster |
| integer maximum | 3 elements, int64 | 256.3 | 94.4 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| searchsorted | 1,024 elements | 8,091.5 | 2,975.8 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,604.0 | 5,000.0 | 2.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,020.5 | 375.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,167.0 | 4,833.0 | 2.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,084.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,333.0 | 2.73× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 3,202.0 | 2.73× faster |
| greater equal | 3 elements | 265.1 | 97.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 792.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| diag | 32 elements | 899.8 | 328.7 | 2.74× faster |
| equal | 3 elements | 263.5 | 96.2 | 2.74× faster |
| Array method: sum | 1,024 elements | 573.5 | 209.3 | 2.74× faster |
| integer minimum | 3 elements, int64 | 257.4 | 93.9 | 2.74× faster |
| sqrt | 3 elements | 227.8 | 83.1 | 2.74× faster |
| less equal | 3 elements | 263.7 | 96.1 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 4,833.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 289.6 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 833.0 | 2.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 341.6 | 2.76× faster |
| less | 3 elements | 265.0 | 96.1 | 2.76× faster |
| not equal | 3 elements | 265.4 | 96.2 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,187.5 | 792.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,145.5 | 4,750.0 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,718.8 | 620.8 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,291.5 | 4,791.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 292.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.0 | 958.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| operator.floordiv | 3 elements | 276.8 | 99.2 | 2.79× faster |
| greater | 3 elements | 265.8 | 95.2 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,042.0 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 312.5 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.5 | 4,625.0 | 2.81× faster |
| negative | 3 elements | 235.1 | 83.7 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 235.3 | 83.6 | 2.81× faster |
| integer power | 1,024 elements, int64 | 1,815.1 | 643.7 | 2.82× faster |
| abs | 3 elements | 234.9 | 83.2 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 275.2 | 97.4 | 2.83× faster |
| integer pow | 1,024 elements, int64 | 1,815.1 | 641.5 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 267.0 | 94.3 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| absolute | 3 elements | 236.2 | 83.3 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 275.3 | 97.0 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 275.3 | 96.9 | 2.84× faster |
| column stack | 3 elements | 1,063.1 | 374.0 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 275.4 | 96.8 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 4,584.0 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 239.9 | 84.3 | 2.85× faster |
| bool | scalar 1,024 | 157.7 | 55.4 | 2.85× faster |
| bool | scalar 3 | 158.3 | 55.6 | 2.85× faster |
| Array method: astype | 1,024 elements | 647.5 | 227.3 | 2.85× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 570.8 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| vstack | 3 elements | 1,134.4 | 396.9 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,042.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 291.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 277.1 | 96.7 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,270.5 | 792.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 770.5 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 276.1 | 96.3 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.8 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.5 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 244.3 | 84.9 | 2.88× faster |
| diff | 1,024 elements | 1,337.9 | 464.4 | 2.88× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 358.3 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.0 | 633.7 | 2.88× faster |
| stack | 1,024 elements | 1,582.0 | 548.4 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 241.8 | 83.7 | 2.89× faster |
| operator.right shift | 3 elements | 273.4 | 94.6 | 2.89× faster |
| around.decimals | 3 elements | 1,410.4 | 487.5 | 2.89× faster |
| Output reuse: less | 8 × 3, float64 | 410.5 | 141.7 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.5 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 645.5 | 2.90× faster |
| integer operator.subtract | 3 elements, int64 | 271.1 | 93.3 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.2 | 82.3 | 2.91× faster |
| integer operator.multiply | 3 elements, int64 | 274.8 | 94.5 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,229.5 | 4,542.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| operator.left shift | 3 elements | 274.2 | 94.0 | 2.92× faster |
| round.decimals | 3 elements | 1,422.9 | 487.7 | 2.92× faster |
| integer operator.add | 3 elements, int64 | 275.5 | 94.2 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,354.0 | 4,563.0 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 248.2 | 84.8 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.4 | 94.4 | 2.93× faster |
| operator.xor | 3 elements | 277.6 | 94.8 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 249.5 | 85.2 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 312.5 | 2.93× faster |
| distance | 1,024 elements | 1,303.8 | 444.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,518.7 | 516.7 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.3 | 94.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 792.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 1,175.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,254.1 | 425.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.5 | 2.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,429.1 | 483.4 | 2.96× faster |
| dot | 1,024 elements | 502.0 | 169.8 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 244.8 | 82.8 | 2.96× faster |
| matmul | 1,024 elements | 667.0 | 225.6 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.0 | 4,354.5 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 240.9 | 81.2 | 2.97× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| random.uniform | 1,024 elements | 5,114.4 | 1,722.3 | 2.97× faster |
| fliplr | 1,024 elements | 228.7 | 76.9 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,959.0 | 4,354.0 | 2.98× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,475.0 | 491.6 | 3.00× faster |
| fliplr | 3 elements | 230.8 | 76.9 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 664.5 | 220.9 | 3.01× faster |
| array | 1,024 elements | 20,029.0 | 6,653.1 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| take | 1,024 elements | 2,860.8 | 946.3 | 3.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 625.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 245.9 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,556.2 | 3.04× faster |
| reshape | 3 elements | 420.0 | 138.3 | 3.04× faster |
| Array method: max | 3 elements | 374.6 | 123.3 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,042.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,997.9 | 3,941.6 | 3.04× faster |
| determinant | 32 × 32 | 4,849.2 | 1,592.5 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,641.7 | 537.5 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.5 | 225.0 | 3.06× faster |
| linalg.det | 32 × 32 | 4,869.4 | 1,592.5 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 591.7 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 792.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,656.2 | 537.5 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,959.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| broadcast arrays | 1,024 elements | 756.3 | 245.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 1,104.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,229.5 | 3.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,959.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 834.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 1,041.0 | 3.10× faster |
| frombuffer.offset | 3 elements | 311.5 | 100.4 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 792.0 | 3.10× faster |
| diag | 3 elements | 658.1 | 211.9 | 3.11× faster |
| broadcast arrays | 3 elements | 761.5 | 245.0 | 3.11× faster |
| Array method: min | 3 elements | 375.3 | 120.7 | 3.11× faster |
| Array protocol: repr | 1,024 int64 elements | 14,203.5 | 4,567.5 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 947.9 | 304.1 | 3.12× faster |
| hstack | 1,024 elements | 1,156.4 | 370.3 | 3.12× faster |
| eye | 32 × 32 | 977.7 | 312.5 | 3.13× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 3,166.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 625.0 | 3.13× faster |
| Arguments: ones like shape | 512 × 3, float64 | 954.1 | 304.2 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,270.5 | 1,042.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.5 | 1,166.5 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 683.3 | 3.15× faster |
| array equiv | 3 elements | 923.8 | 293.5 | 3.15× faster |
| flatnonzero | 3 elements | 574.8 | 182.5 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,231.3 | 708.3 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 250.0 | 3.17× faster |
| random.rand | 3 elements | 351.2 | 110.6 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,645.5 | 833.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 510.0 | 160.4 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,512.5 | 2,362.5 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,300.0 | 1,975.0 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.0 | 1,208.0 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.5 | 542.0 | 3.19× faster |
| positive | 1,024 elements | 633.4 | 198.4 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| equal | 1,024 elements | 669.5 | 209.2 | 3.20× faster |
| less equal | 1,024 elements | 668.3 | 208.8 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 308.4 | 3.20× faster |
| not equal | 1,024 elements | 669.9 | 209.2 | 3.20× faster |
| less | 1,024 elements | 669.7 | 209.1 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| greater equal | 1,024 elements | 670.1 | 209.1 | 3.20× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.5 | 345.9 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 318.5 | 99.2 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 964.6 | 300.0 | 3.22× faster |
| greater | 1,024 elements | 670.5 | 208.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,145.8 | 666.7 | 3.22× faster |
| Array method: prod | 3 elements | 451.2 | 140.0 | 3.22× faster |
| ix  | 1,024 elements | 1,291.2 | 400.5 | 3.22× faster |
| 3D vector negation | pre-existing rows | 249.7 | 77.0 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,016.7 | 3.25× faster |
| squared length | 1,024 elements | 520.3 | 160.1 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| 2D vector negation | pre-existing rows | 249.4 | 76.6 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| moveaxis | 16 × 64 | 1,553.5 | 474.8 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 584.0 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.0 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.6 | 1,570.9 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 959.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 959.0 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 958.5 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 542.0 | 3.30× faster |
| inner | 1,024 elements | 625.2 | 189.0 | 3.31× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,662.5 | 804.2 | 3.31× faster |
| moveaxis | 1 × 3 | 1,574.0 | 475.4 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 459.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,042.0 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 366.6 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,187.5 | 958.5 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,467.6 | 1,340.1 | 3.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,042.0 | 3.34× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.7 | 379.1 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.5 | 958.0 | 3.35× faster |
| ix  | 3 elements | 1,291.9 | 385.2 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.5 | 959.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.5 | 542.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,391.7 | 3.39× faster |
| all | 1,024 elements | 1,469.0 | 433.6 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,020.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| rollaxis | 16 × 64 | 387.9 | 114.4 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.9 | 1,533.3 | 3.41× faster |
| full | 1,024 elements | 624.4 | 183.3 | 3.41× faster |
| rollaxis | 1 × 3 | 388.3 | 113.7 | 3.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 1,000.0 | 3.42× faster |
| int64 | scalar 3 | 186.2 | 54.4 | 3.42× faster |
| Arguments: index tuple | 8 × 3, float64 | 941.7 | 275.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| array equiv | 1,024 elements | 1,379.6 | 401.9 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.6 | 345.9 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.5 | 958.5 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.8 | 333.3 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| array equal | 3 elements | 767.7 | 222.9 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,667.0 | 3.45× faster |
| diff | 3 elements | 1,111.7 | 321.7 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,687.5 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,645.5 | 2,500.0 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 625.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 625.0 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 2,500.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 562.5 | 3.48× faster |
| operator.matmul | 1,024 elements | 662.1 | 189.4 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 208.5 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,083.5 | 3.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.8 | 641.7 | 3.50× faster |
| logical or | 1,024 elements | 1,058.0 | 302.3 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 958.0 | 3.50× faster |
| eye | 2 × 2 | 675.6 | 192.9 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.5 | 1,770.5 | 3.51× faster |
| trace | 32 × 32 | 687.7 | 196.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,229.0 | 1,770.5 | 3.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,312.5 | 1,792.0 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 616.7 | 175.0 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 437.5 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 420.5 | 119.2 | 3.53× faster |
| Arguments: index tuple | 512 × 3, float64 | 941.7 | 266.7 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| divmod | 3 elements | 609.0 | 171.3 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,584.0 | 3.58× faster |
| Array method: any | 3 elements | 715.6 | 199.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,416.0 | 3.60× faster |
| intp | scalar 3 | 198.3 | 55.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.4 | 1,306.3 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.0 | 1,708.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,708.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,158.3 | 1,975.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,437.5 | 1,500.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 833.0 | 3.63× faster |
| intp | scalar 1,024 | 197.7 | 54.4 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,500.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,375.0 | 3,125.0 | 3.64× faster |
| where | 1,024 elements | 1,047.7 | 287.7 | 3.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 460.4 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 958.0 | 3.65× faster |
| int64 | scalar 1,024 | 198.1 | 54.2 | 3.65× faster |
| full like | 1,024 elements | 744.0 | 203.5 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,248.0 | 1,975.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 504.2 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.6 | 418.7 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,917.0 | 520.5 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,248.0 | 6,577.0 | 3.69× faster |
| array equal | 1,024 elements | 1,225.2 | 332.3 | 3.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,293.8 | 6,583.3 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,675.0 | 1,804.2 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,583.0 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 437.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 750.0 | 3.72× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.4 | 237.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.0 | 1,750.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,750.0 | 3.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 258.3 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,286.7 | 1,677.9 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| take | 3 elements | 589.8 | 157.1 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,791.5 | 1,542.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,729.5 | 3.76× faster |
| trace | 1 × 3 | 686.5 | 182.5 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 216.7 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,542.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.5 | 1,000.0 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,827.0 | 6,547.9 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,852.1 | 6,543.8 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 417.0 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,108.3 | 1,870.9 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,402.1 | 1,420.8 | 3.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 792.0 | 3.81× faster |
| ones | 1,024 elements | 696.2 | 182.5 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,433.3 | 1,420.8 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 820.8 | 214.6 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,417.0 | 3.84× faster |
| Output reuse: prod | 512 × 3, float64 | 3,841.6 | 997.9 | 3.85× faster |
| isneginf | 1,024 elements | 1,118.3 | 290.4 | 3.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,391.7 | 6,577.0 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 458.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,679.2 | 6,608.3 | 3.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,568.8 | 6,579.1 | 3.89× faster |
| identity | 32 × 32 | 1,209.8 | 309.8 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,187.0 | 1,583.0 | 3.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 959.0 | 3.91× faster |
| expand dims | 1,024 elements | 913.5 | 233.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| round | 1,024 elements | 781.2 | 199.3 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.5 | 1,583.0 | 3.92× faster |
| expand dims | 3 elements | 916.0 | 232.9 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,591.7 | 404.2 | 3.94× faster |
| ravel multi index | 3 elements | 591.2 | 149.8 | 3.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,893.7 | 6,560.4 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.7 | 138.1 | 3.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,041.0 | 3.96× faster |
| stack | 3 elements | 1,257.8 | 316.4 | 3.98× faster |
| around | 1,024 elements | 793.5 | 199.6 | 3.98× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,206.3 | 804.2 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.0 | 135.2 | 3.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.6 | 416.7 | 3.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 1,041.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.4 | 113.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,333.5 | 333.0 | 4.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,212.5 | 800.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,825.0 | 700.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,229.5 | 1,542.0 | 4.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 1,000.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.5 | 1,541.0 | 4.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.0 | 458.0 | 4.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,417.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,417.0 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.0 | 124.4 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.7 | 126.5 | 4.08× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.2 | 270.8 | 4.08× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 437.5 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.7 | 400.0 | 4.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 1,000.0 | 4.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.8 | 132.3 | 4.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 1,020.5 | 4.12× faster |
| broadcast shapes | 1,024 elements | 770.2 | 186.7 | 4.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.5 | 2,312.5 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 166.0 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.9 | 126.0 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.1 | 127.7 | 4.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 1,000.0 | 4.15× faster |
| broadcast shapes | 3 elements | 775.0 | 186.9 | 4.15× faster |
| argmax | 1,024 elements | 1,296.5 | 312.5 | 4.15× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.7 | 124.5 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.6 | 131.7 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,292.0 | 4.16× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.3 | 126.0 | 4.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.7 | 122.4 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 495.8 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,636.3 | 4,686.4 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,395.5 | 333.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,393.8 | 1,045.2 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.8 | 183.3 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.7 | 128.7 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.4 | 124.0 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 152.1 | 4.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.6 | 1,058.3 | 4.22× faster |
| integer divide | 3 elements, int64 | 537.1 | 127.2 | 4.22× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.2 | 123.9 | 4.22× faster |
| integer true divide | 3 elements, int64 | 538.2 | 127.2 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Output reuse: take | 512 × 3, float64 | 3,895.8 | 916.7 | 4.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.9 | 181.2 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.8 | 128.5 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.8 | 495.8 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.6 | 266.7 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,141.7 | 266.7 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,250.0 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,459.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,866.7 | 4,617.2 | 4.30× faster |
| Array method: sum | 3 elements | 381.4 | 88.6 | 4.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.6 | 124.4 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,022.9 | 468.7 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 503.8 | 116.7 | 4.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,520.5 | 583.0 | 4.32× faster |
| identity | 2 × 2 | 895.0 | 206.9 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 139.5 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,408.3 | 325.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 479.5 | 4.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,083.0 | 937.5 | 4.36× faster |
| array split | 1,024 elements | 3,492.7 | 801.9 | 4.36× faster |
| Array method: mean | 1,024 elements | 1,379.8 | 316.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| ptp | 1,024 elements | 1,504.0 | 344.6 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 500.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| interp | 3 elements | 501.0 | 114.2 | 4.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,000.0 | 4.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 312.5 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,000.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 181.2 | 4.46× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,212.5 | 943.7 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,604.5 | 583.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 166.5 | 4.50× faster |
| split | 1,024 elements | 3,842.9 | 853.1 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| integer operator.true divide | 3 elements, int64 | 547.9 | 121.4 | 4.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,354.2 | 300.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 584.0 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 625.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,104.2 | 683.3 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,981.3 | 1,095.8 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 375.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.5 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,041.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.5 | 2,292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,385.4 | 302.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 145.5 | 4.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,127.1 | 462.5 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.0 | 2,083.0 | 4.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,791.5 | 1,041.0 | 4.60× faster |
| indices | 32 × 32 | 2,011.2 | 436.3 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| array split | 3 elements | 3,034.6 | 657.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| broadcast to | 3 elements | 1,397.1 | 301.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,354.0 | 291.0 | 4.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,537.5 | 329.2 | 4.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,233.3 | 477.0 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,795.8 | 1,450.0 | 4.69× faster |
| full | 3 elements | 471.3 | 100.2 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 2,084.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| ones like | 1,024 elements | 864.0 | 182.7 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,784.0 | 1,222.9 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.0 | 417.0 | 4.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.9 | 541.7 | 4.75× faster |
| full like | 3 elements | 579.8 | 122.1 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.3 | 92.9 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| split | 3 elements | 3,373.5 | 708.8 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| matmul | 3 elements | 514.9 | 107.9 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 916.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 583.0 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 441.7 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,396.0 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.3 | 94.0 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 604.5 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.8 | 94.2 | 4.83× faster |
| 2D vector addition | existing row, tuple as left operand | 455.0 | 94.2 | 4.83× faster |
| where | 3 elements | 522.1 | 108.0 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,000.0 | 6,814.6 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.5 | 1,004.2 | 4.84× faster |
| zeros like | 1,024 elements | 800.2 | 165.1 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.9 | 91.6 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.1 | 95.0 | 4.91× faster |
| flatnonzero | 1,024 elements | 2,601.0 | 529.4 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.5 | 90.1 | 4.92× faster |
| nonzero | 1,024 elements | 2,348.1 | 476.9 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,362.5 | 6,762.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 625.0 | 4.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 709.0 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.4 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.0 | 96.3 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.4 | 583.3 | 4.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.3 | 91.3 | 4.95× faster |
| repeat | 3 elements | 567.9 | 114.4 | 4.96× faster |
| 2D vector addition | existing row, tuple as right operand | 453.5 | 91.2 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.4 | 96.2 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 829.1 | 166.7 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 479.1 | 96.3 | 4.98× faster |
| zeros like: dtype=float | 512 elements | 829.2 | 166.6 | 4.98× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 2,125.0 | 4.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 916.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| sum | 1,024 elements | 1,058.6 | 211.5 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 541.0 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,474.0 | 1,086.3 | 5.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 350.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 916.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,841.6 | 562.5 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.5 | 93.7 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.7 | 92.4 | 5.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 750.0 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 417.0 | 5.10× faster |
| 3D vector addition | existing row, tuple as right operand | 477.1 | 93.5 | 5.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.6 | 93.4 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 441.6 | 5.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.5 | 625.0 | 5.13× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,016.6 | 5,845.8 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,854.0 | 1,917.0 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 437.5 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 270.5 | 5.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 375.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| degrees | 1,024 elements | 1,272.2 | 246.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.5 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| vecdot | 3 elements | 479.4 | 92.1 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 497.6 | 95.4 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,654.1 | 316.7 | 5.22× faster |
| rad2deg | 1,024 elements | 1,271.8 | 243.2 | 5.23× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 179.1 | 5.23× faster |
| amax | 1,024 elements | 917.8 | 175.3 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 300.9 | 57.4 | 5.24× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 347.9 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.1 | 229.1 | 5.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 175.0 | 5.26× faster |
| amin | 1,024 elements | 924.3 | 175.4 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,885.4 | 357.2 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,602.1 | 5,791.7 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,937.5 | 1,875.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,810.4 | 529.2 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 854.5 | 5.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| Array method: any | 1,024 elements | 1,101.5 | 205.8 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 458.5 | 5.36× faster |
| interp.unordered | 1,024 elements | 52,202.9 | 9,702.7 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 542.0 | 5.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 1,035.4 | 5.41× faster |
| Array method: all | 3 elements | 642.6 | 118.8 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,495.8 | 275.0 | 5.44× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.8 | 325.0 | 5.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,187.5 | 583.0 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,508.3 | 275.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.5 | 541.5 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 710.4 | 129.1 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,408.3 | 437.5 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 137.5 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 437.5 | 5.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.0 | 584.0 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 625.0 | 5.53× faster |
| random.randint | 1,024 elements | 8,480.4 | 1,531.7 | 5.54× faster |
| zeros like: dtype=int | 8 elements | 718.8 | 129.2 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.0 | 917.0 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,565.0 | 637.5 | 5.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| argmax | 3 elements | 606.0 | 107.5 | 5.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 458.0 | 5.64× faster |
| deg2rad | 1,024 elements | 1,271.2 | 224.8 | 5.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,387.5 | 770.8 | 5.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| linspace: dtype=float64 | 512 samples | 3,020.8 | 529.1 | 5.71× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 204.2 | 5.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 935.4 | 162.5 | 5.76× faster |
| radians | 1,024 elements | 1,272.2 | 220.5 | 5.77× faster |
| argmin | 3 elements | 607.5 | 105.2 | 5.77× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,108.3 | 537.5 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 417.0 | 5.79× faster |
| Output reuse: amin | 512 × 3, float64 | 6,672.9 | 1,150.0 | 5.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 458.5 | 5.81× faster |
| tile | 1,024 elements | 1,898.8 | 323.5 | 5.87× faster |
| argwhere | 1,024 elements | 3,742.7 | 637.2 | 5.87× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,716.7 | 1,312.5 | 5.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,204.1 | 373.0 | 5.91× faster |
| fabs | 1,024 elements | 1,269.0 | 214.6 | 5.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 792.0 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 417.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,154.2 | 358.4 | 6.01× faster |
| unique: return index | 512 elements | 13,585.4 | 2,258.3 | 6.02× faster |
| searchsorted | 3 elements | 571.7 | 95.0 | 6.02× faster |
| Array method: mean | 3 elements | 1,179.8 | 194.2 | 6.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,541.7 | 416.7 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 133.3 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,400.0 | 391.6 | 6.13× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 187.5 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| around | 3 elements | 612.7 | 99.4 | 6.16× faster |
| linspace: dtype=int64 | 512 samples | 3,816.7 | 616.7 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 175.0 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 375.0 | 6.22× faster |
| hstack | 3 elements | 842.8 | 135.1 | 6.24× faster |
| operator.matmul | 3 elements | 519.4 | 82.9 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,379.1 | 6.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,833.5 | 917.0 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 277.1 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,854.5 | 917.0 | 6.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,625.0 | 254.1 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 734.8 | 114.6 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,256.3 | 195.9 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 417.0 | 6.44× faster |
| inner | 3 elements | 486.5 | 75.4 | 6.45× faster |
| Output reuse: any | 8 × 3, float64 | 1,173.0 | 179.2 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.0 | 416.0 | 6.56× faster |
| ones | 3 elements | 537.3 | 81.8 | 6.57× faster |
| dot | 3 elements | 363.0 | 55.2 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 363.3 | 55.2 | 6.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 229.1 | 6.58× faster |
| unique: return index | 8 elements | 2,581.2 | 391.7 | 6.59× faster |
| Output reuse: all | 8 × 3, float64 | 1,156.3 | 175.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| mean | 1,024 elements | 1,582.9 | 239.0 | 6.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,521.0 | 229.5 | 6.63× faster |
| 2D vector dot product | pre-existing rows | 362.5 | 54.5 | 6.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 416.0 | 6.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.0 | 709.0 | 6.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,542.0 | 229.5 | 6.72× faster |
| diagflat | 32 elements | 2,488.1 | 367.3 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,395.5 | 792.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 458.0 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,254.2 | 183.4 | 6.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,504.2 | 658.4 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,237.6 | 2,937.5 | 6.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,479.5 | 500.0 | 6.96× faster |
| linspace: dtype=int64 | 8 samples | 2,997.9 | 429.1 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.5 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 694.6 | 98.5 | 7.05× faster |
| 3D vector squared length | pre-existing rows | 380.5 | 53.9 | 7.06× faster |
| isclose | 1,024 elements | 9,629.2 | 1,364.0 | 7.06× faster |
| squared length | 3 elements | 380.9 | 53.8 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 291.0 | 7.09× faster |
| round | 3 elements | 603.3 | 84.9 | 7.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,466.6 | 345.8 | 7.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,604.1 | 1,766.7 | 7.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| 2D vector squared length | pre-existing rows | 379.9 | 53.2 | 7.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| argmin | 1,024 elements | 1,295.8 | 179.8 | 7.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,433.4 | 337.5 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,331.2 | 1,700.0 | 7.25× faster |
| linspace: dtype=bool | 512 samples | 3,433.4 | 470.8 | 7.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,443.8 | 1,706.3 | 7.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 208.0 | 7.31× faster |
| outer | 3 elements | 1,056.3 | 144.2 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,792.0 | 1,604.5 | 7.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.5 | 417.0 | 7.39× faster |
| allclose | 1,024 elements | 10,625.8 | 1,425.6 | 7.45× faster |
| isposinf | 1,024 elements | 1,441.7 | 192.3 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,608.4 | 341.6 | 7.64× faster |
| ptp | 3 elements | 1,300.8 | 170.2 | 7.64× faster |
| cumsum | 3 elements | 836.5 | 108.7 | 7.70× faster |
| Arguments: interp period | 8 elements | 5,339.5 | 691.7 | 7.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,754.2 | 2,683.3 | 7.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.7 | 195.8 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.8 | 149.3 | 7.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,095.8 | 521.9 | 7.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 952.0 | 120.9 | 7.87× faster |
| random.uniform | 3 elements | 1,085.8 | 136.0 | 7.98× faster |
| isneginf | 3 elements | 774.6 | 96.5 | 8.03× faster |
| 3D vector squared distance | pre-existing rows | 621.0 | 77.3 | 8.03× faster |
| zeros like | 3 elements | 633.9 | 78.8 | 8.04× faster |
| squared distance | 3 elements | 622.1 | 77.2 | 8.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 129.2 | 8.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 962.5 | 118.8 | 8.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,041.5 | 375.0 | 8.11× faster |
| Output reuse: any | 512 × 3, float64 | 4,170.8 | 512.5 | 8.14× faster |
| outer | 1,024 elements | 8,587.3 | 1,053.7 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,041.0 | 250.0 | 8.16× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 200.0 | 8.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,623.0 | 195.9 | 8.28× faster |
| 2D vector squared distance | pre-existing rows | 619.4 | 74.6 | 8.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,108.3 | 133.3 | 8.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 150.0 | 8.33× faster |
| linspace: endpoint=False | 512 samples | 2,639.6 | 316.7 | 8.33× faster |
| cross | 1,024 × 3 | 14,918.1 | 1,787.5 | 8.35× faster |
| linspace: retstep=True | 512 samples | 2,856.2 | 341.7 | 8.36× faster |
| prod | 3 elements | 843.5 | 100.6 | 8.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 375.0 | 8.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 375.0 | 8.39× faster |
| linspace: dtype=bool | 8 samples | 2,775.0 | 329.1 | 8.43× faster |
| indices | 2 × 2 | 1,462.5 | 173.3 | 8.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,458.3 | 645.8 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.7 | 129.1 | 8.46× faster |
| cumprod | 3 elements | 806.9 | 95.4 | 8.46× faster |
| diagflat | 3 elements | 2,202.5 | 258.8 | 8.51× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.0 | 1,375.0 | 8.53× faster |
| any | 3 elements | 1,076.2 | 122.9 | 8.76× faster |
| linspace: retstep=True | 8 samples | 2,420.8 | 275.0 | 8.80× faster |
| linspace: endpoint=False | 8 samples | 2,220.9 | 250.0 | 8.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 187.5 | 8.89× faster |
| distance | 3 elements | 949.8 | 103.9 | 9.14× faster |
| interp.periodic | 3 elements | 5,184.2 | 566.9 | 9.14× faster |
| 3D vector distance | pre-existing rows | 949.6 | 103.8 | 9.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.6 | 129.2 | 9.22× faster |
| sum | 3 elements | 847.9 | 90.8 | 9.34× faster |
| amax | 3 elements | 821.1 | 87.0 | 9.44× faster |
| 2D vector distance | pre-existing rows | 948.3 | 100.2 | 9.46× faster |
| linspace | 1,024 elements | 2,974.7 | 312.6 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,156.3 | 225.0 | 9.58× faster |
| amin | 3 elements | 824.3 | 85.8 | 9.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,162.5 | 225.0 | 9.61× faster |
| clip | 3 elements | 1,156.3 | 118.7 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| Output reuse: mean | 8 × 3, float64 | 2,054.2 | 204.2 | 10.06× faster |
| isposinf | 3 elements | 1,003.8 | 98.5 | 10.19× faster |
| roll | 1,024 elements | 3,461.0 | 338.5 | 10.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,623.0 | 158.3 | 10.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,331.3 | 708.3 | 10.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,812.5 | 175.0 | 10.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 584.0 | 10.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 584.0 | 10.56× faster |
| linalg.norm | 3 elements | 674.3 | 61.7 | 10.93× faster |
| 3D vector length (norm) | pre-existing rows | 679.6 | 61.7 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 584.0 | 11.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 584.0 | 11.13× faster |
| 2D vector length (norm) | pre-existing rows | 676.9 | 60.7 | 11.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,520.5 | 583.0 | 11.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,563.0 | 584.0 | 11.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.0 | 208.0 | 11.32× faster |
| mean | 3 elements | 1,385.6 | 120.8 | 11.47× faster |
| interp | 1,024 elements | 4,863.1 | 416.9 | 11.66× faster |
| nansum | 3 elements, finite/NaN | 2,111.5 | 181.0 | 11.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,437.5 | 208.5 | 11.69× faster |
| any | 1,024 elements | 1,447.1 | 122.7 | 11.79× faster |
| random.randint | 3 elements | 2,209.2 | 187.3 | 11.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,091.6 | 1,258.3 | 11.99× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| all | 3 elements | 1,068.3 | 84.9 | 12.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,535.5 | 200.0 | 12.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,813.0 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| unique: return counts | 8 elements | 4,406.2 | 345.8 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| determinant | 3 × 3 | 1,442.0 | 110.6 | 13.04× faster |
| linalg.det | 3 × 3 | 1,446.5 | 110.6 | 13.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,081.2 | 387.5 | 13.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,906.3 | 2,329.2 | 13.27× faster |
| roll | 3 elements | 3,234.0 | 243.1 | 13.30× faster |
| Output reuse: std | 8 × 3, float64 | 5,354.1 | 400.0 | 13.39× faster |
| argwhere | 3 elements | 1,247.1 | 93.0 | 13.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.1 | 170.9 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,641.7 | 554.2 | 13.79× faster |
| normalize | 3 elements | 1,069.2 | 77.0 | 13.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,472.9 | 2,254.2 | 13.96× faster |
| tile | 3 elements | 1,627.7 | 116.5 | 13.97× faster |
| Arguments: unique equal nan | 8 elements | 4,318.7 | 308.3 | 14.01× faster |
| linspace | 3 elements | 2,283.3 | 161.2 | 14.16× faster |
| 3D vector normalization | pre-existing rows | 1,106.2 | 77.5 | 14.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,354.5 | 375.0 | 14.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 129.2 | 14.42× faster |
| 2D vector normalization | pre-existing rows | 1,104.5 | 75.7 | 14.59× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,896.0 | 333.0 | 14.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.5 | 417.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 333.0 | 15.02× faster |
| Arguments: unique options | 8 elements | 7,545.9 | 497.9 | 15.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,858.3 | 450.0 | 15.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,779.2 | 816.7 | 15.65× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,216.7 | 329.2 | 15.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.5 | 334.0 | 16.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,395.5 | 333.0 | 16.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 354.5 | 16.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,158.3 | 316.6 | 16.29× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,041.7 | 1,716.7 | 16.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,079.2 | 1,712.5 | 16.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,287.3 | 1,659.4 | 16.44× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,479.0 | 333.0 | 16.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,981.3 | 1,691.7 | 16.54× faster |
| nanmax | 3 elements, finite/NaN | 1,537.9 | 92.1 | 16.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,352.0 | 1,691.7 | 16.76× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.0 | 333.0 | 16.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,512.5 | 327.1 | 16.85× faster |
| nanmin | 3 elements, finite/NaN | 1,535.8 | 90.8 | 16.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,075.0 | 300.0 | 16.92× faster |
| random.seed | seed value | 1,512.5 | 88.3 | 17.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,633.4 | 1,452.1 | 17.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,877.0 | 1,454.2 | 17.79× faster |
| Arguments: std correction | 8 × 3, float64 | 5,431.3 | 304.2 | 17.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,377.1 | 300.0 | 17.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,847.9 | 1,422.9 | 18.87× faster |
| Array protocol: contains | 3 int64 elements | 963.2 | 50.5 | 19.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,035.4 | 1,416.7 | 19.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,591.6 | 702.0 | 19.36× faster |
| unique | 3 elements | 3,750.0 | 183.4 | 20.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,814.6 | 600.0 | 26.36× faster |
| std | 3 elements | 4,658.3 | 175.0 | 26.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,214.0 | 1,292.3 | 28.80× faster |
| unique: axis=0, return index | 8 × 2 | 12,891.7 | 433.4 | 29.75× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,068.8 | 595.9 | 30.32× faster |
| unique: axis=0, return counts | 512 × 2 | 127,325.0 | 3,954.2 | 32.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 176,795.8 | 5,400.0 | 32.74× faster |
| unique: axis=0, return counts | 8 × 2 | 14,662.5 | 441.7 | 33.20× faster |
| isclose | 3 elements | 7,354.6 | 217.3 | 33.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,541.7 | 4,008.3 | 35.56× faster |
| unique: axis=0, return index | 512 × 2 | 135,295.8 | 3,408.4 | 39.69× faster |
| allclose | 3 elements | 8,152.5 | 123.1 | 66.23× faster |
| cross | 3 elements | 9,486.2 | 82.9 | 114.43× faster |
| 3D vector cross product | pre-existing rows | 9,489.4 | 81.9 | 115.87× faster |
| Array protocol: repr | 3 int64 elements | 10,053.5 | 82.7 | 121.57× faster |
| coplanar | 4 points | 11,739.8 | 48.5 | 242.06× faster |
| coplanar | 1,024 points | 699,182.5 | 1,082.3 | 646.02× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 01:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.81× faster** · Average nvarray vs NumPy: **4.46× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 329.2 | 1.08× slower |
| exp **NumPy wins** | 1,024 elements | 2,749.6 | 2,820.8 | 1.03× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.0 | 8,375.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,039.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,416.0 | 7,520.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 59.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.0 | 8,416.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 7,625.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,954.2 | 1.01× faster |
| asarray | 3 elements | 59.0 | 58.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 215.4 | 211.6 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,866.7 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 7,291.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 7,375.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 202.9 | 192.5 | 1.05× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 383.3 | 1.08× faster |
| Array method: tolist | 3 elements | 110.7 | 101.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 417.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,025.0 | 10,897.9 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,544.6 | 46,774.6 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,956.7 | 58,184.0 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 19,458.0 | 1.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,333.0 | 1.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.0 | 19,541.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,586.9 | 51,332.5 | 1.14× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 3,252.1 | 1.16× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 9,208.3 | 1.16× faster |
| divmod | 1,024 elements | 5,203.6 | 4,490.8 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,502.1 | 1,295.8 | 1.16× faster |
| hypot | 1,024 elements | 2,278.5 | 1,961.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,805.6 | 38,434.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.0 | 1,072.6 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 8,208.0 | 1.17× faster |
| arcsinh | 1,024 elements | 7,267.5 | 6,161.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,320.9 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 7,329.2 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,850.0 | 1.18× faster |
| floor divide | 1,024 elements | 5,158.7 | 4,329.8 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 3,150.0 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 314.6 | 262.5 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.5 | 1.20× faster |
| Array method: transpose | 3 elements | 151.2 | 125.8 | 1.20× faster |
| vecdot | 1,024 elements | 611.7 | 507.9 | 1.20× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 262.5 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,118.7 | 5,033.3 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 7,500.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 152.9 | 125.6 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.1 | 5,545.9 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 262.5 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| fromiter | 1,024 elements | 11,800.0 | 9,643.3 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,354.5 | 7,625.0 | 1.23× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,625.0 | 1.23× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 266.6 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.1 | 135.2 | 1.24× faster |
| Arguments: fromiter count | 512 Python integers | 6,114.5 | 4,943.8 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,721.2 | 1,391.3 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,270.5 | 8,292.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,750.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 604.2 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 258.3 | 1.26× faster |
| Array method: ravel | 3 elements | 97.8 | 77.5 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.8 | 77.5 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 8,000.0 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 8,167.0 | 1.27× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 250.0 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,358.3 | 1,070.9 | 1.27× faster |
| Output reuse: log1p | 8 × 3, float64 | 343.8 | 270.8 | 1.27× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 245.9 | 1.27× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 245.8 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,375.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 458.0 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 833.0 | 1.28× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,687.5 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 345.8 | 1.28× faster |
| arctan2 | 1,024 elements | 6,825.6 | 5,322.7 | 1.28× faster |
| mod | 1,024 elements | 5,198.3 | 4,051.7 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 875.0 | 1.29× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 262.5 | 1.29× faster |
| log | 1,024 elements | 3,189.8 | 2,477.3 | 1.29× faster |
| remainder | 1,024 elements | 5,211.7 | 4,030.2 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.0 | 104.6 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,208.5 | 1.30× faster |
| Array method: reshape | 1,024 elements | 144.0 | 110.1 | 1.31× faster |
| cos | 1,024 elements | 2,850.6 | 2,175.8 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,333.0 | 1.31× faster |
| concatenate | 3 elements | 391.2 | 297.1 | 1.32× faster |
| sin | 1,024 elements | 2,771.5 | 2,101.4 | 1.32× faster |
| Output reuse: tan | 8 × 3, float64 | 322.9 | 243.8 | 1.32× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,745.8 | 3,579.2 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,439.6 | 11,622.9 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,412.5 | 11,575.0 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,520.5 | 4,145.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 240.3 | 179.9 | 1.34× faster |
| squeeze | 1 × 3 | 192.7 | 144.0 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,745.9 | 11,645.9 | 1.35× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 254.1 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 200.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 9,000.0 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,185.4 | 866.6 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 185.4 | 1.37× faster |
| log2 | 1,024 elements | 3,303.3 | 2,409.2 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.2 | 1,076.7 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,750.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 3,250.0 | 1.39× faster |
| float64 | scalar 3 | 85.0 | 60.8 | 1.40× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 9,083.0 | 1.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 8,458.0 | 1.40× faster |
| left shift | 1,024 elements | 463.2 | 330.7 | 1.40× faster |
| concatenate | 1,024 elements | 689.2 | 491.7 | 1.40× faster |
| float64 | scalar 1,024 | 85.0 | 60.4 | 1.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,687.5 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 183.3 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 564.5 | 1.41× faster |
| right shift | 1,024 elements | 493.9 | 350.1 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 8,583.0 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 312.5 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 507.1 | 356.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 507.6 | 356.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,042.0 | 1.43× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 3,291.7 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,292.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,250.0 | 1.43× faster |
| Output reuse: round | 512 × 3, float64 | 804.1 | 560.4 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,270.5 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.5 | 6,291.0 | 1.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 7,208.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 306.3 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,038.9 | 1,411.0 | 1.45× faster |
| log10 | 1,024 elements | 3,580.6 | 2,477.7 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 304.2 | 1.45× faster |
| operator.right shift | 1,024 elements | 503.5 | 346.3 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 458.0 | 1.45× faster |
| expm1 | 1,024 elements | 3,232.7 | 2,215.6 | 1.46× faster |
| divide | 1,024 elements | 485.1 | 332.2 | 1.46× faster |
| operator.left shift | 1,024 elements | 476.7 | 326.1 | 1.46× faster |
| true divide | 1,024 elements | 486.3 | 332.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,042.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.4 | 94.4 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,600.3 | 1,079.5 | 1.48× faster |
| nvarray | 1,024 elements | 241.0 | 162.5 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 139.4 | 93.8 | 1.49× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,958.0 | 1.49× faster |
| sinh | 1,024 elements | 3,496.0 | 2,344.4 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 287.5 | 1.49× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 9,083.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 547.9 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,333.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,614.0 | 1,075.2 | 1.50× faster |
| sin out | 512 elements | 1,770.9 | 1,179.1 | 1.50× faster |
| flip | 1,024 elements | 267.9 | 178.3 | 1.50× faster |
| atleast 1d | 1,024 elements | 160.0 | 106.3 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| sqrt out | 512 elements | 420.8 | 279.1 | 1.51× faster |
| flip | 3 elements | 269.4 | 178.5 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,758.4 | 2,479.1 | 1.52× faster |
| logical xor | 1,024 elements | 978.9 | 645.3 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,417.0 | 2,250.0 | 1.52× faster |
| sqrt | 1,024 elements | 597.6 | 393.2 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 520.5 | 1.52× faster |
| Array method: reshape | 3 elements | 144.3 | 94.6 | 1.53× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 679.2 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,312.5 | 1.54× faster |
| atleast 1d | 3 elements | 164.0 | 106.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,062.5 | 1,333.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,750.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 287.5 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 6,312.5 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 279.2 | 1.55× faster |
| prod | 1,024 elements | 2,111.0 | 1,357.5 | 1.56× faster |
| maximum | 1,024 elements | 498.2 | 320.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| repeat | 1,024 elements | 1,277.7 | 821.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 237.5 | 1.56× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,983.4 | 1.56× faster |
| arccos | 1,024 elements | 4,174.9 | 2,662.3 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 3,491.7 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 3,725.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 268.7 | 170.9 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 1,958.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.5 | 1,958.0 | 1.57× faster |
| minimum | 1,024 elements | 498.5 | 315.3 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 283.3 | 1.59× faster |
| arctan | 1,024 elements | 3,982.7 | 2,504.6 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,833.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 1,750.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 1,750.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 416.5 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| var | 1,024 elements | 5,125.4 | 3,188.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 1,834.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 541.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 558.3 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,892.3 | 1,168.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 1,875.0 | 1.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,375.0 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,087.5 | 1,279.2 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 354.2 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,834.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.5 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| empty | 1,024 elements | 146.3 | 89.2 | 1.64× faster |
| tan | 1,024 elements | 3,563.7 | 2,170.5 | 1.64× faster |
| multiply | 1,024 elements | 457.0 | 278.3 | 1.64× faster |
| isnan | 1,024 elements | 384.6 | 233.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 1,791.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 1,792.0 | 1.65× faster |
| var | 3 elements | 4,383.7 | 2,652.1 | 1.65× faster |
| subtract | 1,024 elements | 456.5 | 275.9 | 1.65× faster |
| add | 1,024 elements | 459.6 | 277.3 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 408.4 | 1.66× faster |
| isinf | 1,024 elements | 388.8 | 233.5 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,750.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 500.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| power | 3 elements | 277.4 | 166.3 | 1.67× faster |
| pow | 3 elements | 277.7 | 166.2 | 1.67× faster |
| iterable | 3 elements | 99.0 | 59.2 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 383.4 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 641.7 | 383.3 | 1.67× faster |
| square | 3 elements | 231.2 | 138.1 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,970.9 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.5 | 2,708.0 | 1.68× faster |
| iterable | 1,024 elements | 99.4 | 59.2 | 1.68× faster |
| array | 3 elements | 225.0 | 134.0 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 520.5 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,154.2 | 1,279.2 | 1.68× faster |
| integer mod | 1,024 elements, int64 | 1,833.8 | 1,088.9 | 1.68× faster |
| square | 1,024 elements | 398.5 | 236.5 | 1.68× faster |
| frombuffer | 1,024 elements | 157.3 | 93.1 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,750.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 340.6 | 201.4 | 1.69× faster |
| frombuffer | 3 elements | 157.1 | 92.7 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 416.0 | 1.70× faster |
| integer remainder | 1,024 elements, int64 | 1,833.0 | 1,076.4 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.1 | 383.3 | 1.71× faster |
| Array method: copy | 1,024 elements | 340.6 | 199.4 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,833.0 | 6,333.0 | 1.71× faster |
| empty | 3 elements | 119.8 | 70.0 | 1.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,854.5 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.0 | 1.72× faster |
| log1p | 1,024 elements | 4,582.7 | 2,663.8 | 1.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 7,667.0 | 1.72× faster |
| ndim | 3 elements | 120.8 | 70.0 | 1.73× faster |
| sin out | 8 elements | 266.7 | 154.1 | 1.73× faster |
| nvarray | 3 elements | 129.3 | 74.5 | 1.74× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 479.5 | 1.74× faster |
| zeros | 3 elements | 128.4 | 73.8 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 167.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 729.1 | 416.7 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| around.decimals | 1,024 elements | 1,916.5 | 1,094.2 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 166.0 | 1.75× faster |
| trunc | 1,024 elements | 407.9 | 232.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.5 | 2,583.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 166.0 | 1.76× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 225.0 | 1.76× faster |
| trunc | 3 elements | 236.0 | 134.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,625.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.5 | 6,292.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 187.5 | 1.77× faster |
| round.decimals | 1,024 elements | 1,925.8 | 1,089.6 | 1.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,847.9 | 1,044.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,970.8 | 5,625.0 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 812.5 | 458.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,089.8 | 1,740.6 | 1.78× faster |
| fromiter | 3 elements | 355.8 | 200.2 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 362.5 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,687.5 | 17,129.1 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 300.0 | 1.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 647.9 | 360.5 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,248.0 | 693.8 | 1.80× faster |
| Array method: flatten | 3 elements | 174.9 | 97.2 | 1.80× faster |
| where(condition): 1d | 8 elements | 262.5 | 145.8 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 256.2 | 141.7 | 1.81× faster |
| Output reuse: isnan | 512 × 3, float64 | 414.6 | 229.2 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.3 | 156.3 | 1.81× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 459.0 | 1.82× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 229.2 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| logical not | 1,024 elements | 639.1 | 350.4 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,187.5 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.8 | 408.3 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,208.0 | 1.83× faster |
| linalg.norm | 1,024 elements | 826.7 | 451.8 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,275.0 | 17,091.7 | 1.83× faster |
| Array method: copy | 3 elements | 170.1 | 92.9 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 5,729.5 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 5,687.5 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 189.5 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| fmax | 1,024 elements | 495.6 | 267.3 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 5,458.0 | 1.86× faster |
| isfinite | 1,024 elements | 378.3 | 203.5 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 248.0 | 133.4 | 1.86× faster |
| sqrt out | 8 elements | 247.9 | 133.3 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| arange | 1,024 elements | 427.7 | 228.6 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.9 | 825.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,333.0 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 437.5 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.2 | 135.4 | 1.88× faster |
| fmin | 1,024 elements | 505.8 | 269.4 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.0 | 5,375.0 | 1.88× faster |
| diagonal | 1 × 3 | 400.6 | 213.1 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| diagonal | 32 × 32 | 402.1 | 212.9 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 416.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.5 | 1.90× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 131.2 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 468.7 | 245.8 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| fmin.different | 1,024 elements | 481.0 | 251.9 | 1.91× faster |
| floor | 1,024 elements | 405.8 | 212.3 | 1.91× faster |
| rint | 1,024 elements | 398.1 | 208.1 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 245.9 | 1.91× faster |
| integer add | 1,024 elements, int64 | 448.8 | 234.3 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 245.8 | 1.92× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 312.5 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 158.3 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,687.5 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.5 | 1.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 529.1 | 1.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 752.0 | 389.6 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,812.5 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 308.4 | 1.93× faster |
| subtract | 3 elements | 258.4 | 133.7 | 1.93× faster |
| mod | 3 elements | 274.9 | 141.9 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 323.0 | 166.7 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 449.0 | 231.5 | 1.94× faster |
| ceil | 1,024 elements | 412.8 | 212.8 | 1.94× faster |
| size | 1,024 elements | 144.4 | 74.4 | 1.94× faster |
| remainder | 3 elements | 276.0 | 141.9 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.5 | 6,083.0 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 156.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.7 | 433.5 | 1.95× faster |
| bitwise and | 1,024 elements | 449.5 | 230.7 | 1.95× faster |
| atleast 2d | 3 elements | 302.5 | 155.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| empty like | 3 elements | 179.0 | 91.7 | 1.95× faster |
| multiply | 3 elements | 260.1 | 133.2 | 1.95× faster |
| atleast 2d | 1,024 elements | 304.0 | 155.4 | 1.96× faster |
| bincount | 3 elements | 234.4 | 119.8 | 1.96× faster |
| size | 3 elements | 144.8 | 74.0 | 1.96× faster |
| add | 3 elements | 262.2 | 133.8 | 1.96× faster |
| bitwise or | 1,024 elements | 451.7 | 230.5 | 1.96× faster |
| bitwise xor | 1,024 elements | 451.8 | 230.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 1,792.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,656.2 | 17,129.2 | 1.96× faster |
| normalize | 1,024 elements | 1,470.2 | 747.1 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,500.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 1,500.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,791.5 | 1.98× faster |
| fabs | 3 elements | 230.4 | 116.5 | 1.98× faster |
| fmin | 3 elements | 260.6 | 131.7 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,042.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| arcsinh | 3 elements | 250.4 | 126.3 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,834.0 | 5,958.5 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,950.1 | 17,091.7 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 404.7 | 203.7 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 354.5 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,616.0 | 10,815.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,833.5 | 5,916.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.5 | 1,916.5 | 2.00× faster |
| copysign | 3 elements | 257.1 | 128.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,020.5 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 2,777.8 | 1,385.6 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| arcsin | 1,024 elements | 4,509.2 | 2,248.3 | 2.01× faster |
| negative | 1,024 elements | 411.3 | 204.5 | 2.01× faster |
| integer positive | 1,024 elements, int64 | 407.5 | 202.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 5,625.0 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,760.4 | 3,345.8 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 430.1 | 212.7 | 2.02× faster |
| integer equal | 1,024 elements, int64 | 429.9 | 212.6 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,812.5 | 5,833.0 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.4 | 227.1 | 2.03× faster |
| fmax | 3 elements | 260.6 | 128.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 1,458.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.5 | 5,645.5 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.8 | 133.4 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,244.3 | 1,105.1 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,979.5 | 1,958.0 | 2.03× faster |
| integer less | 1,024 elements, int64 | 432.2 | 212.6 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.6 | 228.0 | 2.04× faster |
| integer divmod | 1,024 elements, int64 | 2,227.2 | 1,092.9 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,083.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 465.6 | 228.1 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 1,479.5 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,229.1 | 1,091.7 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 725.2 | 355.1 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.9 | 227.6 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,958.0 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 434.9 | 212.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 1,875.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,611.7 | 788.3 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,750.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,354.5 | 5,541.5 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,620.8 | 791.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,167.0 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 409.2 | 199.3 | 2.05× faster |
| integer greater equal | 1,024 elements, int64 | 436.1 | 212.3 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| integer absolute | 1,024 elements, int64 | 408.3 | 198.5 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 279.2 | 2.06× faster |
| arcsin | 3 elements | 239.6 | 116.2 | 2.06× faster |
| operator.xor | 1,024 elements | 468.4 | 227.1 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,521.0 | 5,583.0 | 2.06× faster |
| copy | 1,024 elements | 447.9 | 216.7 | 2.07× faster |
| arange | 3 elements | 258.8 | 125.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 2,292.0 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 441.5 | 212.8 | 2.07× faster |
| degrees | 3 elements | 229.9 | 110.8 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,667.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 1,041.0 | 2.08× faster |
| Array method: min | 1,024 elements | 473.0 | 227.1 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,687.5 | 2,250.0 | 2.08× faster |
| pow | 1,024 elements | 7,682.6 | 3,686.6 | 2.08× faster |
| power | 1,024 elements | 7,684.6 | 3,686.9 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| log2 | 3 elements | 239.4 | 114.6 | 2.09× faster |
| rad2deg | 3 elements | 231.3 | 110.7 | 2.09× faster |
| absolute | 1,024 elements | 412.4 | 196.8 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 166.7 | 2.10× faster |
| abs | 1,024 elements | 418.0 | 199.0 | 2.10× faster |
| logical xor | 3 elements | 260.1 | 123.8 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,645.5 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.7 | 352.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,583.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.9 | 109.1 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 4,270.5 | 2.11× faster |
| 3D vector subtraction | pre-existing rows | 273.0 | 129.5 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 445.8 | 211.4 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| integer operator.equal | 1,024 elements, int64 | 446.2 | 211.3 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,750.0 | 2.12× faster |
| floor divide | 3 elements | 269.4 | 127.1 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 1,042.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,542.0 | 2.12× faster |
| radians | 3 elements | 230.7 | 108.8 | 2.12× faster |
| deg2rad | 3 elements | 230.3 | 108.6 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 334.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 334.0 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,193.7 | 1,975.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,125.0 | 4,292.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,845.8 | 7,922.9 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 413.8 | 194.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| signbit | 1,024 elements | 366.0 | 171.5 | 2.13× faster |
| Array method: astype | 3 elements | 213.9 | 100.2 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.9 | 211.2 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,583.0 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 272.1 | 127.3 | 2.14× faster |
| where(condition): 2d | 512 × 2 | 4,431.3 | 2,072.9 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.5 | 4,083.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,333.5 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,625.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,729.5 | 2,208.5 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.0 | 211.3 | 2.14× faster |
| rint | 3 elements | 230.2 | 107.3 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.5 | 5,333.0 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 454.0 | 211.3 | 2.15× faster |
| logical or | 3 elements | 265.2 | 123.3 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,802.1 | 837.5 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 4,062.5 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 812.5 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,334.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,562.5 | 2.16× faster |
| log1p | 3 elements | 240.6 | 111.5 | 2.16× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.0 | 128.8 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.5 | 4,375.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 5,291.0 | 2.17× faster |
| 3D vector addition | pre-existing rows | 278.6 | 128.4 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.9 | 191.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.5 | 959.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 4,334.0 | 2.17× faster |
| invert | 1,024 elements | 408.0 | 187.7 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.9 | 211.5 | 2.17× faster |
| 2D vector addition | pre-existing rows | 276.8 | 127.2 | 2.18× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.5 | 127.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,604.5 | 2.18× faster |
| bitwise invert | 1,024 elements | 410.8 | 188.2 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| sign | 1,024 elements | 977.8 | 447.6 | 2.18× faster |
| bitwise not | 1,024 elements | 410.7 | 187.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,334.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,333.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 5,270.5 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 208.5 | 2.20× faster |
| log10 | 3 elements | 238.1 | 108.1 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 423.8 | 192.3 | 2.20× faster |
| arctan | 3 elements | 240.8 | 109.2 | 2.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| sinh | 3 elements | 239.0 | 108.3 | 2.21× faster |
| log | 3 elements | 233.1 | 105.6 | 2.21× faster |
| fmin.different | 3 elements | 242.7 | 109.4 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 201.5 | 90.6 | 2.22× faster |
| expm1 | 3 elements | 239.2 | 107.5 | 2.23× faster |
| exp | 3 elements | 236.0 | 106.0 | 2.23× faster |
| unique | 1,024 elements | 13,605.4 | 6,100.9 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 354.5 | 2.23× faster |
| Array method: max | 1,024 elements | 472.2 | 211.5 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 354.5 | 2.23× faster |
| true divide | 3 elements | 253.4 | 113.3 | 2.24× faster |
| divide | 3 elements | 253.6 | 113.3 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.6 | 127.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| random.rand | 1,024 elements | 3,791.0 | 1,686.9 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,312.5 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.8 | 441.7 | 2.25× faster |
| Array method: all | 1,024 elements | 1,058.0 | 468.8 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,918.7 | 8,808.4 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,931.3 | 5,708.3 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,270.5 | 1,000.0 | 2.27× faster |
| shape | 3 elements | 135.0 | 59.4 | 2.27× faster |
| shape | 1,024 elements | 135.0 | 59.4 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| empty like | 1,024 elements | 206.9 | 90.6 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| logical and | 1,024 elements | 1,066.2 | 466.4 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 291.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 1,000.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.5 | 916.7 | 2.30× faster |
| signbit | 3 elements | 226.2 | 98.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,208.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,208.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,041.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 1,166.5 | 2.32× faster |
| squared distance | 1,024 elements | 974.6 | 419.5 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 420.7 | 181.0 | 2.32× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,106.2 | 3,487.5 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,583.6 | 680.6 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,591.6 | 680.5 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,066.7 | 5,577.1 | 2.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,095.8 | 5,585.4 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,408.3 | 5,716.7 | 2.35× faster |
| isnan | 3 elements | 233.1 | 99.2 | 2.35× faster |
| isinf | 3 elements | 233.1 | 99.0 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,987.5 | 5,504.1 | 2.36× faster |
| vstack | 1,024 elements | 1,472.5 | 623.7 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| isfinite | 3 elements | 234.0 | 99.0 | 2.36× faster |
| operator.divmod | 3 elements | 609.8 | 257.6 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.5 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,791.0 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,594.8 | 671.7 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 166.7 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 281.0 | 118.1 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,750.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,750.0 | 2.38× faster |
| arctan2 | 3 elements | 267.9 | 112.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,625.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.5 | 1,917.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,125.0 | 3,792.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,000.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,166.5 | 3,792.0 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,381.2 | 570.9 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.8 | 183.4 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,481.3 | 5,570.8 | 2.42× faster |
| maximum | 3 elements | 262.1 | 108.3 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,250.0 | 2.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.2 | 166.6 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 292.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,577.1 | 5,591.6 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,812.5 | 3,625.0 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.4 | 425.0 | 2.43× faster |
| minimum | 3 elements | 261.9 | 107.7 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 245.8 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,477.1 | 5,506.3 | 2.45× faster |
| integer divmod | 3 elements, int64 | 602.3 | 246.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 229.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Arguments: interp period | 512 elements | 9,287.5 | 3,783.3 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 593.8 | 241.7 | 2.46× faster |
| integer power | 3 elements, int64 | 256.7 | 104.4 | 2.46× faster |
| integer pow | 3 elements, int64 | 256.6 | 104.3 | 2.46× faster |
| arccos | 3 elements | 236.8 | 96.2 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 250.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| count nonzero | 3 elements | 168.3 | 67.9 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,042.0 | 2.48× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 164.6 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,209.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,041.0 | 2.48× faster |
| tan | 3 elements | 236.8 | 95.4 | 2.48× faster |
| unravel index | 3 elements | 466.9 | 188.1 | 2.48× faster |
| transpose | 1 × 3 | 237.9 | 95.8 | 2.48× faster |
| transpose | 16 × 64 | 237.9 | 95.8 | 2.48× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.3 | 516.7 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.3 | 364.5 | 2.49× faster |
| column stack | 1,024 elements | 1,834.0 | 734.8 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| cos | 3 elements | 238.3 | 95.3 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| sin | 3 elements | 236.3 | 94.4 | 2.50× faster |
| floor | 3 elements | 234.0 | 93.4 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,375.0 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 255.5 | 101.5 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,042.0 | 2.52× faster |
| integer negative | 3 elements, int64 | 228.7 | 90.7 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,834.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.5 | 875.0 | 2.52× faster |
| integer positive | 3 elements, int64 | 230.5 | 91.3 | 2.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 968.8 | 383.4 | 2.53× faster |
| ceil | 3 elements | 234.6 | 92.7 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,020.5 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,020.5 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,020.5 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 383.3 | 2.53× faster |
| unique: return counts | 512 elements | 7,547.9 | 2,979.2 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 257.0 | 101.4 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,167.0 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 579.2 | 2.54× faster |
| logical and | 3 elements | 264.5 | 104.1 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,645.5 | 1,041.0 | 2.54× faster |
| integer less | 3 elements, int64 | 256.4 | 100.7 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,843.7 | 2,687.5 | 2.55× faster |
| nonzero | 3 elements | 335.0 | 131.5 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 875.0 | 2.55× faster |
| integer multiply | 3 elements, int64 | 255.8 | 100.4 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 875.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| integer not equal | 3 elements, int64 | 257.4 | 100.6 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.5 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| integer less equal | 3 elements, int64 | 257.8 | 100.6 | 2.56× faster |
| integer add | 3 elements, int64 | 255.3 | 99.6 | 2.56× faster |
| 3D vector component-wise division | pre-existing rows | 268.1 | 104.5 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer remainder | 3 elements, int64 | 255.9 | 99.6 | 2.57× faster |
| positive | 3 elements | 234.7 | 91.3 | 2.57× faster |
| integer equal | 3 elements, int64 | 257.7 | 100.2 | 2.57× faster |
| integer mod | 3 elements, int64 | 256.3 | 99.6 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| left shift | 3 elements | 257.5 | 99.9 | 2.58× faster |
| sign | 3 elements | 237.2 | 92.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,085.4 | 420.9 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| integer greater | 3 elements, int64 | 258.8 | 100.2 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,666.0 | 5,291.0 | 2.58× faster |
| hypot | 3 elements | 260.1 | 100.6 | 2.59× faster |
| integer subtract | 3 elements, int64 | 254.2 | 98.2 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| bitwise or | 3 elements | 258.4 | 99.3 | 2.60× faster |
| bitwise and | 3 elements | 258.4 | 99.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| bincount | 1,024 elements | 1,550.0 | 594.8 | 2.61× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 95.9 | 2.61× faster |
| bitwise xor | 3 elements | 258.3 | 99.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 156.2 | 2.61× faster |
| result type | 3 elements | 134.5 | 51.4 | 2.62× faster |
| result type | 1,024 elements | 134.5 | 51.4 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 875.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 1,208.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.5 | 2.62× faster |
| right shift | 3 elements | 259.8 | 99.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,729.0 | 5,229.5 | 2.63× faster |
| searchsorted | 1,024 elements | 7,965.2 | 3,033.3 | 2.63× faster |
| equal | 3 elements | 265.3 | 100.9 | 2.63× faster |
| bitwise not | 3 elements | 237.5 | 90.3 | 2.63× faster |
| invert | 3 elements | 238.3 | 90.5 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 266.1 | 101.0 | 2.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| less | 3 elements | 265.6 | 100.8 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,333.0 | 2.64× faster |
| bitwise invert | 3 elements | 237.5 | 89.9 | 2.64× faster |
| logical not | 3 elements | 235.2 | 89.0 | 2.64× faster |
| greater equal | 3 elements | 265.6 | 100.5 | 2.64× faster |
| not equal | 3 elements | 265.8 | 100.5 | 2.64× faster |
| count nonzero | 1,024 elements | 512.1 | 193.5 | 2.65× faster |
| less equal | 3 elements | 266.1 | 100.5 | 2.65× faster |
| isscalar | 3 elements | 471.7 | 178.1 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,231.2 | 1,975.0 | 2.65× faster |
| integer absolute | 3 elements, int64 | 236.9 | 89.4 | 2.65× faster |
| integer abs | 3 elements, int64 | 236.4 | 89.2 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,375.0 | 5,042.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,334.0 | 5,020.5 | 2.66× faster |
| unravel index | 1,024 elements | 1,882.7 | 708.8 | 2.66× faster |
| greater | 3 elements | 265.9 | 100.1 | 2.66× faster |
| isscalar | 1,024 elements | 468.8 | 176.2 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.5 | 1,750.0 | 2.67× faster |
| reshape | 1,024 elements | 404.0 | 151.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,354.0 | 5,000.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 792.0 | 2.68× faster |
| copysign | 1,024 elements | 702.9 | 261.7 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 333.0 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 268.7 | 99.7 | 2.70× faster |
| integer maximum | 3 elements, int64 | 256.5 | 95.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 2,250.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,250.0 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.4 | 141.7 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,146.0 | 792.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,583.0 | 5,000.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.5 | 1,042.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| integer minimum | 3 elements, int64 | 256.9 | 94.3 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,625.0 | 5,000.0 | 2.72× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.0 | 137.5 | 2.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,084.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 791.7 | 289.6 | 2.73× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 3,200.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 791.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,333.0 | 2.74× faster |
| Array method: sum | 1,024 elements | 575.1 | 209.2 | 2.75× faster |
| column stack | 3 elements | 1,051.5 | 382.3 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,771.0 | 4,270.5 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 341.6 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,841.7 | 666.7 | 2.76× faster |
| abs | 3 elements | 235.2 | 85.1 | 2.76× faster |
| integer operator.not equal | 3 elements, int64 | 273.4 | 98.8 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,167.0 | 2.77× faster |
| integer operator.less | 3 elements, int64 | 273.8 | 98.8 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.0 | 4,854.5 | 2.77× faster |
| negative | 3 elements | 235.7 | 85.0 | 2.77× faster |
| integer operator.greater equal | 3 elements, int64 | 274.9 | 99.1 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| integer operator.equal | 3 elements, int64 | 273.5 | 98.5 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 240.2 | 86.5 | 2.78× faster |
| sqrt | 3 elements | 229.1 | 82.5 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 616.6 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.3 | 614.5 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 959.0 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 274.0 | 98.5 | 2.78× faster |
| diag | 32 elements | 920.4 | 330.8 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.5 | 4,791.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 291.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 792.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 266.6 | 95.6 | 2.79× faster |
| vstack | 3 elements | 1,130.6 | 405.2 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.5 | 4,770.5 | 2.79× faster |
| integer operator.greater | 3 elements, int64 | 274.8 | 98.4 | 2.79× faster |
| Array method: min | 3 elements | 380.1 | 136.1 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 234.4 | 83.8 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 312.5 | 2.80× faster |
| absolute | 3 elements | 237.3 | 84.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,814.1 | 647.2 | 2.80× faster |
| round.decimals | 3 elements | 1,419.4 | 506.2 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,813.4 | 646.2 | 2.81× faster |
| integer operator.negative | 3 elements, int64 | 238.7 | 84.9 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 791.5 | 2.82× faster |
| operator.floordiv | 3 elements | 275.6 | 97.8 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 238.7 | 84.7 | 2.82× faster |
| bool | scalar 3 | 157.7 | 55.8 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,083.5 | 4,625.0 | 2.83× faster |
| diff | 1,024 elements | 1,322.3 | 467.3 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,541.5 | 1,250.0 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,635.5 | 577.1 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,146.0 | 4,625.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 791.0 | 2.84× faster |
| bool | scalar 1,024 | 157.7 | 55.4 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 979.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| around.decimals | 3 elements | 1,396.5 | 489.4 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| operator.right shift | 3 elements | 271.7 | 95.0 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.2 | 95.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.5 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 993.8 | 345.8 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 833.0 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 333.0 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.9 | 137.5 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.1 | 487.5 | 2.88× faster |
| integer operator.subtract | 3 elements, int64 | 270.0 | 93.7 | 2.88× faster |
| stack | 1,024 elements | 1,566.3 | 543.3 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.4 | 633.1 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 246.6 | 85.3 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 792.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| operator.left shift | 3 elements | 274.3 | 94.7 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.5 | 94.4 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 833.5 | 2.90× faster |
| integer operator.multiply | 3 elements, int64 | 273.8 | 94.4 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 248.5 | 85.6 | 2.90× faster |
| integer operator.add | 3 elements, int64 | 273.2 | 94.1 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| matmul | 1,024 elements | 661.9 | 227.4 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| operator.xor | 3 elements | 276.7 | 94.8 | 2.92× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,145.5 | 3,125.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 139.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 245.8 | 83.8 | 2.93× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.5 | 3,125.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,333.0 | 4,542.0 | 2.94× faster |
| distance | 1,024 elements | 1,304.2 | 444.2 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,500.0 | 510.4 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,542.0 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 1,170.8 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,187.5 | 2.95× faster |
| random.uniform | 1,024 elements | 5,109.0 | 1,724.8 | 2.96× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 941.7 | 316.7 | 2.97× faster |
| dot | 1,024 elements | 505.0 | 169.7 | 2.98× faster |
| fliplr | 3 elements | 229.2 | 76.9 | 2.98× faster |
| fliplr | 1,024 elements | 229.2 | 76.9 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 250.0 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,491.7 | 500.0 | 2.98× faster |
| Output reuse: less | 8 × 3, float64 | 410.4 | 137.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,062.5 | 4,375.0 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 246.7 | 82.6 | 2.99× faster |
| take | 1,024 elements | 2,907.7 | 970.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.5 | 3.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 345.9 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,062.5 | 4,354.5 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 625.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| array | 1,024 elements | 20,036.9 | 6,672.5 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| Array method: astype | 1,024 elements | 653.3 | 217.1 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,821.8 | 1,598.3 | 3.02× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.3 | 316.7 | 3.03× faster |
| reshape | 3 elements | 417.5 | 137.9 | 3.03× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.2 | 82.3 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.8 | 1,556.2 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,025.0 | 3,954.2 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,270.5 | 3.05× faster |
| linalg.det | 32 × 32 | 4,868.9 | 1,598.8 | 3.05× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 218.7 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,806.3 | 591.7 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 412.5 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 689.5 | 225.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,125.0 | 3.07× faster |
| variable-count repeat | 8 elements, int64, reversed | 895.5 | 292.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 500.0 | 3.08× faster |
| Arguments: unique equal nan | 512 elements | 7,489.6 | 2,429.2 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 834.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 1,042.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 625.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,662.5 | 535.5 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,167.0 | 3.11× faster |
| flatnonzero | 3 elements | 580.8 | 186.5 | 3.11× faster |
| Array method: max | 3 elements | 379.0 | 121.5 | 3.12× faster |
| diag | 3 elements | 667.9 | 214.0 | 3.12× faster |
| broadcast arrays | 1,024 elements | 761.0 | 243.8 | 3.12× faster |
| sort | 3 elements, non-monotonic | 520.2 | 166.5 | 3.12× faster |
| array equiv | 3 elements | 923.1 | 294.6 | 3.13× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| Array method: prod | 3 elements | 429.6 | 136.9 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| broadcast arrays | 3 elements | 767.1 | 243.8 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 309.6 | 98.3 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,220.9 | 1,975.0 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| not equal | 1,024 elements | 675.5 | 213.3 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,154.2 | 679.1 | 3.17× faster |
| less equal | 1,024 elements | 674.8 | 212.7 | 3.17× faster |
| equal | 1,024 elements | 675.0 | 212.7 | 3.17× faster |
| less | 1,024 elements | 674.2 | 212.4 | 3.17× faster |
| greater | 1,024 elements | 676.5 | 213.1 | 3.17× faster |
| eye | 32 × 32 | 976.5 | 307.3 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,167.0 | 3.18× faster |
| inner | 1,024 elements | 612.7 | 192.7 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| positive | 1,024 elements | 634.2 | 199.2 | 3.18× faster |
| greater equal | 1,024 elements | 676.6 | 212.5 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 956.2 | 300.0 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,687.5 | 529.2 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,104.2 | 345.8 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 989.6 | 308.4 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.5 | 695.8 | 3.21× faster |
| random.rand | 3 elements | 358.5 | 111.5 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 959.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 316.5 | 98.3 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,154.2 | 666.6 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.1 | 1,016.7 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,896.0 | 583.0 | 3.25× faster |
| squared length | 1,024 elements | 521.0 | 160.2 | 3.25× faster |
| 3D vector negation | pre-existing rows | 249.9 | 76.8 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.5 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 959.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 562.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.0 | 166.0 | 3.26× faster |
| hstack | 1,024 elements | 1,151.3 | 353.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 370.8 | 3.27× faster |
| cumprod | 1,024 elements | 4,471.3 | 1,365.8 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| 2D vector negation | pre-existing rows | 250.3 | 76.2 | 3.28× faster |
| moveaxis | 16 × 64 | 1,561.5 | 475.2 | 3.29× faster |
| moveaxis | 1 × 3 | 1,558.5 | 474.2 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 1,000.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| array equiv | 1,024 elements | 1,380.2 | 417.9 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 3,000.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,562.5 | 3.31× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,672.9 | 808.3 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,125.4 | 4,262.2 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,042.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.5 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| variable-count repeat | 8 elements, int64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 562.5 | 3.33× faster |
| all | 1,024 elements | 1,454.0 | 436.1 | 3.33× faster |
| ix  | 1,024 elements | 1,298.0 | 388.8 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 959.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 958.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| array equal | 3 elements | 762.5 | 226.9 | 3.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,695.9 | 1,395.8 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,137.5 | 337.5 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 542.0 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 1,084.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 542.0 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 347.9 | 3.39× faster |
| int64 | scalar 3 | 185.2 | 54.6 | 3.39× faster |
| operator.matmul | 1,024 elements | 654.8 | 192.7 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 1,042.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 625.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| rollaxis | 16 × 64 | 387.7 | 114.0 | 3.40× faster |
| int64 | scalar 1,024 | 184.4 | 54.2 | 3.40× faster |
| intp | scalar 3 | 185.8 | 54.6 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,533.3 | 3.40× faster |
| rollaxis | 1 × 3 | 389.0 | 114.2 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 542.0 | 3.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.1 | 643.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 541.0 | 3.43× faster |
| intp | scalar 1,024 | 185.8 | 54.2 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 291.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.5 | 1,791.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,687.5 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,000.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.8 | 275.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,792.0 | 3.44× faster |
| trace | 32 × 32 | 694.6 | 201.7 | 3.44× faster |
| full | 1,024 elements | 637.3 | 184.6 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| logical or | 1,024 elements | 1,066.8 | 306.6 | 3.48× faster |
| ix  | 3 elements | 1,303.7 | 374.6 | 3.48× faster |
| diff | 3 elements | 1,128.5 | 323.7 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,645.5 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 612.5 | 175.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| eye | 2 × 2 | 680.2 | 193.8 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.0 | 1,625.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,229.0 | 1,770.5 | 3.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 958.0 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 425.2 | 120.3 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 542.0 | 3.54× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 266.7 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,584.0 | 3.58× faster |
| where | 1,024 elements | 1,039.6 | 290.4 | 3.58× faster |
| divmod | 3 elements | 604.7 | 168.8 | 3.58× faster |
| Array method: any | 3 elements | 713.1 | 199.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 1,416.5 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 275.0 | 3.61× faster |
| Output reuse: greater equal | 512 × 3, float64 | 962.5 | 266.7 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,166.5 | 1,708.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,718.8 | 1,304.2 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 437.5 | 3.62× faster |
| full like | 1,024 elements | 735.0 | 203.1 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 437.5 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,141.7 | 1,970.9 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.5 | 1,709.0 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,175.0 | 1,973.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,500.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,917.0 | 1,625.0 | 3.64× faster |
| array equal | 1,024 elements | 1,227.9 | 336.9 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,985.4 | 6,568.8 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,208.0 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,525.0 | 416.7 | 3.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,120.8 | 6,581.2 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 241.6 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,834.0 | 1,583.0 | 3.69× faster |
| trace | 1 × 3 | 686.5 | 186.2 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,770.5 | 3.70× faster |
| Output reuse: amax | 512 × 3, float64 | 6,666.6 | 1,804.1 | 3.70× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 260.4 | 3.70× faster |
| meshgrid | two 32-element vectors | 6,249.2 | 1,689.4 | 3.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 750.0 | 3.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,687.5 | 2,333.5 | 3.72× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,520.5 | 1,750.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,435.5 | 6,550.0 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,683.3 | 450.0 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,527.1 | 6,550.0 | 3.74× faster |
| identity | 32 × 32 | 1,204.2 | 320.8 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,037.5 | 1,870.8 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,437.5 | 3.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 1,000.0 | 3.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,208.0 | 2,959.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.5 | 3.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,292.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,541.5 | 1,458.0 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 216.7 | 3.81× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 825.0 | 216.7 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,521.0 | 1,708.5 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,122.9 | 6,579.2 | 3.82× faster |
| take | 3 elements | 596.5 | 156.0 | 3.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.0 | 1,000.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,464.6 | 1,420.8 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 979.5 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,877.0 | 487.5 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,460.5 | 1,416.7 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,233.3 | 6,539.6 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,827.1 | 991.6 | 3.86× faster |
| round | 1,024 elements | 778.4 | 201.4 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,688.0 | 1,729.5 | 3.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 958.0 | 3.87× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,197.9 | 825.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,389.5 | 6,548.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 333.0 | 3.88× faster |
| ones | 1,024 elements | 709.4 | 182.8 | 3.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 1,041.0 | 3.88× faster |
| isneginf | 1,024 elements | 1,135.0 | 292.3 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 959.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,167.0 | 1,584.0 | 3.89× faster |
| around | 1,024 elements | 774.0 | 198.7 | 3.90× faster |
| stack | 3 elements | 1,234.6 | 316.9 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,896.0 | 1,000.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,564.6 | 6,548.0 | 3.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 781.2 | 200.0 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,210.5 | 820.8 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.1 | 132.4 | 3.91× faster |
| expand dims | 1,024 elements | 908.5 | 231.5 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,570.8 | 400.0 | 3.93× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 200.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,583.0 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.3 | 132.4 | 3.95× faster |
| expand dims | 3 elements | 912.7 | 230.8 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 958.5 | 3.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 958.0 | 3.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 1,042.0 | 3.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.7 | 114.0 | 3.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.6 | 132.3 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.5 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 459.0 | 3.99× faster |
| ravel multi index | 3 elements | 603.3 | 151.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 333.0 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.8 | 126.1 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,854.0 | 1,458.0 | 4.02× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.2 | 275.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 160.4 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.5 | 1,542.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,542.0 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.5 | 133.9 | 4.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,837.5 | 700.0 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.9 | 127.8 | 4.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 1,000.0 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,417.0 | 4.09× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| integer divide | 3 elements, int64 | 530.5 | 128.0 | 4.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 400.0 | 4.16× faster |
| argmax | 1,024 elements | 1,293.3 | 311.0 | 4.16× faster |
| broadcast shapes | 3 elements | 775.6 | 186.5 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 541.0 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,291.5 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.6 | 400.0 | 4.17× faster |
| broadcast shapes | 1,024 elements | 779.2 | 186.5 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 458.5 | 4.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 275.0 | 4.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,378.8 | 1,044.8 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.7 | 126.6 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.0 | 130.4 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Arguments: take clip | 512 × 3, float64 | 4,445.9 | 1,058.3 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.8 | 183.4 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.5 | 130.4 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.0 | 124.4 | 4.21× faster |
| integer true divide | 3 elements, int64 | 539.5 | 128.0 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.2 | 121.7 | 4.22× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.2 | 124.3 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,852.9 | 4,687.9 | 4.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,891.7 | 918.8 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,047.9 | 483.3 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,131.2 | 266.7 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 795.8 | 187.5 | 4.24× faster |
| Array method: mean | 1,024 elements | 1,348.8 | 317.7 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 333.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,291.5 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.1 | 493.7 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.8 | 127.5 | 4.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.2 | 329.2 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 312.5 | 4.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 312.5 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| interp.unordered | 3 elements | 497.1 | 116.3 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.0 | 128.1 | 4.28× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.1 | 128.1 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| identity | 2 × 2 | 904.6 | 211.2 | 4.28× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 334.0 | 4.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.0 | 124.7 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| Array method: sum | 3 elements | 382.8 | 88.6 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 1,000.0 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.0 | 4,615.8 | 4.36× faster |
| array split | 1,024 elements | 3,495.8 | 801.2 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| interp | 3 elements | 494.8 | 113.1 | 4.37× faster |
| ptp | 1,024 elements | 1,501.9 | 343.1 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,084.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 312.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 917.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.5 | 292.0 | 4.42× faster |
| integer operator.true divide | 3 elements, int64 | 538.4 | 121.7 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,187.5 | 945.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,056.3 | 462.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,604.0 | 584.0 | 4.46× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 616.7 | 137.5 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 958.0 | 4.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 958.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,966.6 | 1,095.8 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 625.0 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 625.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| split | 1,024 elements | 3,871.3 | 853.1 | 4.54× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 459.0 | 4.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.5 | 1,041.0 | 4.54× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 2,104.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 562.5 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 375.0 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,041.5 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,381.9 | 301.9 | 4.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 2,145.5 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,116.7 | 679.2 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 417.0 | 4.60× faster |
| array split | 3 elements | 3,036.3 | 660.2 | 4.60× faster |
| broadcast to | 3 elements | 1,385.2 | 300.8 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 416.0 | 4.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 167.0 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.7 | 98.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,137.5 | 462.5 | 4.62× faster |
| full | 3 elements | 472.9 | 102.3 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.0 | 562.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,059.2 | 444.4 | 4.63× faster |
| meshgrid | two 3-element vectors | 5,700.0 | 1,229.2 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 456.1 | 98.3 | 4.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,227.1 | 479.1 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 456.0 | 97.6 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,402.1 | 300.0 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,554.2 | 545.8 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 958.0 | 4.70× faster |
| where | 3 elements | 519.1 | 110.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| ones like | 1,024 elements | 858.5 | 182.3 | 4.71× faster |
| split | 3 elements | 3,367.7 | 714.6 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.6 | 96.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 167.0 | 4.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,870.8 | 1,450.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 442.7 | 93.4 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 454.7 | 95.9 | 4.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.4 | 94.6 | 4.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,771.0 | 583.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| matmul | 3 elements | 516.5 | 108.4 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 625.0 | 4.77× faster |
| full like | 3 elements | 578.3 | 121.2 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 270.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 437.5 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,729.1 | 6,797.9 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,604.0 | 333.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.1 | 92.1 | 4.82× faster |
| zeros like | 1,024 elements | 800.2 | 165.7 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| amin | 1,024 elements | 918.1 | 189.4 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.6 | 1,002.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| flatnonzero | 1,024 elements | 2,630.8 | 540.8 | 4.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,562.5 | 320.8 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,031.2 | 6,741.6 | 4.90× faster |
| nonzero | 1,024 elements | 2,380.4 | 485.4 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.0 | 96.9 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.9 | 94.8 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 541.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 480.3 | 97.4 | 4.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 2,145.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.4 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.5 | 96.0 | 4.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 354.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,885.4 | 583.4 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 3D vector addition | existing row, tuple as left operand | 480.0 | 96.5 | 4.97× faster |
| 3D vector addition | existing row, tuple as right operand | 478.5 | 96.1 | 4.98× faster |
| std | 1,024 elements | 5,420.8 | 1,087.5 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.0 | 95.6 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 312.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| repeat | 3 elements | 564.6 | 112.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 469.1 | 93.7 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| zeros like: dtype=int | 512 elements | 837.5 | 166.7 | 5.02× faster |
| vecdot | 3 elements | 457.9 | 90.8 | 5.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 750.0 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,645.5 | 916.5 | 5.07× faster |
| sum | 1,024 elements | 1,064.1 | 209.9 | 5.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.5 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 458.0 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,723.0 | 5,833.3 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,252.1 | 441.6 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.9 | 179.1 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,146.0 | 417.0 | 5.15× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,854.1 | 554.2 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| rad2deg | 1,024 elements | 1,271.1 | 245.3 | 5.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,641.6 | 316.7 | 5.18× faster |
| 2D vector cross product | pre-existing rows | 303.0 | 58.4 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 496.1 | 95.5 | 5.19× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,191.7 | 229.2 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| amax | 1,024 elements | 917.5 | 176.1 | 5.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 337.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,584.0 | 875.0 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,312.5 | 5,783.3 | 5.24× faster |
| clip | 1,024 elements | 1,876.0 | 357.7 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,104.5 | 1,916.5 | 5.27× faster |
| degrees | 1,024 elements | 1,271.3 | 241.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,166.0 | 1,917.0 | 5.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.1 | 283.3 | 5.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 175.0 | 5.31× faster |
| Array method: all | 3 elements | 644.4 | 121.3 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.0 | 5.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,835.4 | 533.3 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 458.0 | 5.32× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,508.3 | 283.4 | 5.32× faster |
| zeros like: dtype=int | 8 elements | 710.4 | 133.3 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 125.0 | 5.34× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 133.3 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.3 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 459.0 | 5.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 270.5 | 5.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,593.8 | 1,031.2 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 291.0 | 5.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 750.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 834.0 | 5.45× faster |
| random.randint | 1,024 elements | 8,405.6 | 1,532.9 | 5.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 542.0 | 5.54× faster |
| deg2rad | 1,024 elements | 1,271.4 | 228.8 | 5.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 584.0 | 5.57× faster |
| Array method: any | 1,024 elements | 1,104.2 | 198.3 | 5.57× faster |
| interp.unordered | 1,024 elements | 51,983.1 | 9,335.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 459.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 625.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,645.6 | 650.2 | 5.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,418.7 | 431.3 | 5.61× faster |
| linspace: dtype=float64 | 512 samples | 3,037.5 | 541.6 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| zeros like: dtype=bool | 512 elements | 772.9 | 137.5 | 5.62× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.5 | 310.5 | 5.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,391.7 | 770.9 | 5.70× faster |
| radians | 1,024 elements | 1,270.7 | 222.9 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 437.5 | 5.71× faster |
| argmax | 3 elements | 612.1 | 106.9 | 5.73× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.3 | 162.5 | 5.74× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 812.5 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,395.5 | 417.0 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,154.2 | 5.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 917.0 | 5.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,416.0 | 417.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| fabs | 1,024 elements | 1,260.8 | 217.5 | 5.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 917.0 | 5.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.5 | 917.0 | 5.82× faster |
| argwhere | 1,024 elements | 3,760.4 | 643.8 | 5.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,810.4 | 1,335.4 | 5.85× faster |
| Output reuse: sum | 8 × 3, float64 | 1,172.9 | 200.0 | 5.86× faster |
| Array method: mean | 3 elements | 1,171.7 | 199.6 | 5.87× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,116.7 | 529.2 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| argmin | 3 elements | 613.8 | 104.0 | 5.90× faster |
| tile | 1,024 elements | 1,912.1 | 322.9 | 5.92× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 562.3 | 94.4 | 5.96× faster |
| in-place bitwise xor | 3 elements | 500.0 | 83.5 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,170.8 | 362.5 | 5.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 400.0 | 5.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 229.5 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.0 | 6.02× faster |
| unique: return index | 512 elements | 13,683.4 | 2,258.3 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.4 | 133.3 | 6.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,556.3 | 420.8 | 6.07× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,229.2 | 366.6 | 6.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,791.5 | 459.0 | 6.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.6 | 179.2 | 6.09× faster |
| operator.matmul | 3 elements | 507.5 | 83.3 | 6.09× faster |
| inner | 3 elements | 469.8 | 76.9 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| linspace: dtype=int64 | 512 samples | 3,798.0 | 616.7 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.2 | 262.5 | 6.21× faster |
| around | 3 elements | 610.4 | 98.1 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 458.0 | 6.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 229.5 | 6.26× faster |
| hstack | 3 elements | 845.9 | 135.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.5 | 6.27× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 183.3 | 6.27× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.2 | 6.33× faster |
| argsort | 3 elements, non-monotonic | 728.3 | 114.6 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 417.0 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.5 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| mean | 1,024 elements | 1,544.2 | 239.6 | 6.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 458.0 | 6.46× faster |
| 3D vector dot product | pre-existing rows | 363.2 | 56.1 | 6.47× faster |
| dot | 3 elements | 363.2 | 56.0 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 416.0 | 6.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,141.7 | 175.0 | 6.52× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 55.4 | 6.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.2 | 229.2 | 6.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,258.4 | 191.7 | 6.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 417.0 | 6.59× faster |
| unique: return index | 8 elements | 2,614.6 | 395.8 | 6.61× faster |
| diagflat | 32 elements | 2,519.0 | 380.4 | 6.62× faster |
| ones | 3 elements | 541.2 | 80.5 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 291.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,264.6 | 187.5 | 6.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 458.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 662.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.5 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,235.5 | 2,933.3 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 458.0 | 6.91× faster |
| 3D vector squared length | pre-existing rows | 381.4 | 54.9 | 6.95× faster |
| squared length | 3 elements | 381.1 | 54.8 | 6.95× faster |
| ones like | 3 elements | 692.7 | 99.6 | 6.95× faster |
| round | 3 elements | 601.2 | 86.4 | 6.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.5 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 380.2 | 54.3 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 416.5 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,618.1 | 1,362.5 | 7.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 459.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 459.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| linspace: dtype=int64 | 8 samples | 3,018.8 | 420.8 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| argmin | 1,024 elements | 1,293.1 | 179.6 | 7.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,745.9 | 1,754.2 | 7.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,470.8 | 337.5 | 7.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,383.3 | 1,687.5 | 7.34× faster |
| linspace: dtype=bool | 512 samples | 3,425.0 | 466.7 | 7.34× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,454.2 | 333.3 | 7.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,462.4 | 1,691.6 | 7.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,063.0 | 812.5 | 7.46× faster |
| allclose | 1,024 elements | 10,639.4 | 1,425.2 | 7.47× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,506.2 | 200.0 | 7.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 941.7 | 125.0 | 7.53× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,958.0 | 1,584.0 | 7.55× faster |
| isposinf | 1,024 elements | 1,452.9 | 191.9 | 7.57× faster |
| linspace: dtype=float64 | 8 samples | 2,593.8 | 341.7 | 7.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 416.0 | 7.61× faster |
| outer | 3 elements | 1,073.3 | 140.6 | 7.63× faster |
| cumsum | 3 elements | 831.9 | 108.3 | 7.68× faster |
| ptp | 3 elements | 1,300.0 | 168.5 | 7.72× faster |
| Arguments: interp period | 8 elements | 5,356.3 | 687.5 | 7.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,039.5 | 133.3 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,067.1 | 520.8 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,166.4 | 149.1 | 7.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,181.3 | 2,691.7 | 7.87× faster |
| zeros like | 3 elements | 633.9 | 80.5 | 7.87× faster |
| isneginf | 3 elements | 771.0 | 97.9 | 7.88× faster |
| random.uniform | 3 elements | 1,068.1 | 134.4 | 7.95× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.7 | 120.8 | 8.00× faster |
| outer | 1,024 elements | 8,437.9 | 1,050.4 | 8.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 375.0 | 8.05× faster |
| 3D vector squared distance | pre-existing rows | 624.2 | 77.2 | 8.09× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,148.0 | 141.7 | 8.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| squared distance | 3 elements | 627.1 | 77.0 | 8.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.2 | 150.0 | 8.19× faster |
| linspace: retstep=True | 512 samples | 2,875.0 | 345.9 | 8.31× faster |
| prod | 3 elements | 830.8 | 99.8 | 8.32× faster |
| indices | 2 × 2 | 1,454.4 | 174.6 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 500.0 | 8.35× faster |
| amin | 3 elements | 823.0 | 98.4 | 8.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,639.6 | 195.9 | 8.37× faster |
| diagflat | 3 elements | 2,229.4 | 266.2 | 8.37× faster |
| linspace: endpoint=False | 512 samples | 2,656.2 | 316.7 | 8.39× faster |
| cross | 1,024 × 3 | 15,048.1 | 1,789.9 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 626.4 | 74.4 | 8.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 375.0 | 8.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,654.2 | 195.9 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.2 | 8.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,481.2 | 645.9 | 8.49× faster |
| linspace: dtype=bool | 8 samples | 2,768.7 | 325.0 | 8.52× faster |
| any | 3 elements | 1,062.5 | 124.4 | 8.54× faster |
| cumprod | 3 elements | 820.4 | 95.4 | 8.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,854.0 | 1,375.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,437.5 | 275.0 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,233.3 | 245.9 | 9.08× faster |
| interp.periodic | 3 elements | 5,175.6 | 563.7 | 9.18× faster |
| 3D vector distance | pre-existing rows | 948.5 | 103.2 | 9.19× faster |
| distance | 3 elements | 949.9 | 103.2 | 9.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,202.1 | 129.2 | 9.30× faster |
| 2D vector distance | pre-existing rows | 948.8 | 100.1 | 9.48× faster |
| amax | 3 elements | 823.3 | 86.4 | 9.53× faster |
| sum | 3 elements | 852.2 | 89.2 | 9.55× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,160.5 | 225.0 | 9.60× faster |
| linspace | 1,024 elements | 3,021.9 | 312.9 | 9.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,141.7 | 220.9 | 9.70× faster |
| clip | 3 elements | 1,150.8 | 118.3 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,146.0 | 625.0 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,420.4 | 341.7 | 10.01× faster |
| Output reuse: mean | 8 × 3, float64 | 2,081.2 | 204.2 | 10.19× faster |
| isposinf | 3 elements | 1,001.5 | 98.1 | 10.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,800.0 | 175.0 | 10.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,084.0 | 584.0 | 10.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 583.5 | 10.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,675.0 | 158.3 | 10.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,375.0 | 695.8 | 10.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 604.5 | 10.75× faster |
| mean | 3 elements | 1,332.5 | 121.0 | 11.01× faster |
| linalg.norm | 3 elements | 682.7 | 61.7 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 584.0 | 11.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 584.0 | 11.13× faster |
| 3D vector length (norm) | pre-existing rows | 687.1 | 61.7 | 11.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 583.0 | 11.15× faster |
| 2D vector length (norm) | pre-existing rows | 688.1 | 60.7 | 11.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| random.randint | 3 elements | 2,150.8 | 187.5 | 11.47× faster |
| interp | 1,024 elements | 4,865.0 | 416.7 | 11.68× faster |
| nansum | 3 elements, finite/NaN | 2,097.9 | 179.4 | 11.69× faster |
| any | 1,024 elements | 1,454.6 | 124.2 | 11.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,459.0 | 209.0 | 11.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,991.7 | 1,245.8 | 12.03× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,481.3 | 120.9 | 12.25× faster |
| all | 3 elements | 1,059.2 | 84.9 | 12.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 458.5 | 12.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 459.0 | 12.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,602.1 | 204.1 | 12.75× faster |
| unique: return counts | 8 elements | 4,418.7 | 345.8 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| Output reuse: var | 8 × 3, float64 | 5,083.3 | 395.9 | 12.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,916.0 | 458.0 | 12.92× faster |
| roll | 3 elements | 3,240.6 | 246.7 | 13.14× faster |
| determinant | 3 × 3 | 1,450.3 | 110.4 | 13.14× faster |
| linalg.det | 3 × 3 | 1,454.5 | 110.4 | 13.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,325.0 | 175.0 | 13.29× faster |
| argwhere | 3 elements | 1,263.2 | 94.8 | 13.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,146.0 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 458.0 | 13.51× faster |
| Output reuse: std | 8 × 3, float64 | 5,406.2 | 400.0 | 13.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,658.3 | 564.5 | 13.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| Arguments: unique equal nan | 8 elements | 4,331.2 | 316.7 | 13.68× faster |
| normalize | 3 elements | 1,077.4 | 78.6 | 13.71× faster |
| tile | 3 elements | 1,626.7 | 117.3 | 13.87× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.3 | 13.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.0 | 375.0 | 14.11× faster |
| linspace | 3 elements | 2,298.7 | 162.6 | 14.14× faster |
| 3D vector normalization | pre-existing rows | 1,112.3 | 77.7 | 14.32× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,218.7 | 1,870.8 | 14.55× faster |
| 2D vector normalization | pre-existing rows | 1,110.3 | 76.1 | 14.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,587.5 | 1,870.9 | 14.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,591.7 | 1,841.7 | 14.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,654.2 | 1,845.8 | 14.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 333.0 | 15.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,396.0 | 354.5 | 15.22× faster |
| Arguments: unique options | 8 elements | 7,600.0 | 498.0 | 15.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.0 | 333.0 | 15.26× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,845.8 | 448.0 | 15.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 375.0 | 15.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,812.5 | 375.0 | 15.50× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,768.7 | 816.6 | 15.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,233.4 | 333.3 | 15.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,587.4 | 1,604.2 | 15.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,645.8 | 1,604.2 | 15.99× faster |
| nanmax | 3 elements, finite/NaN | 1,511.3 | 94.2 | 16.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,395.5 | 334.0 | 16.15× faster |
| Arguments: var correction | 8 × 3, float64 | 5,118.7 | 316.7 | 16.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,262.9 | 1,670.8 | 16.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,520.5 | 333.0 | 16.58× faster |
| nanmin | 3 elements, finite/NaN | 1,511.7 | 90.6 | 16.69× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,606.3 | 1,572.9 | 16.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,150.0 | 304.2 | 16.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,658.4 | 1,572.9 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,708.5 | 333.0 | 17.14× faster |
| random.seed | seed value | 1,517.9 | 88.3 | 17.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,537.5 | 320.9 | 17.26× faster |
| Arguments: std correction | 8 × 3, float64 | 5,443.7 | 308.3 | 17.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,423.0 | 304.2 | 17.83× faster |
| Array protocol: contains | 3 int64 elements | 962.4 | 50.5 | 19.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,629.1 | 704.1 | 19.36× faster |
| unique | 3 elements | 3,833.0 | 185.2 | 20.70× faster |
| std | 3 elements | 4,686.9 | 176.0 | 26.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,889.6 | 583.3 | 27.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,171.9 | 1,303.5 | 28.52× faster |
| unique: axis=0, return index | 8 × 2 | 13,006.3 | 435.4 | 29.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,208.3 | 604.1 | 30.14× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,268.8 | 5,402.1 | 31.89× faster |
| unique: axis=0, return counts | 512 × 2 | 125,995.8 | 3,950.0 | 31.90× faster |
| unique: axis=0, return counts | 8 × 2 | 14,666.7 | 441.7 | 33.21× faster |
| isclose | 3 elements | 7,340.4 | 217.5 | 33.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,562.4 | 4,027.1 | 35.15× faster |
| unique: axis=0, return index | 512 × 2 | 134,139.6 | 3,441.7 | 38.97× faster |
| allclose | 3 elements | 8,290.8 | 122.7 | 67.57× faster |
| cross | 3 elements | 9,551.8 | 84.0 | 113.71× faster |
| 3D vector cross product | pre-existing rows | 9,521.4 | 83.2 | 114.44× faster |
| Array protocol: repr | 3 int64 elements | 10,081.0 | 81.5 | 123.69× faster |
| coplanar | 4 points | 11,727.3 | 49.2 | 238.36× faster |
| coplanar | 1,024 points | 694,669.6 | 1,082.5 | 641.73× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 01:50 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.90× faster** · Average nvarray vs NumPy: **4.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 335.5 | 1.10× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 541.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.8 | 62.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.8 | 62.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 60.2 | 62.5 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.7 | 2,837.3 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,045.9 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 60.2 | 60.8 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,025.0 | 9,958.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 209.5 | 206.3 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.2 | 11,866.7 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.0 | 192.3 | 1.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,583.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 83.6 | 77.2 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 379.2 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.5 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 6,916.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,027.5 | 10,827.1 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,667.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 53,010.8 | 47,222.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,449.6 | 58,880.2 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,541.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,303.5 | 52,052.5 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 6,791.0 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,541.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 792.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,912.7 | 38,655.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.1 | 1,071.9 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,295.8 | 1.17× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,270.8 | 5,320.8 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,042.0 | 18,625.0 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 18,834.0 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,385.4 | 2,845.9 | 1.19× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 262.5 | 1.21× faster |
| Array method: transpose | 3 elements | 156.9 | 130.0 | 1.21× faster |
| vecdot | 1,024 elements | 616.5 | 509.8 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| Array method: transpose | 1,024 elements | 156.5 | 129.0 | 1.21× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,777.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,750.0 | 5,548.0 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,137.5 | 5,037.5 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 258.4 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,744.2 | 1,418.5 | 1.23× faster |
| arcsinh | 1,024 elements | 7,265.8 | 5,871.5 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 262.5 | 1.24× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 750.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 264.6 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 604.2 | 1.26× faster |
| fromiter | 1,024 elements | 11,786.5 | 9,313.1 | 1.27× faster |
| Array method: ravel | 3 elements | 97.8 | 77.2 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.8 | 77.2 | 1.27× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 254.2 | 1.28× faster |
| Output reuse: cos | 8 × 3, float64 | 314.5 | 245.8 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 4,779.2 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 341.7 | 1.28× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.9 | 250.0 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.8 | 1,066.7 | 1.29× faster |
| remainder | 1,024 elements | 5,232.4 | 4,059.3 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.0 | 134.8 | 1.29× faster |
| arctan2 | 1,024 elements | 6,874.7 | 5,320.0 | 1.29× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 241.7 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 7,395.5 | 1.30× faster |
| mod | 1,024 elements | 5,231.3 | 4,034.7 | 1.30× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 266.7 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 101.2 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| concatenate | 3 elements | 391.0 | 299.8 | 1.30× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 541.0 | 1.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,166.5 | 1.32× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 258.4 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 144.3 | 108.1 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,816.7 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,458.4 | 11,527.1 | 1.34× faster |
| zeros | 1,024 elements | 242.8 | 180.7 | 1.34× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 241.7 | 1.34× faster |
| squeeze | 1 × 3 | 193.8 | 144.0 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,562.6 | 11,554.1 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,683.3 | 11,639.6 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 187.5 | 1.36× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,020.5 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,834.0 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,189.5 | 866.6 | 1.37× faster |
| concatenate | 1,024 elements | 691.0 | 502.1 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,480.2 | 1,075.3 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 6,645.5 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 3,125.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 250.0 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 6,792.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.0 | 7,458.0 | 1.39× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,712.5 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,250.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 1,708.5 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 62.1 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.5 | 1,750.0 | 1.40× faster |
| float64 | scalar 1,024 | 87.3 | 62.1 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 564.6 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,062.5 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,333.0 | 1.41× faster |
| right shift | 1,024 elements | 494.3 | 349.2 | 1.42× faster |
| left shift | 1,024 elements | 469.1 | 330.2 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 310.4 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,291.5 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 6,333.5 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.3 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 510.2 | 355.0 | 1.44× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 510.6 | 354.8 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,250.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 3,258.3 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 417.0 | 1.45× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 417.0 | 1.45× faster |
| atleast 1d | 3 elements | 161.7 | 111.5 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 304.2 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,067.3 | 1,417.4 | 1.46× faster |
| divide | 1,024 elements | 485.5 | 332.8 | 1.46× faster |
| true divide | 1,024 elements | 486.4 | 332.9 | 1.46× faster |
| operator.left shift | 1,024 elements | 477.2 | 326.3 | 1.46× faster |
| atleast 1d | 1,024 elements | 162.3 | 110.8 | 1.46× faster |
| operator.right shift | 1,024 elements | 505.6 | 345.1 | 1.47× faster |
| frombuffer.writable | 3 elements | 141.7 | 96.7 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 141.9 | 96.7 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,042.0 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 808.3 | 550.0 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,334.0 | 6,333.0 | 1.47× faster |
| nvarray | 1,024 elements | 245.3 | 166.1 | 1.48× faster |
| log | 1,024 elements | 3,246.9 | 2,196.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,598.5 | 1,079.1 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,600.0 | 1,074.9 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 554.1 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 431.3 | 287.5 | 1.50× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,333.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,312.5 | 8,187.5 | 1.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,158.4 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.3 | 2,466.6 | 1.51× faster |
| cos | 1,024 elements | 2,854.3 | 1,884.1 | 1.51× faster |
| flip | 1,024 elements | 268.8 | 177.1 | 1.52× faster |
| logical xor | 1,024 elements | 974.0 | 641.7 | 1.52× faster |
| flip | 3 elements | 270.0 | 177.5 | 1.52× faster |
| sqrt out | 512 elements | 425.0 | 279.2 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 8,354.5 | 1.52× faster |
| sqrt | 1,024 elements | 600.2 | 392.3 | 1.53× faster |
| Array method: reshape | 3 elements | 144.3 | 94.3 | 1.53× faster |
| sin | 1,024 elements | 2,774.9 | 1,810.4 | 1.53× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 675.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 2,250.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 443.8 | 287.5 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,833.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| log2 | 1,024 elements | 3,303.3 | 2,131.9 | 1.55× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 287.5 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 7,625.0 | 1.55× faster |
| repeat | 1,024 elements | 1,275.8 | 821.5 | 1.55× faster |
| prod | 1,024 elements | 2,148.7 | 1,383.3 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,708.5 | 6,250.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| iterable | 1,024 elements | 92.5 | 59.4 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,812.5 | 6,291.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.5 | 1,333.0 | 1.56× faster |
| iterable | 3 elements | 92.7 | 59.2 | 1.57× faster |
| maximum | 1,024 elements | 500.3 | 319.4 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 175.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,958.0 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 435.5 | 275.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,104.5 | 1,958.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,312.5 | 1.59× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 162.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,729.5 | 1.59× faster |
| minimum | 1,024 elements | 501.1 | 314.6 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 235.4 | 1.59× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,262.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,750.0 | 1.59× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 417.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 279.1 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 1,901.5 | 1,185.3 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 562.5 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,709.0 | 1.61× faster |
| var | 1,024 elements | 5,183.1 | 3,214.4 | 1.61× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,800.0 | 1.62× faster |
| log10 | 1,024 elements | 3,575.0 | 2,197.9 | 1.63× faster |
| isnan | 1,024 elements | 391.0 | 240.0 | 1.63× faster |
| isinf | 1,024 elements | 391.7 | 240.4 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 166.0 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 166.0 | 1.63× faster |
| empty | 1,024 elements | 145.2 | 89.1 | 1.63× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,712.5 | 2,891.7 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,334.0 | 1.63× faster |
| add | 1,024 elements | 458.5 | 280.8 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 3,334.0 | 1.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,333.5 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 8,125.0 | 1.64× faster |
| var | 3 elements | 4,409.8 | 2,679.2 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 354.2 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,089.5 | 1,262.5 | 1.66× faster |
| subtract | 1,024 elements | 457.7 | 276.5 | 1.66× faster |
| multiply | 1,024 elements | 459.0 | 276.3 | 1.66× faster |
| expm1 | 1,024 elements | 3,233.1 | 1,945.8 | 1.66× faster |
| pow | 3 elements | 275.0 | 165.5 | 1.66× faster |
| power | 3 elements | 275.0 | 165.4 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 6,292.0 | 1.67× faster |
| sinh | 1,024 elements | 3,495.8 | 2,093.3 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,729.5 | 1.68× faster |
| square | 1,024 elements | 410.2 | 243.5 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.8 | 383.3 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,667.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 404.2 | 1.69× faster |
| frombuffer | 3 elements | 160.6 | 95.0 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 379.2 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,168.7 | 1,279.2 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| array | 3 elements | 225.5 | 132.8 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 417.0 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 652.0 | 383.4 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| empty | 3 elements | 119.5 | 70.2 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 416.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| square | 3 elements | 237.9 | 139.4 | 1.71× faster |
| Array method: flatten | 1,024 elements | 342.4 | 200.6 | 1.71× faster |
| sin out | 8 elements | 270.9 | 158.3 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| trunc | 1,024 elements | 405.6 | 236.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 338.5 | 196.9 | 1.72× faster |
| sin out | 512 elements | 1,775.0 | 1,031.2 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| around.decimals | 1,024 elements | 1,955.2 | 1,125.8 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 479.5 | 1.74× faster |
| frombuffer | 1,024 elements | 165.6 | 95.2 | 1.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,245.8 | 3,587.5 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,828.9 | 1,049.1 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,829.0 | 1,048.5 | 1.74× faster |
| round.decimals | 1,024 elements | 1,958.1 | 1,120.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| zeros | 3 elements | 129.8 | 74.1 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| arccos | 1,024 elements | 4,201.2 | 2,395.4 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,055.3 | 1,740.5 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,062.5 | 6,292.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 3,110.5 | 1.76× faster |
| trunc | 3 elements | 237.7 | 134.2 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,584.0 | 1.77× faster |
| ndim | 3 elements | 125.0 | 70.4 | 1.78× faster |
| Arguments: take clip | 8 × 3, float64 | 725.0 | 408.3 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.5 | 1,040.8 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 225.0 | 1.78× faster |
| fromiter | 3 elements | 353.3 | 198.7 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| nvarray | 3 elements | 131.3 | 73.8 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 245.9 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 362.5 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,987.5 | 5,600.0 | 1.78× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,854.2 | 3,279.1 | 1.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 648.0 | 360.4 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.8 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| arctan | 1,024 elements | 3,984.2 | 2,208.5 | 1.80× faster |
| ndim | 1,024 elements | 127.7 | 70.6 | 1.81× faster |
| linalg.norm | 1,024 elements | 819.0 | 452.2 | 1.81× faster |
| logical not | 1,024 elements | 634.0 | 349.9 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 459.0 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 727.1 | 400.0 | 1.82× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 229.2 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 183.3 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 458.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 479.5 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| sqrt out | 8 elements | 247.9 | 135.4 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.8 | 229.2 | 1.84× faster |
| Output reuse: positive | 8 × 3, float64 | 260.5 | 141.7 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 187.5 | 1.84× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| diagonal | 1 × 3 | 405.4 | 219.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.8 | 833.3 | 1.86× faster |
| isfinite | 1,024 elements | 388.1 | 209.2 | 1.86× faster |
| Array method: flatten | 3 elements | 176.0 | 94.8 | 1.86× faster |
| arange | 1,024 elements | 428.1 | 230.2 | 1.86× faster |
| fmin | 1,024 elements | 506.7 | 272.3 | 1.86× faster |
| Array method: copy | 3 elements | 170.6 | 91.6 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,520.5 | 5,645.5 | 1.86× faster |
| diagonal | 32 × 32 | 406.5 | 217.7 | 1.87× faster |
| fmax | 1,024 elements | 506.0 | 270.8 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| rint | 1,024 elements | 399.8 | 213.1 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.1 | 441.6 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.1 | 441.6 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 5,375.0 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 822.9 | 437.5 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 7,125.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 3,525.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.6 | 537.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 5,542.0 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 158.3 | 1.90× faster |
| hypot | 1,024 elements | 2,279.3 | 1,201.8 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 162.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.4 | 162.5 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 248.0 | 1.90× faster |
| mod | 3 elements | 270.9 | 142.7 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 5,333.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 208.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.5 | 1.90× faster |
| tan | 1,024 elements | 3,566.8 | 1,874.2 | 1.90× faster |
| atleast 2d | 3 elements | 307.1 | 161.2 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.1 | 133.3 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| remainder | 3 elements | 273.1 | 142.8 | 1.91× faster |
| atleast 2d | 1,024 elements | 309.0 | 161.5 | 1.91× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 314.6 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 6,875.0 | 1.92× faster |
| fabs | 3 elements | 237.1 | 122.9 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.7 | 241.7 | 1.93× faster |
| log1p | 1,024 elements | 4,583.7 | 2,373.7 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 243.8 | 1.93× faster |
| ceil | 1,024 elements | 408.4 | 211.4 | 1.93× faster |
| fmin.different | 1,024 elements | 481.9 | 249.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| empty like | 3 elements | 182.5 | 94.2 | 1.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 379.2 | 1.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.0 | 2,334.0 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 395.5 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.2 | 433.3 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 449.7 | 230.8 | 1.95× faster |
| subtract | 3 elements | 260.2 | 133.4 | 1.95× faster |
| size | 1,024 elements | 144.4 | 74.0 | 1.95× faster |
| size | 3 elements | 144.8 | 74.2 | 1.95× faster |
| integer add | 1,024 elements, int64 | 450.9 | 231.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,791.0 | 1.95× faster |
| bincount | 3 elements | 235.2 | 120.2 | 1.96× faster |
| floor | 1,024 elements | 414.9 | 211.7 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,125.0 | 1.96× faster |
| normalize | 1,024 elements | 1,463.9 | 745.5 | 1.96× faster |
| multiply | 3 elements | 260.7 | 132.6 | 1.97× faster |
| bitwise xor | 1,024 elements | 454.3 | 231.0 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 129.2 | 1.97× faster |
| add | 3 elements | 261.2 | 132.7 | 1.97× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 137.5 | 1.97× faster |
| bitwise and | 1,024 elements | 453.5 | 230.0 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 291.6 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,792.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,812.5 | 1.98× faster |
| bitwise or | 1,024 elements | 456.0 | 230.5 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| arcsinh | 3 elements | 253.5 | 126.9 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 479.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 354.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| fmin | 3 elements | 268.1 | 133.5 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 1,750.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,791.5 | 5,854.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 5,666.5 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.9 | 283.3 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,917.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,959.0 | 1,958.0 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,238.5 | 1,106.2 | 2.02× faster |
| absolute | 1,024 elements | 407.3 | 201.1 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 5,854.5 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,183.4 | 2.03× faster |
| copysign | 3 elements | 260.4 | 128.1 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,354.5 | 5,584.0 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,220.8 | 1,091.7 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,227.7 | 1,094.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 2,333.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 2,291.0 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,610.0 | 789.6 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 465.4 | 228.1 | 2.04× faster |
| copy | 1,024 elements | 446.3 | 218.7 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,611.0 | 789.4 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,396.0 | 5,583.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,958.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,458.5 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.2 | 226.2 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 725.2 | 354.7 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 1,750.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 5,750.0 | 2.05× faster |
| signbit | 1,024 elements | 360.2 | 175.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,333.5 | 1,625.0 | 2.05× faster |
| abs | 1,024 elements | 410.3 | 200.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,375.0 | 5,542.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,167.0 | 2.05× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| fmax | 3 elements | 267.7 | 130.2 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,479.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,459.0 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 354.5 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 5,770.5 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 334.0 | 2.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 334.0 | 2.06× faster |
| negative | 1,024 elements | 403.7 | 196.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 1,750.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 2,864.3 | 1,388.4 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,354.0 | 1,625.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.0 | 225.5 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.5 | 225.4 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 431.0 | 207.8 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,667.0 | 2.07× faster |
| divmod | 1,024 elements | 5,212.3 | 2,511.4 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 406.4 | 195.6 | 2.08× faster |
| integer less | 1,024 elements, int64 | 432.4 | 207.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.7 | 207.7 | 2.08× faster |
| power | 1,024 elements | 7,684.3 | 3,686.7 | 2.08× faster |
| pow | 1,024 elements | 7,685.4 | 3,685.7 | 2.09× faster |
| operator.xor | 1,024 elements | 470.9 | 225.8 | 2.09× faster |
| degrees | 3 elements | 230.5 | 110.5 | 2.09× faster |
| arcsin | 3 elements | 242.1 | 116.0 | 2.09× faster |
| arange | 3 elements | 258.6 | 123.9 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,916.0 | 1,875.0 | 2.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| rad2deg | 3 elements | 232.5 | 110.8 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.5 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 287.5 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 437.0 | 207.7 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 410.9 | 195.1 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 395.5 | 187.5 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 439.1 | 208.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,542.0 | 2.12× faster |
| 3D vector subtraction | pre-existing rows | 274.6 | 129.4 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.5 | 349.4 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 334.0 | 2.12× faster |
| deg2rad | 3 elements | 229.3 | 108.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.1 | 166.6 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 405.6 | 190.8 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.5 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.0 | 1,975.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 979.5 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,864.5 | 7,927.1 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 333.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,791.5 | 5,542.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 5,375.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| log1p | 3 elements | 243.1 | 114.2 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 333.0 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 443.2 | 208.1 | 2.13× faster |
| integer absolute | 1,024 elements, int64 | 411.9 | 193.3 | 2.13× faster |
| log2 | 3 elements | 240.4 | 112.5 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.6 | 108.8 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 272.9 | 127.6 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,333.0 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.0 | 4,041.5 | 2.14× faster |
| radians | 3 elements | 231.2 | 107.7 | 2.15× faster |
| floor divide | 3 elements | 272.6 | 126.9 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.8 | 208.9 | 2.15× faster |
| Array method: astype | 3 elements | 213.6 | 99.4 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 449.6 | 208.8 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.1 | 128.8 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,042.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 791.0 | 2.16× faster |
| 3D vector addition | pre-existing rows | 279.3 | 129.3 | 2.16× faster |
| bitwise invert | 1,024 elements | 404.6 | 187.3 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 451.0 | 208.7 | 2.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 468.7 | 216.7 | 2.16× faster |
| log10 | 3 elements | 241.7 | 111.7 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,375.0 | 5,250.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 1,000.0 | 2.17× faster |
| invert | 1,024 elements | 406.9 | 187.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 2,209.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.2 | 127.1 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 959.0 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 833.4 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.5 | 4,500.0 | 2.18× faster |
| log | 3 elements | 239.8 | 110.2 | 2.18× faster |
| rint | 3 elements | 233.1 | 107.1 | 2.18× faster |
| 2D vector addition | pre-existing rows | 278.9 | 128.1 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 762.5 | 350.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,604.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,604.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,459.0 | 5,250.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.6 | 208.7 | 2.18× faster |
| exp | 3 elements | 238.7 | 109.2 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 457.0 | 208.8 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,395.5 | 4,292.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| arctan | 3 elements | 241.5 | 110.2 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.0 | 209.3 | 2.19× faster |
| sinh | 3 elements | 240.4 | 109.6 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 4,270.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 4,459.0 | 2.20× faster |
| expm1 | 3 elements | 239.8 | 109.2 | 2.20× faster |
| bitwise not | 1,024 elements | 411.6 | 187.4 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 208.5 | 2.20× faster |
| logical xor | 3 elements | 262.6 | 119.5 | 2.20× faster |
| sign | 1,024 elements | 982.1 | 446.7 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,333.0 | 2.20× faster |
| logical or | 3 elements | 264.3 | 119.7 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 1,000.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 454.2 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,562.5 | 2.21× faster |
| empty like | 1,024 elements | 208.3 | 94.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,334.0 | 2.22× faster |
| unique | 1,024 elements | 13,558.3 | 6,092.2 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 458.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,763.1 | 1,685.8 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 354.5 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.4 | 2.24× faster |
| integer operator.positive | 1,024 elements, int64 | 420.0 | 187.6 | 2.24× faster |
| fmin.different | 3 elements | 244.2 | 109.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.1 | 128.1 | 2.24× faster |
| Array method: min | 1,024 elements | 470.1 | 209.6 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,541.0 | 2.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| Array method: max | 1,024 elements | 469.2 | 208.8 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,056.5 | 468.4 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 413.0 | 182.8 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,042.0 | 4,000.0 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,047.9 | 8,866.6 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,812.5 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 412.7 | 182.2 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 459.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 1,000.0 | 2.27× faster |
| signbit | 3 elements | 232.9 | 102.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 3,958.0 | 2.27× faster |
| arcsin | 1,024 elements | 4,506.9 | 1,980.2 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.4 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| logical and | 1,024 elements | 1,059.2 | 464.7 | 2.28× faster |
| true divide | 3 elements | 253.5 | 111.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| divide | 3 elements | 253.6 | 111.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,292.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 1,000.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,941.7 | 5,645.8 | 2.29× faster |
| shape | 1,024 elements | 135.8 | 59.2 | 2.29× faster |
| isinf | 3 elements | 240.2 | 104.6 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,114.6 | 920.8 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,939.6 | 2.30× faster |
| squared distance | 1,024 elements | 970.6 | 421.9 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 334.0 | 2.31× faster |
| isfinite | 3 elements | 241.7 | 104.6 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,000.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 333.0 | 2.31× faster |
| isnan | 3 elements | 240.0 | 103.7 | 2.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,042.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,958.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,041.5 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,041.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,292.0 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,581.8 | 681.0 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 418.0 | 179.9 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,586.1 | 680.9 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 254.2 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,208.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,208.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,083.0 | 2.35× faster |
| operator.divmod | 3 elements | 607.5 | 258.8 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,792.0 | 2.35× faster |
| vstack | 1,024 elements | 1,476.9 | 628.7 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,933.4 | 5,500.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,029.1 | 5,529.2 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 1,792.0 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 12,993.7 | 5,502.1 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.3 | 531.3 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 334.0 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,433.3 | 5,662.5 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,596.3 | 672.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 284.6 | 119.8 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 166.6 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,770.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,153.3 | 9,234.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| arctan2 | 3 elements | 269.4 | 111.9 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,035.4 | 429.2 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,000.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,020.5 | 3,729.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,979.5 | 3,709.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,584.0 | 3,541.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 166.6 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.5 | 1,167.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,437.5 | 2.43× faster |
| maximum | 3 elements | 263.3 | 108.1 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,441.6 | 5,510.5 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,270.5 | 1,750.0 | 2.44× faster |
| minimum | 3 elements | 263.3 | 107.8 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 187.5 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 564.6 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,477.1 | 5,508.3 | 2.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 166.7 | 2.45× faster |
| integer divmod | 3 elements, int64 | 605.8 | 247.3 | 2.45× faster |
| Arguments: interp period | 512 elements | 9,304.1 | 3,793.8 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 183.4 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,566.6 | 5,525.0 | 2.46× faster |
| arccos | 3 elements | 238.8 | 96.9 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 270.5 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.6 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,645.5 | 3,500.0 | 2.47× faster |
| integer pow | 3 elements, int64 | 256.9 | 104.0 | 2.47× faster |
| integer power | 3 elements, int64 | 256.7 | 103.9 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,042.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.5 | 2.48× faster |
| transpose | 16 × 64 | 238.3 | 95.6 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 417.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.5 | 2.50× faster |
| unravel index | 3 elements | 466.5 | 186.7 | 2.50× faster |
| integer positive | 3 elements, int64 | 229.9 | 92.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| transpose | 1 × 3 | 239.0 | 95.6 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.6 | 166.6 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 245.8 | 2.51× faster |
| column stack | 1,024 elements | 1,855.4 | 739.2 | 2.51× faster |
| unique: return counts | 512 elements | 7,472.9 | 2,970.8 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,233.3 | 887.5 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,468.7 | 583.4 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.5 | 1,208.0 | 2.52× faster |
| tan | 3 elements | 238.2 | 94.5 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,041.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,881.3 | 2,725.0 | 2.53× faster |
| nonzero | 3 elements | 337.7 | 133.7 | 2.53× faster |
| count nonzero | 3 elements | 169.2 | 66.9 | 2.53× faster |
| cos | 3 elements | 239.4 | 94.6 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.1 | 366.7 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 229.5 | 2.54× faster |
| sin | 3 elements | 237.0 | 93.2 | 2.54× faster |
| floor | 3 elements | 232.9 | 91.5 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 414.5 | 162.5 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.0 | 1,020.5 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.5 | 2,334.0 | 2.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.1 | 383.3 | 2.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 968.8 | 379.2 | 2.55× faster |
| integer floor divide | 3 elements, int64 | 257.3 | 100.7 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,541.5 | 5,292.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,042.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 812.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,167.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 875.0 | 2.57× faster |
| positive | 3 elements | 235.3 | 91.3 | 2.58× faster |
| integer negative | 3 elements, int64 | 229.6 | 89.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,041.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 5,083.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| ceil | 3 elements | 236.4 | 91.5 | 2.58× faster |
| integer add | 3 elements, int64 | 255.4 | 98.8 | 2.59× faster |
| logical and | 3 elements | 263.5 | 101.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 5,250.0 | 2.60× faster |
| integer multiply | 3 elements, int64 | 255.9 | 98.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 5,083.0 | 2.60× faster |
| integer mod | 3 elements, int64 | 257.2 | 98.9 | 2.60× faster |
| integer remainder | 3 elements, int64 | 257.6 | 99.0 | 2.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 158.3 | 2.61× faster |
| integer absolute | 3 elements, int64 | 231.4 | 88.8 | 2.61× faster |
| hypot | 3 elements | 261.9 | 100.5 | 2.61× faster |
| integer abs | 3 elements, int64 | 231.4 | 88.6 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 269.1 | 103.0 | 2.61× faster |
| left shift | 3 elements | 259.2 | 99.0 | 2.62× faster |
| sign | 3 elements | 238.6 | 91.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,584.0 | 1,750.0 | 2.62× faster |
| integer subtract | 3 elements, int64 | 254.7 | 97.2 | 2.62× faster |
| right shift | 3 elements | 257.2 | 98.0 | 2.62× faster |
| result type | 1,024 elements | 134.4 | 51.2 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| Output reuse: mean | 512 × 3, float64 | 5,225.0 | 1,981.2 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 156.3 | 2.64× faster |
| bitwise xor | 3 elements | 259.9 | 98.1 | 2.65× faster |
| unravel index | 1,024 elements | 1,872.5 | 706.2 | 2.65× faster |
| invert | 3 elements | 235.7 | 88.8 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,645.5 | 1,750.0 | 2.65× faster |
| bitwise not | 3 elements | 234.2 | 88.2 | 2.66× faster |
| bitwise and | 3 elements | 260.1 | 97.9 | 2.66× faster |
| bitwise invert | 3 elements | 237.5 | 89.3 | 2.66× faster |
| 2D vector component-wise division | pre-existing rows | 268.2 | 100.8 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 312.5 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,000.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| bitwise or | 3 elements | 261.5 | 97.9 | 2.67× faster |
| searchsorted | 1,024 elements | 8,113.8 | 3,033.7 | 2.67× faster |
| count nonzero | 1,024 elements | 512.7 | 191.3 | 2.68× faster |
| isscalar | 3 elements | 469.6 | 175.2 | 2.68× faster |
| isscalar | 1,024 elements | 469.4 | 175.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,541.5 | 5,042.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| logical not | 3 elements | 235.8 | 87.7 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,479.5 | 5,000.0 | 2.70× faster |
| reshape | 1,024 elements | 408.5 | 151.3 | 2.70× faster |
| integer less | 3 elements, int64 | 257.0 | 95.0 | 2.71× faster |
| copysign | 1,024 elements | 704.8 | 260.4 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 1,000.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 1,000.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 259.0 | 95.3 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| integer not equal | 3 elements, int64 | 257.6 | 94.7 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,042.0 | 4,791.5 | 2.72× faster |
| integer less equal | 3 elements, int64 | 257.9 | 94.6 | 2.73× faster |
| integer maximum | 3 elements, int64 | 256.0 | 93.9 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 312.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,229.5 | 4,834.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,792.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,833.5 | 2.74× faster |
| integer equal | 3 elements, int64 | 259.4 | 94.6 | 2.74× faster |
| integer operator.power | 3 elements, int64 | 270.1 | 98.5 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,770.5 | 4,292.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 618.8 | 2.75× faster |
| integer greater | 3 elements, int64 | 259.1 | 94.3 | 2.75× faster |
| Array method: sum | 1,024 elements | 575.0 | 209.2 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 4,270.5 | 2.75× faster |
| less | 3 elements | 264.6 | 96.1 | 2.75× faster |
| equal | 3 elements | 264.7 | 96.1 | 2.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 341.6 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 620.9 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| less equal | 3 elements | 264.9 | 95.8 | 2.77× faster |
| integer minimum | 3 elements, int64 | 257.4 | 93.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 833.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,958.5 | 4,666.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 375.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 1,042.0 | 2.78× faster |
| not equal | 3 elements | 267.7 | 96.1 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,166.0 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 1,000.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 209.0 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 234.1 | 83.8 | 2.79× faster |
| diag | 32 elements | 916.2 | 327.9 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,938.0 | 4,625.0 | 2.80× faster |
| sqrt | 3 elements | 229.5 | 82.0 | 2.80× faster |
| greater | 3 elements | 267.4 | 95.4 | 2.80× faster |
| greater equal | 3 elements | 267.3 | 95.3 | 2.80× faster |
| negative | 3 elements | 237.2 | 84.5 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 797.9 | 283.4 | 2.82× faster |
| integer pow | 1,024 elements, int64 | 1,816.0 | 643.7 | 2.82× faster |
| integer power | 1,024 elements, int64 | 1,816.7 | 643.3 | 2.82× faster |
| column stack | 3 elements | 1,084.8 | 384.0 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,866.7 | 2.83× faster |
| vstack | 3 elements | 1,159.6 | 410.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,042.0 | 2.84× faster |
| diff | 1,024 elements | 1,324.4 | 466.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| absolute | 3 elements | 237.9 | 83.7 | 2.84× faster |
| abs | 3 elements | 236.5 | 83.2 | 2.84× faster |
| operator.floordiv | 3 elements | 276.4 | 97.2 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 241.8 | 84.9 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 266.4 | 93.5 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 275.0 | 96.5 | 2.85× faster |
| bool | scalar 3 | 161.7 | 56.7 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 239.6 | 84.0 | 2.85× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 404.2 | 141.7 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| around.decimals | 3 elements | 1,421.5 | 497.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 291.5 | 2.86× faster |
| bool | scalar 1,024 | 161.5 | 56.5 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 274.7 | 96.1 | 2.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 893.7 | 312.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 276.0 | 96.4 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,625.0 | 566.7 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| integer operator.less equal | 3 elements, int64 | 275.9 | 96.1 | 2.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 958.0 | 333.0 | 2.88× faster |
| floor divide | 1,024 elements | 5,158.4 | 1,792.7 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,187.5 | 4,583.0 | 2.88× faster |
| Array method: astype | 1,024 elements | 650.6 | 226.0 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 275.8 | 95.8 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,042.0 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 276.8 | 96.1 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| operator.right shift | 3 elements | 273.2 | 94.8 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| distance | 1,024 elements | 1,297.6 | 450.2 | 2.88× faster |
| stack | 1,024 elements | 1,580.0 | 548.0 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.5 | 633.4 | 2.89× faster |
| operator.left shift | 3 elements | 275.3 | 95.3 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 959.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,583.0 | 2.89× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.1 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,208.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| matmul | 1,024 elements | 654.5 | 225.8 | 2.90× faster |
| integer operator.subtract | 3 elements, int64 | 270.3 | 93.1 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 82.7 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.5 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 354.2 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,410.4 | 483.4 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 248.2 | 85.0 | 2.92× faster |
| operator.xor | 3 elements | 277.5 | 95.0 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 249.3 | 85.2 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 833.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.5 | 141.6 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,502.1 | 512.5 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 274.4 | 93.6 | 2.93× faster |
| random.uniform | 1,024 elements | 5,071.9 | 1,725.0 | 2.94× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 141.7 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 275.4 | 93.6 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,375.0 | 2.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.2 | 93.8 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,254.2 | 425.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,854.0 | 4,354.5 | 2.95× faster |
| round.decimals | 3 elements | 1,440.0 | 487.3 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,172.9 | 2.96× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.3 | 93.4 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.7 | 82.7 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 250.0 | 2.98× faster |
| dot | 1,024 elements | 506.1 | 169.5 | 2.99× faster |
| fliplr | 3 elements | 229.8 | 76.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 937.5 | 312.5 | 3.00× faster |
| in-place power | 1,024 elements | 750.0 | 250.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| fliplr | 1,024 elements | 229.8 | 76.5 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 245.6 | 81.7 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,045.2 | 6,657.8 | 3.01× faster |
| take | 1,024 elements | 2,902.1 | 963.5 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,823.0 | 1,598.8 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 243.6 | 80.6 | 3.02× faster |
| reshape | 3 elements | 417.5 | 137.9 | 3.03× faster |
| linalg.det | 32 × 32 | 4,853.3 | 1,598.7 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.8 | 1,554.2 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,637.5 | 537.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,145.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,041.7 | 3,941.7 | 3.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,489.6 | 487.5 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,937.5 | 3,250.0 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.5 | 591.7 | 3.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 854.5 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,145.5 | 2,959.0 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 225.0 | 3.09× faster |
| Array method: max | 3 elements | 376.2 | 121.6 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,664.6 | 537.5 | 3.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,959.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 833.0 | 3.10× faster |
| in-place left shift | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 792.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,167.0 | 3.11× faster |
| Array protocol: repr | 1,024 int64 elements | 14,186.5 | 4,565.0 | 3.11× faster |
| sort | 3 elements, non-monotonic | 520.2 | 167.3 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,042.0 | 3.12× faster |
| broadcast arrays | 3 elements | 766.5 | 245.4 | 3.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 989.5 | 316.7 | 3.12× faster |
| flatnonzero | 3 elements | 584.2 | 186.9 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 958.0 | 3.13× faster |
| random.rand | 3 elements | 347.1 | 110.8 | 3.13× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 966.6 | 308.3 | 3.14× faster |
| Array method: min | 3 elements | 377.5 | 120.4 | 3.14× faster |
| broadcast arrays | 1,024 elements | 767.7 | 244.8 | 3.14× faster |
| Array method: prod | 3 elements | 436.7 | 139.2 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,937.5 | 3,166.5 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,152.1 | 685.4 | 3.14× faster |
| array equiv | 3 elements | 936.7 | 297.5 | 3.15× faster |
| diag | 3 elements | 674.8 | 214.2 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,235.4 | 1,975.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,218.7 | 700.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 959.0 | 3.17× faster |
| inner | 1,024 elements | 611.9 | 192.7 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 1,041.5 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,514.6 | 2,362.5 | 3.18× faster |
| frombuffer.offset | 3 elements | 321.3 | 101.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.5 | 458.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.3 | 379.2 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 304.2 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 958.5 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.0 | 833.5 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,108.3 | 345.8 | 3.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 937.5 | 292.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| equal | 1,024 elements | 670.1 | 208.3 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.3 | 670.9 | 3.22× faster |
| less | 1,024 elements | 669.8 | 208.1 | 3.22× faster |
| not equal | 1,024 elements | 671.3 | 208.5 | 3.22× faster |
| less equal | 1,024 elements | 670.3 | 208.1 | 3.22× faster |
| 3D vector negation | pre-existing rows | 249.7 | 77.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.5 | 750.0 | 3.22× faster |
| greater equal | 1,024 elements | 671.7 | 208.4 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| greater | 1,024 elements | 671.5 | 208.1 | 3.23× faster |
| eye | 32 × 32 | 1,002.1 | 310.2 | 3.23× faster |
| squared length | 1,024 elements | 518.2 | 160.3 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 327.9 | 101.3 | 3.24× faster |
| moveaxis | 1 × 3 | 1,562.5 | 481.5 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,016.6 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 304.2 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,791.0 | 1,167.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D vector negation | pre-existing rows | 249.6 | 76.7 | 3.25× faster |
| moveaxis | 16 × 64 | 1,569.8 | 481.3 | 3.26× faster |
| positive | 1,024 elements | 635.2 | 194.6 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 541.0 | 3.27× faster |
| hstack | 1,024 elements | 1,163.8 | 354.7 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,668.7 | 808.3 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,172.9 | 1,566.7 | 3.30× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,256.3 | 379.2 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,041.5 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,470.9 | 1,341.8 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 958.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 958.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| all | 1,024 elements | 1,458.5 | 433.5 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.5 | 959.0 | 3.37× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,666.5 | 3,167.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,706.3 | 1,393.7 | 3.38× faster |
| ix  | 1,024 elements | 1,298.2 | 384.2 | 3.38× faster |
| array equiv | 1,024 elements | 1,394.8 | 412.7 | 3.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| full | 1,024 elements | 638.7 | 188.5 | 3.39× faster |
| array equal | 3 elements | 780.4 | 230.2 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.0 | 1,708.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,979.5 | 583.5 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 350.0 | 3.39× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,575.0 | 3.40× faster |
| intp | scalar 1,024 | 188.3 | 55.4 | 3.40× faster |
| rollaxis | 1 × 3 | 388.5 | 114.2 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.0 | 1,791.0 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| rollaxis | 16 × 64 | 389.4 | 114.2 | 3.41× faster |
| intp | scalar 3 | 189.0 | 55.4 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,139.5 | 333.4 | 3.42× faster |
| int64 | scalar 1,024 | 189.6 | 55.4 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,223.0 | 1,525.0 | 3.42× faster |
| int64 | scalar 3 | 189.2 | 55.2 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.5 | 959.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 459.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| operator.matmul | 1,024 elements | 665.4 | 192.9 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 645.9 | 3.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 1,104.5 | 3.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| eye | 2 × 2 | 692.3 | 199.8 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| trace | 32 × 32 | 694.0 | 200.0 | 3.47× faster |
| diff | 3 elements | 1,126.2 | 324.2 | 3.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,959.0 | 562.5 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.5 | 1,770.5 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,500.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,813.0 | 1,666.0 | 3.49× faster |
| logical or | 1,024 elements | 1,059.0 | 303.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 167.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,500.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 270.8 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 423.5 | 120.6 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 959.0 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 616.7 | 175.0 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| ix  | 3 elements | 1,297.7 | 366.8 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 275.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,104.5 | 1,708.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,500.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,708.5 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,706.3 | 1,306.3 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 959.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.3 | 425.0 | 3.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,459.0 | 958.5 | 3.61× faster |
| trace | 1 × 3 | 683.5 | 189.4 | 3.61× faster |
| divmod | 3 elements | 607.8 | 168.3 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 542.0 | 3.61× faster |
| array equal | 1,024 elements | 1,242.3 | 343.5 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| Array method: any | 3 elements | 731.9 | 202.3 | 3.62× faster |
| where | 1,024 elements | 1,048.9 | 289.4 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 833.0 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,154.2 | 1,970.9 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,156.2 | 1,970.8 | 3.63× faster |
| full like | 1,024 elements | 746.7 | 205.6 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| Output reuse: greater equal | 512 × 3, float64 | 968.8 | 266.6 | 3.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 275.0 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.2 | 241.7 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,970.8 | 6,589.6 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,520.5 | 1,792.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.5 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,852.1 | 508.3 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 959.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,975.0 | 6,564.6 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,979.5 | 541.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,062.5 | 562.5 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 750.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,667.0 | 1,542.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,583.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,662.5 | 1,804.2 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.5 | 1,583.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.5 | 1,042.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 416.5 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,750.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,447.9 | 6,581.2 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,458.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 145.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,562.5 | 3.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,683.3 | 452.1 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 145.5 | 3.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.6 | 258.3 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 258.3 | 3.74× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 258.3 | 3.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 812.5 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,477.1 | 6,533.3 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 258.3 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.5 | 1,416.5 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 216.6 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,056.2 | 1,870.8 | 3.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.0 | 458.0 | 3.78× faster |
| meshgrid | two 32-element vectors | 6,431.7 | 1,700.8 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,625.0 | 1,750.0 | 3.79× faster |
| identity | 32 × 32 | 1,237.7 | 326.5 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.0 | 1,000.0 | 3.79× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.5 | 1,000.0 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,792.0 | 1,000.0 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,072.9 | 6,610.4 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| ones | 1,024 elements | 696.9 | 183.1 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 214.5 | 3.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,812.5 | 1,000.0 | 3.81× faster |
| take | 3 elements | 592.1 | 155.2 | 3.82× faster |
| expand dims | 3 elements | 917.7 | 240.2 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 959.0 | 3.82× faster |
| expand dims | 1,024 elements | 919.4 | 240.4 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,285.5 | 6,591.7 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,454.2 | 1,420.9 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,458.3 | 1,420.9 | 3.84× faster |
| Output reuse: prod | 512 × 3, float64 | 3,833.4 | 991.6 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,395.5 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,427.1 | 6,562.5 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 645.5 | 166.5 | 3.88× faster |
| around | 1,024 elements | 793.3 | 204.6 | 3.88× faster |
| isneginf | 1,024 elements | 1,155.0 | 297.3 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 959.0 | 3.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 958.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,504.2 | 6,543.7 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.2 | 283.3 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,560.4 | 400.0 | 3.90× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.0 | 3.91× faster |
| stack | 3 elements | 1,237.5 | 316.8 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,187.5 | 1,583.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,193.7 | 812.5 | 3.93× faster |
| round | 1,024 elements | 772.0 | 196.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.5 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.5 | 131.5 | 3.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| ravel multi index | 3 elements | 601.2 | 151.7 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.0 | 1,458.0 | 3.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,200.0 | 804.2 | 3.98× faster |
| bincount | 1,024 elements | 1,550.2 | 389.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.1 | 126.7 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.8 | 131.6 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,542.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.5 | 113.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.6 | 135.4 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.6 | 131.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 1,020.5 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.0 | 1,541.0 | 4.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,000.0 | 4.04× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 158.3 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 404.2 | 4.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 458.0 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,188.0 | 2,000.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.2 | 126.6 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 408.3 | 4.10× faster |
| broadcast shapes | 1,024 elements | 767.7 | 186.5 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.2 | 128.9 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,041.5 | 4.12× faster |
| broadcast shapes | 3 elements | 770.8 | 186.7 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 187.5 | 4.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 1,042.0 | 4.14× faster |
| argmax | 1,024 elements | 1,297.5 | 312.9 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.7 | 132.1 | 4.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.5 | 2,292.0 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.1 | 131.6 | 4.16× faster |
| cumsum | 1,024 elements | 4,460.0 | 1,067.7 | 4.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 1,041.0 | 4.18× faster |
| integer true divide | 3 elements, int64 | 537.8 | 128.2 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 789.5 | 187.5 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.6 | 124.5 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 500.0 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.6 | 121.8 | 4.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 1,056.3 | 4.22× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.0 | 124.6 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,837.5 | 4,687.7 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.6 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,148.0 | 270.8 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.5 | 128.1 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 268.7 | 4.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,125.0 | 500.0 | 4.25× faster |
| ptp | 1,024 elements | 1,502.5 | 353.3 | 4.25× faster |
| integer divide | 3 elements, int64 | 544.9 | 128.1 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.5 | 1,458.0 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,064.6 | 483.4 | 4.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 1,000.0 | 4.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.0 | 375.0 | 4.28× faster |
| Output reuse: take | 512 × 3, float64 | 3,904.2 | 912.5 | 4.28× faster |
| Array method: mean | 1,024 elements | 1,382.7 | 323.1 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,250.0 | 4.28× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.2 | 128.2 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.0 | 128.0 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 191.7 | 4.30× faster |
| Array method: sum | 3 elements | 382.3 | 88.6 | 4.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,396.0 | 1,250.0 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,420.8 | 329.1 | 4.32× faster |
| identity | 2 × 2 | 923.7 | 213.5 | 4.33× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.9 | 124.3 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 625.0 | 4.33× faster |
| array split | 1,024 elements | 3,498.8 | 804.0 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,110.0 | 4,613.7 | 4.36× faster |
| interp.unordered | 3 elements | 514.2 | 117.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,083.0 | 4.39× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,177.1 | 950.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 917.0 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 604.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| interp | 3 elements | 510.0 | 115.2 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.6 | 466.7 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 183.3 | 4.43× faster |
| integer operator.true divide | 3 elements, int64 | 538.9 | 121.5 | 4.44× faster |
| split | 1,024 elements | 3,844.8 | 858.3 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| broadcast to | 3 elements | 1,376.0 | 305.6 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| broadcast to | 1,024 elements | 1,383.5 | 305.0 | 4.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,118.7 | 466.6 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,270.5 | 500.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.4 | 1,091.7 | 4.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 958.0 | 4.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 291.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.5 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| array split | 3 elements | 3,025.2 | 658.7 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,058.7 | 443.7 | 4.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 625.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| ones like | 1,024 elements | 874.4 | 187.3 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,362.5 | 291.7 | 4.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,770.5 | 1,020.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| zeros like | 1,024 elements | 792.5 | 168.9 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 442.0 | 94.1 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,771.0 | 2,292.0 | 4.70× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,529.1 | 325.0 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.2 | 479.1 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.8 | 545.8 | 4.71× faster |
| split | 3 elements | 3,357.3 | 712.5 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,825.0 | 1,445.9 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| full | 3 elements | 482.3 | 101.9 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.7 | 95.8 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.0 | 4.74× faster |
| meshgrid | two 3-element vectors | 5,909.0 | 1,246.2 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 457.0 | 96.2 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.9 | 445.8 | 4.76× faster |
| where | 3 elements | 519.7 | 109.2 | 4.76× faster |
| matmul | 3 elements | 515.3 | 108.2 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,716.7 | 6,822.9 | 4.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 457.3 | 95.2 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,604.5 | 333.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.4 | 1,002.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| full like | 3 elements | 589.8 | 121.5 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.3 | 95.7 | 4.86× faster |
| flatnonzero | 1,024 elements | 2,638.1 | 542.3 | 4.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,989.6 | 6,777.1 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.9 | 91.1 | 4.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 709.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.7 | 92.3 | 4.88× faster |
| nonzero | 1,024 elements | 2,391.0 | 487.3 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.0 | 92.2 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 820.8 | 166.6 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 478.6 | 97.1 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,877.1 | 583.3 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector addition | existing row, tuple as right operand | 455.1 | 92.1 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 481.2 | 97.3 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 917.0 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 917.0 | 4.95× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,889.6 | 583.3 | 4.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 481.5 | 96.5 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,916.0 | 583.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 291.5 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 833.3 | 166.6 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 541.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| vecdot | 3 elements | 466.9 | 93.3 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,469.0 | 1,087.3 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.3 | 92.9 | 5.04× faster |
| sum | 1,024 elements | 1,059.8 | 209.9 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.9 | 562.5 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.8 | 94.0 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,693.8 | 5,854.2 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 478.9 | 94.1 | 5.09× faster |
| repeat | 3 elements | 575.6 | 113.1 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,256.3 | 441.6 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 479.3 | 93.4 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 320.9 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,896.0 | 1,917.0 | 5.16× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.5 | 341.7 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,833.3 | 354.2 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 875.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 417.0 | 5.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 941.6 | 181.2 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 496.6 | 95.5 | 5.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 520.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| rad2deg | 1,024 elements | 1,273.3 | 244.4 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,308.3 | 5,806.3 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 375.0 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,020.5 | 1,917.0 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,270.5 | 625.0 | 5.23× faster |
| amin | 1,024 elements | 917.6 | 175.0 | 5.24× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,202.1 | 229.2 | 5.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 583.5 | 5.25× faster |
| degrees | 1,024 elements | 1,274.3 | 242.5 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,804.2 | 533.3 | 5.26× faster |
| clip | 1,024 elements | 1,880.9 | 357.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.5 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 583.0 | 5.29× faster |
| amax | 1,024 elements | 923.2 | 174.4 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 417.0 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 303.6 | 57.2 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 459.0 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 459.0 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,791.0 | 333.0 | 5.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.7 | 175.0 | 5.38× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,645.5 | 1,792.0 | 5.38× faster |
| Array method: all | 3 elements | 646.3 | 120.0 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,391.6 | 441.7 | 5.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,512.5 | 279.2 | 5.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,354.5 | 250.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 1,033.4 | 5.42× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,516.6 | 279.2 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,270.5 | 417.0 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.0 | 270.5 | 5.47× faster |
| interp.unordered | 1,024 elements | 51,900.6 | 9,477.3 | 5.48× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,854.5 | 1,791.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,432.5 | 1,532.5 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.1 | 5.52× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.2 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 716.6 | 129.1 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,633.3 | 649.6 | 5.59× faster |
| Array method: any | 1,024 elements | 1,132.9 | 202.5 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 833.0 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,167.0 | 917.0 | 5.63× faster |
| zeros like: dtype=bool | 512 elements | 775.0 | 137.5 | 5.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 312.5 | 5.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,008.3 | 529.1 | 5.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 458.0 | 5.69× faster |
| fabs | 1,024 elements | 1,285.8 | 226.0 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,389.6 | 770.9 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 604.5 | 5.72× faster |
| Array method: mean | 3 elements | 1,173.5 | 204.8 | 5.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 459.0 | 5.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,100.0 | 537.5 | 5.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,291.5 | 917.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,666.7 | 1,154.2 | 5.78× faster |
| argmin | 3 elements | 615.8 | 106.5 | 5.78× faster |
| argmax | 3 elements | 616.2 | 106.5 | 5.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,158.3 | 200.0 | 5.79× faster |
| tile | 1,024 elements | 1,869.4 | 322.7 | 5.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 917.0 | 5.79× faster |
| deg2rad | 1,024 elements | 1,273.2 | 219.2 | 5.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.9 | 162.5 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| radians | 1,024 elements | 1,274.4 | 218.3 | 5.84× faster |
| argwhere | 1,024 elements | 3,734.4 | 638.7 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,812.5 | 5.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 500.0 | 5.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,479.5 | 250.0 | 5.92× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,791.7 | 1,312.5 | 5.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,229.5 | 542.0 | 5.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,198.0 | 368.7 | 5.96× faster |
| searchsorted | 3 elements | 571.2 | 95.4 | 5.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 584.0 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,162.5 | 360.5 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| unique: return index | 512 elements | 13,587.5 | 2,258.3 | 6.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,520.5 | 416.5 | 6.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 542.0 | 6.07× faster |
| inner | 3 elements | 468.3 | 77.1 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| operator.matmul | 3 elements | 514.8 | 84.6 | 6.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,141.7 | 187.5 | 6.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,547.9 | 416.7 | 6.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,562.5 | 417.0 | 6.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| around | 3 elements | 616.5 | 100.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,400.0 | 387.5 | 6.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 956.3 | 154.2 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,089.6 | 175.0 | 6.23× faster |
| linspace: dtype=int64 | 512 samples | 3,777.1 | 604.1 | 6.25× faster |
| hstack | 3 elements | 838.3 | 133.6 | 6.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.0 | 729.5 | 6.28× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 129.2 | 6.29× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 1,377.0 | 6.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.2 | 258.4 | 6.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.2 | 6.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,245.9 | 195.9 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| argsort | 3 elements, non-monotonic | 747.5 | 116.0 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 458.0 | 6.46× faster |
| mean | 1,024 elements | 1,582.5 | 244.6 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,979.5 | 458.0 | 6.51× faster |
| unique: return index | 8 elements | 2,600.0 | 395.8 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,512.5 | 229.2 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 363.2 | 54.9 | 6.62× faster |
| dot | 3 elements | 363.7 | 54.9 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 458.0 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 362.1 | 54.2 | 6.68× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 175.0 | 6.69× faster |
| ones | 3 elements | 539.0 | 80.4 | 6.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 416.0 | 6.71× faster |
| diagflat | 32 elements | 2,542.3 | 376.5 | 6.75× faster |
| Output reuse: amin | 8 × 3, float64 | 1,241.6 | 183.3 | 6.77× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,667.0 | 833.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,164.6 | 170.9 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.6 | 658.4 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| ones like | 3 elements | 704.6 | 102.5 | 6.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 333.0 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,260.4 | 2,941.7 | 6.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.5 | 6.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,479.5 | 500.0 | 6.96× faster |
| round | 3 elements | 589.2 | 84.6 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| 3D vector squared length | pre-existing rows | 381.2 | 53.9 | 7.07× faster |
| squared length | 3 elements | 380.6 | 53.8 | 7.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 291.5 | 7.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 347.9 | 7.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| argmin | 1,024 elements | 1,299.4 | 182.3 | 7.13× faster |
| 2D vector squared length | pre-existing rows | 379.8 | 53.2 | 7.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,125.0 | 437.5 | 7.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 417.0 | 7.15× faster |
| isclose | 1,024 elements | 9,733.1 | 1,361.0 | 7.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 375.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 3,008.3 | 416.7 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 375.0 | 7.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,710.5 | 1,758.4 | 7.23× faster |
| linspace: dtype=bool | 512 samples | 3,404.2 | 470.8 | 7.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,443.7 | 337.5 | 7.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 458.5 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,391.6 | 1,695.9 | 7.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,393.8 | 1,691.7 | 7.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 417.0 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.5 | 1,584.0 | 7.47× faster |
| isposinf | 1,024 elements | 1,476.7 | 197.5 | 7.48× faster |
| outer | 3 elements | 1,083.3 | 144.8 | 7.48× faster |
| allclose | 1,024 elements | 10,675.8 | 1,426.7 | 7.48× faster |
| cumsum | 3 elements | 848.5 | 113.3 | 7.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,841.7 | 379.2 | 7.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 437.5 | 7.52× faster |
| ptp | 3 elements | 1,314.4 | 174.4 | 7.54× faster |
| linspace: dtype=float64 | 8 samples | 2,593.8 | 341.7 | 7.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.3 | 197.9 | 7.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.2 | 125.0 | 7.63× faster |
| random.uniform | 3 elements | 1,059.8 | 137.5 | 7.71× faster |
| Arguments: interp period | 8 elements | 5,393.7 | 697.9 | 7.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,155.9 | 149.4 | 7.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,927.0 | 2,704.1 | 7.74× faster |
| nansum | 1,024 elements, finite/NaN | 4,177.9 | 533.7 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,979.0 | 250.0 | 7.92× faster |
| isneginf | 3 elements | 799.6 | 101.0 | 7.92× faster |
| outer | 1,024 elements | 8,511.5 | 1,072.7 | 7.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| squared distance | 3 elements | 627.4 | 77.8 | 8.06× faster |
| 3D vector squared distance | pre-existing rows | 627.6 | 77.7 | 8.08× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.9 | 129.2 | 8.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| zeros like | 3 elements | 633.1 | 77.6 | 8.16× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,639.6 | 200.0 | 8.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.7 | 200.0 | 8.21× faster |
| prod | 3 elements | 846.9 | 102.1 | 8.29× faster |
| linspace: endpoint=False | 512 samples | 2,627.0 | 316.7 | 8.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.7 | 502.1 | 8.35× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 116.7 | 8.35× faster |
| 2D vector squared distance | pre-existing rows | 625.2 | 74.8 | 8.36× faster |
| cross | 1,024 × 3 | 14,961.7 | 1,788.7 | 8.36× faster |
| linspace: retstep=True | 512 samples | 2,866.7 | 341.7 | 8.39× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,156.2 | 137.5 | 8.41× faster |
| diagflat | 3 elements | 2,247.3 | 266.9 | 8.42× faster |
| indices | 2 × 2 | 1,497.9 | 177.7 | 8.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,454.1 | 645.9 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,666.5 | 1,375.0 | 8.48× faster |
| linspace: dtype=bool | 8 samples | 2,760.4 | 325.0 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.2 | 8.51× faster |
| cumprod | 3 elements | 805.3 | 94.2 | 8.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.5 | 375.0 | 8.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,256.2 | 145.8 | 8.62× faster |
| any | 3 elements | 1,104.6 | 126.7 | 8.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,093.7 | 354.2 | 8.73× faster |
| linspace: retstep=True | 8 samples | 2,418.8 | 275.0 | 8.80× faster |
| distance | 3 elements | 948.1 | 106.0 | 8.94× faster |
| 3D vector distance | pre-existing rows | 946.9 | 105.8 | 8.95× faster |
| linspace: endpoint=False | 8 samples | 2,212.5 | 245.9 | 9.00× faster |
| interp.periodic | 3 elements | 5,277.1 | 578.5 | 9.12× faster |
| 2D vector distance | pre-existing rows | 945.5 | 103.1 | 9.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 129.2 | 9.29× faster |
| amax | 3 elements | 819.2 | 86.7 | 9.45× faster |
| linspace | 1,024 elements | 2,978.1 | 313.2 | 9.51× faster |
| sum | 3 elements | 851.5 | 89.3 | 9.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,396.0 | 250.0 | 9.58× faster |
| amin | 3 elements | 821.7 | 85.5 | 9.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.8 | 225.0 | 9.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 625.0 | 9.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.1 | 220.9 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,146.0 | 625.0 | 9.83× faster |
| isposinf | 3 elements | 1,016.5 | 102.9 | 9.88× faster |
| Output reuse: mean | 8 × 3, float64 | 2,052.1 | 206.3 | 9.95× faster |
| clip | 3 elements | 1,172.3 | 117.4 | 9.99× faster |
| roll | 1,024 elements | 3,502.1 | 346.9 | 10.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,797.9 | 175.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.0 | 625.0 | 10.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,641.6 | 158.3 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,542.0 | 625.0 | 10.47× faster |
| linalg.norm | 3 elements | 673.5 | 62.0 | 10.86× faster |
| 3D vector length (norm) | pre-existing rows | 680.4 | 62.0 | 10.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,433.3 | 675.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 584.0 | 11.06× faster |
| mean | 3 elements | 1,383.8 | 124.8 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 679.4 | 61.0 | 11.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 208.0 | 11.22× faster |
| nansum | 3 elements, finite/NaN | 2,126.9 | 187.9 | 11.32× faster |
| interp | 1,024 elements | 4,958.7 | 424.6 | 11.68× faster |
| random.randint | 3 elements | 2,213.1 | 187.7 | 11.79× faster |
| any | 1,024 elements | 1,506.5 | 127.5 | 11.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,966.7 | 1,245.8 | 12.01× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 120.9 | 12.41× faster |
| all | 3 elements | 1,057.0 | 84.6 | 12.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,792.0 | 459.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.0 | 458.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.5 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| Output reuse: std | 8 × 3, float64 | 5,400.0 | 425.0 | 12.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,083.3 | 400.0 | 12.71× faster |
| unique: return counts | 8 elements | 4,395.9 | 345.9 | 12.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,583.3 | 200.0 | 12.92× faster |
| linalg.det | 3 × 3 | 1,430.5 | 110.7 | 12.92× faster |
| determinant | 3 × 3 | 1,435.8 | 110.6 | 12.98× faster |
| roll | 3 elements | 3,287.1 | 249.2 | 13.19× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,695.8 | 2,325.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,146.0 | 458.0 | 13.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,650.0 | 566.7 | 13.50× faster |
| argwhere | 3 elements | 1,249.0 | 91.9 | 13.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.0 | 458.0 | 13.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 170.9 | 13.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,262.5 | 2,258.4 | 13.84× faster |
| tile | 3 elements | 1,608.5 | 115.6 | 13.91× faster |
| Arguments: unique equal nan | 8 elements | 4,358.4 | 312.5 | 13.95× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.3 | 13.97× faster |
| normalize | 3 elements | 1,090.7 | 77.4 | 14.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 437.5 | 14.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| linspace | 3 elements | 2,301.7 | 162.2 | 14.19× faster |
| 3D vector normalization | pre-existing rows | 1,111.5 | 76.8 | 14.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,700.0 | 2,325.0 | 14.49× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,989.6 | 2,302.1 | 14.76× faster |
| 2D vector normalization | pre-existing rows | 1,111.8 | 75.2 | 14.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.0 | 417.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 333.0 | 14.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,646.0 | 375.0 | 15.06× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,020.5 | 333.0 | 15.08× faster |
| Arguments: unique options | 8 elements | 7,627.1 | 504.2 | 15.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,210.4 | 333.3 | 15.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,779.2 | 816.7 | 15.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,895.5 | 375.0 | 15.72× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,902.1 | 433.4 | 15.93× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,627.1 | 1,716.7 | 16.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,785.4 | 1,716.7 | 16.19× faster |
| Arguments: var correction | 8 × 3, float64 | 5,127.1 | 316.6 | 16.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,416.5 | 333.0 | 16.27× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,510.4 | 337.5 | 16.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,437.0 | 333.0 | 16.33× faster |
| nanmax | 3 elements, finite/NaN | 1,511.0 | 92.5 | 16.34× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 333.5 | 16.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,833.3 | 1,699.0 | 16.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,725.0 | 1,691.7 | 16.39× faster |
| nanmin | 3 elements, finite/NaN | 1,510.6 | 91.9 | 16.44× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,052.1 | 1,691.7 | 16.58× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.0 | 333.0 | 16.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,089.6 | 300.0 | 16.97× faster |
| random.seed | seed value | 1,513.3 | 88.1 | 17.18× faster |
| Arguments: std correction | 8 × 3, float64 | 5,410.5 | 312.5 | 17.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,412.5 | 310.4 | 17.44× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,720.8 | 1,445.8 | 17.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,762.5 | 1,447.9 | 17.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,431.3 | 1,420.9 | 18.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,772.9 | 1,425.0 | 18.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,004.2 | 687.5 | 18.92× faster |
| Array protocol: contains | 3 int64 elements | 961.3 | 50.5 | 19.04× faster |
| unique | 3 elements | 3,792.0 | 189.5 | 20.01× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,977.1 | 595.8 | 26.82× faster |
| std | 3 elements | 4,696.5 | 172.9 | 27.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,939.4 | 1,317.9 | 28.79× faster |
| unique: axis=0, return index | 8 × 2 | 12,931.2 | 433.3 | 29.84× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,020.8 | 591.7 | 30.46× faster |
| unique: axis=0, return counts | 512 × 2 | 126,177.1 | 3,950.0 | 31.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 173,131.2 | 5,404.1 | 32.04× faster |
| unique: axis=0, return counts | 8 × 2 | 14,731.3 | 441.7 | 33.35× faster |
| isclose | 3 elements | 7,423.1 | 216.0 | 34.37× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,722.9 | 3,991.7 | 35.75× faster |
| unique: axis=0, return index | 512 × 2 | 135,264.6 | 3,427.0 | 39.47× faster |
| allclose | 3 elements | 8,310.8 | 125.2 | 66.38× faster |
| 3D vector cross product | pre-existing rows | 9,573.8 | 81.3 | 117.76× faster |
| cross | 3 elements | 9,568.3 | 80.9 | 118.27× faster |
| Array protocol: repr | 3 int64 elements | 10,036.3 | 82.4 | 121.80× faster |
| coplanar | 4 points | 11,699.8 | 49.4 | 236.84× faster |
| coplanar | 1,024 points | 695,398.3 | 1,082.7 | 642.28× faster |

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

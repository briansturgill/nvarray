# nvarray full benchmark (arm64, darwin)

**2026-12-16 02:13 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 2,162.5 | 2,625.0 | 1.21× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 335.5 | 1.10× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.0 | 2,835.2 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,050.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.4 | 1.02× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 59.2 | 59.2 | same speed |
| asarray | 1,024 elements | 58.8 | 58.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,958.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,093.8 | 11,868.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 218.9 | 208.3 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 202.7 | 192.7 | 1.05× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,052.1 | 10,899.2 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,667.0 | 1.11× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 408.4 | 366.7 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,833.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,685.2 | 46,786.9 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,668.1 | 51,397.7 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,639.4 | 58,190.4 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.2 | 1,075.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,921.9 | 38,512.7 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,458.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,583.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 152.1 | 128.7 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,852.1 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Array method: transpose | 3 elements | 152.9 | 129.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,625.0 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,308.4 | 5,318.8 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 18,792.0 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 770.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.7 | 8,762.5 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,804.2 | 5,550.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,714.0 | 1,394.4 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,266.2 | 5,861.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 608.3 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.2 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.2 | 1.26× faster |
| fromiter | 1,024 elements | 11,804.8 | 9,313.5 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 4,777.0 | 1.28× faster |
| concatenate | 3 elements | 381.9 | 298.1 | 1.28× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 250.0 | 1.28× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 245.9 | 1.29× faster |
| mod | 1,024 elements | 5,228.8 | 4,057.5 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.2 | 132.5 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 341.7 | 1.29× faster |
| arctan2 | 1,024 elements | 6,880.7 | 5,311.6 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 7,395.5 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.9 | 101.7 | 1.30× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 250.0 | 1.30× faster |
| vecdot | 1,024 elements | 612.9 | 470.8 | 1.30× faster |
| remainder | 1,024 elements | 5,252.3 | 4,033.6 | 1.30× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,400.0 | 1,066.7 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 237.5 | 1.32× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 250.0 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,167.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 143.2 | 108.4 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,406.2 | 11,641.7 | 1.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,425.0 | 11,652.0 | 1.32× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.9 | 241.7 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 200.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,808.3 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 189.5 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,681.3 | 11,679.1 | 1.34× faster |
| squeeze | 1 × 3 | 193.5 | 143.8 | 1.35× faster |
| Output reuse: cos | 8 × 3, float64 | 310.4 | 229.2 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 520.5 | 1.36× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 254.2 | 1.36× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 229.1 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,473.3 | 1,078.5 | 1.37× faster |
| concatenate | 1,024 elements | 679.8 | 495.6 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 833.0 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 6,666.0 | 1.38× faster |
| zeros | 1,024 elements | 242.6 | 176.4 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,812.5 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 6,979.5 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 7,437.5 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 245.8 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,204.2 | 864.6 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,354.5 | 3,125.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,750.0 | 1.39× faster |
| float64 | scalar 3 | 85.4 | 61.2 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,250.5 | 1.40× faster |
| Output reuse: sin | 512 × 3, float64 | 3,773.0 | 2,695.8 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,229.5 | 1.40× faster |
| float64 | scalar 1,024 | 85.2 | 60.8 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 416.0 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 566.7 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,750.0 | 1.40× faster |
| Output reuse: tan | 8 × 3, float64 | 322.9 | 229.2 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 183.3 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,437.5 | 1,729.5 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 354.5 | 1.41× faster |
| right shift | 1,024 elements | 494.5 | 348.9 | 1.42× faster |
| left shift | 1,024 elements | 468.6 | 330.5 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 308.4 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 508.0 | 356.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 508.3 | 355.8 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 237.5 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,875.0 | 6,125.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 3,245.8 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 304.2 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 806.2 | 554.2 | 1.45× faster |
| operator.right shift | 1,024 elements | 503.4 | 345.3 | 1.46× faster |
| log | 1,024 elements | 3,186.5 | 2,182.3 | 1.46× faster |
| operator.left shift | 1,024 elements | 477.9 | 326.5 | 1.46× faster |
| frombuffer.writable | 3 elements | 138.5 | 94.6 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,042.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 2,083.0 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 139.4 | 94.6 | 1.47× faster |
| divide | 1,024 elements | 487.0 | 330.4 | 1.47× faster |
| true divide | 1,024 elements | 487.4 | 330.5 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,049.1 | 1,387.9 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,333.0 | 1.48× faster |
| atleast 1d | 3 elements | 160.4 | 107.7 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,607.4 | 1,077.9 | 1.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 550.0 | 1.50× faster |
| sqrt out | 512 elements | 425.0 | 283.3 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,479.2 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 8,167.0 | 1.50× faster |
| logical xor | 1,024 elements | 969.6 | 644.2 | 1.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,145.8 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,624.0 | 1,073.7 | 1.51× faster |
| sqrt | 1,024 elements | 594.5 | 392.4 | 1.52× faster |
| Array method: reshape | 3 elements | 143.4 | 94.3 | 1.52× faster |
| flip | 1,024 elements | 271.0 | 177.9 | 1.52× faster |
| cos | 1,024 elements | 2,850.9 | 1,871.3 | 1.52× faster |
| atleast 1d | 1,024 elements | 162.3 | 106.5 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.5 | 679.1 | 1.52× faster |
| nvarray | 1,024 elements | 245.4 | 160.7 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 8,333.0 | 1.53× faster |
| Output reuse: invert | 512 × 3, int64 | 433.3 | 283.4 | 1.53× faster |
| flip | 3 elements | 271.7 | 177.7 | 1.53× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| sin | 1,024 elements | 2,770.6 | 1,797.1 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 7,833.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 279.2 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 7,625.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| iterable | 3 elements | 92.3 | 59.2 | 1.56× faster |
| maximum | 1,024 elements | 501.1 | 321.2 | 1.56× faster |
| log2 | 1,024 elements | 3,304.0 | 2,117.1 | 1.56× faster |
| repeat | 1,024 elements | 1,257.5 | 805.6 | 1.56× faster |
| prod | 1,024 elements | 2,122.3 | 1,358.3 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 210.4 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 287.5 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 173.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| iterable | 1,024 elements | 93.3 | 59.2 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,208.0 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 237.5 | 1.58× faster |
| in-place mod | 1,024 elements | 2,041.5 | 1,291.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,770.5 | 1,750.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,562.5 | 2,250.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 160.5 | 1.58× faster |
| minimum | 1,024 elements | 501.9 | 316.2 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,167.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 1,750.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,750.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,958.5 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 279.2 | 1.60× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 3,247.9 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 416.0 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 562.5 | 1.61× faster |
| isnan | 1,024 elements | 379.4 | 234.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.5 | 1,958.0 | 1.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,458.5 | 3,375.0 | 1.62× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.0 | 2,797.9 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 1,750.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,312.5 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,877.8 | 1,153.9 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 270.5 | 166.0 | 1.63× faster |
| isinf | 1,024 elements | 382.1 | 234.2 | 1.63× faster |
| empty | 1,024 elements | 144.9 | 88.8 | 1.63× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 2,879.2 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 354.2 | 1.64× faster |
| log10 | 1,024 elements | 3,573.8 | 2,183.3 | 1.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,334.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,292.0 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,125.0 | 1.64× faster |
| sinh | 1,024 elements | 3,438.7 | 2,082.7 | 1.65× faster |
| var | 3 elements | 4,397.3 | 2,644.2 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 408.4 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| var | 1,024 elements | 5,192.5 | 3,113.5 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,089.5 | 1,250.0 | 1.67× faster |
| expm1 | 1,024 elements | 3,233.5 | 1,934.0 | 1.67× faster |
| Array method: copy | 1,024 elements | 332.9 | 198.3 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,750.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,187.5 | 1,292.0 | 1.69× faster |
| frombuffer | 3 elements | 158.1 | 93.3 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,792.0 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 647.9 | 381.2 | 1.70× faster |
| pow | 3 elements | 281.9 | 165.7 | 1.70× faster |
| array | 3 elements | 225.6 | 132.6 | 1.70× faster |
| Array method: flatten | 1,024 elements | 340.9 | 200.2 | 1.70× faster |
| power | 3 elements | 281.9 | 165.5 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 645.9 | 379.1 | 1.70× faster |
| frombuffer | 1,024 elements | 159.2 | 93.1 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 641.7 | 375.0 | 1.71× faster |
| square | 1,024 elements | 402.3 | 234.2 | 1.72× faster |
| empty | 3 elements | 120.3 | 70.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 1,792.0 | 1.72× faster |
| sin out | 8 elements | 266.7 | 154.2 | 1.73× faster |
| trunc | 1,024 elements | 409.4 | 236.7 | 1.73× faster |
| square | 3 elements | 235.0 | 135.8 | 1.73× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,216.7 | 3,579.2 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.5 | 1.75× faster |
| arccos | 1,024 elements | 4,172.8 | 2,384.3 | 1.75× faster |
| sin out | 512 elements | 1,772.9 | 1,012.5 | 1.75× faster |
| nvarray | 3 elements | 129.4 | 73.9 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,835.1 | 1,047.4 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.0 | 1.75× faster |
| integer mod | 1,024 elements, int64 | 1,834.5 | 1,046.2 | 1.75× faster |
| zeros | 3 elements | 129.9 | 73.9 | 1.76× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.8 | 225.0 | 1.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,475.0 | 3,097.9 | 1.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.8 | 1,044.2 | 1.77× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| round.decimals | 1,024 elements | 1,944.6 | 1,097.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,584.0 | 1.77× faster |
| around.decimals | 1,024 elements | 1,943.1 | 1,094.2 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,052.2 | 1,714.6 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,991.7 | 5,608.3 | 1.78× faster |
| fromiter | 3 elements | 351.7 | 197.3 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.7 | 3,275.0 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.5 | 6,208.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 241.7 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| isfinite | 1,024 elements | 366.9 | 204.4 | 1.80× faster |
| trunc | 3 elements | 239.8 | 133.5 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,084.0 | 6,167.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,646.0 | 2,583.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| logical not | 1,024 elements | 632.2 | 350.6 | 1.80× faster |
| ndim | 1,024 elements | 127.5 | 70.4 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.9 | 287.5 | 1.81× faster |
| arctan | 1,024 elements | 3,910.6 | 2,154.8 | 1.81× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 229.2 | 1.82× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 458.5 | 1.82× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 229.2 | 1.82× faster |
| ndim | 3 elements | 128.1 | 70.4 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.3 | 141.6 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 737.5 | 404.2 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.4 | 183.4 | 1.83× faster |
| sqrt out | 8 elements | 243.8 | 133.3 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 295.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| linalg.norm | 1,024 elements | 827.9 | 451.8 | 1.83× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 400.0 | 1.83× faster |
| Output reuse: positive | 8 × 3, float64 | 260.5 | 141.7 | 1.84× faster |
| fmin | 1,024 elements | 498.1 | 270.4 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 187.5 | 1.84× faster |
| Array method: flatten | 3 elements | 175.3 | 94.8 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.7 | 441.6 | 1.85× faster |
| Array method: copy | 3 elements | 170.1 | 91.7 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,187.5 | 1.86× faster |
| integer add | 1,024 elements, int64 | 450.2 | 241.8 | 1.86× faster |
| add | 1,024 elements | 458.9 | 246.3 | 1.86× faster |
| fmax | 1,024 elements | 497.9 | 267.1 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| multiply | 1,024 elements | 457.8 | 245.2 | 1.87× faster |
| subtract | 1,024 elements | 457.0 | 244.4 | 1.87× faster |
| arange | 1,024 elements | 425.5 | 227.5 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 818.8 | 437.5 | 1.87× faster |
| diagonal | 1 × 3 | 402.7 | 215.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 135.4 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,556.3 | 829.2 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 449.3 | 239.2 | 1.88× faster |
| rint | 1,024 elements | 391.7 | 207.5 | 1.89× faster |
| hypot | 1,024 elements | 2,276.4 | 1,203.9 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 3,520.8 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 7,083.0 | 1.90× faster |
| fmin.different | 1,024 elements | 473.3 | 249.4 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.7 | 245.8 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| ceil | 1,024 elements | 401.0 | 211.1 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 395.5 | 208.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,625.0 | 5,583.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 437.5 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,354.5 | 1.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,354.5 | 1.91× faster |
| tan | 1,024 elements | 3,562.1 | 1,861.2 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 5,333.0 | 1.91× faster |
| mod | 3 elements | 271.4 | 141.7 | 1.92× faster |
| remainder | 3 elements | 271.6 | 141.8 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 6,916.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,625.0 | 5,542.0 | 1.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 256.3 | 133.4 | 1.92× faster |
| floor | 1,024 elements | 406.8 | 211.7 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 256.2 | 133.3 | 1.92× faster |
| diagonal | 32 × 32 | 406.0 | 211.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,012.5 | 525.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.5 | 5,292.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| log1p | 1,024 elements | 4,582.9 | 2,360.4 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.5 | 434.1 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| integer operator.add | 1,024 elements, int64 | 463.8 | 238.2 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 241.7 | 1.95× faster |
| size | 3 elements | 145.6 | 74.6 | 1.95× faster |
| atleast 2d | 1,024 elements | 303.8 | 155.6 | 1.95× faster |
| subtract | 3 elements | 259.7 | 132.7 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.3 | 236.2 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,125.0 | 1.96× faster |
| bitwise and | 1,024 elements | 451.4 | 229.8 | 1.96× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 129.2 | 1.97× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 304.2 | 1.97× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 304.2 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| add | 3 elements | 261.8 | 132.7 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.8 | 162.5 | 1.97× faster |
| size | 1,024 elements | 146.5 | 74.2 | 1.97× faster |
| bincount | 3 elements | 231.3 | 117.1 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,750.0 | 1.98× faster |
| bitwise or | 1,024 elements | 453.6 | 229.4 | 1.98× faster |
| multiply | 3 elements | 261.7 | 132.1 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,334.0 | 1.98× faster |
| empty like | 3 elements | 180.0 | 90.8 | 1.98× faster |
| atleast 2d | 3 elements | 307.9 | 155.2 | 1.98× faster |
| bitwise xor | 1,024 elements | 456.1 | 229.8 | 1.98× faster |
| arcsinh | 3 elements | 252.9 | 126.9 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 724.6 | 363.5 | 1.99× faster |
| abs | 1,024 elements | 406.4 | 203.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| fmin | 3 elements | 263.3 | 131.7 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,792.0 | 2.00× faster |
| normalize | 1,024 elements | 1,484.8 | 742.6 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 1,917.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 1,917.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 160.4 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.8 | 135.4 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,020.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,584.0 | 1,791.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.5 | 208.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| operator.divmod | 1,024 elements | 2,241.0 | 1,115.8 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,604.5 | 1,791.0 | 2.01× faster |
| integer divmod | 1,024 elements, int64 | 2,222.5 | 1,103.1 | 2.01× faster |
| copysign | 3 elements | 259.0 | 128.3 | 2.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 370.9 | 2.02× faster |
| fabs | 3 elements | 232.5 | 114.8 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 279.2 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,185.4 | 2.03× faster |
| signbit | 1,024 elements | 348.5 | 171.5 | 2.03× faster |
| copy | 1,024 elements | 447.9 | 220.4 | 2.03× faster |
| integer less | 1,024 elements, int64 | 432.6 | 212.4 | 2.04× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 577.1 | 283.3 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer abs | 1,024 elements, int64 | 405.4 | 198.5 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 279.2 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,621.3 | 790.6 | 2.05× faster |
| integer positive | 1,024 elements, int64 | 402.0 | 196.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,333.0 | 1,625.0 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 738.4 | 360.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 833.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,334.0 | 1,625.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,021.0 | 1,958.0 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 395.5 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,166.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.5 | 1,500.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,084.0 | 1,500.0 | 2.06× faster |
| fmax | 3 elements | 264.2 | 128.5 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,621.3 | 788.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 402.0 | 195.2 | 2.06× faster |
| operator.xor | 1,024 elements | 470.0 | 228.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 466.1 | 225.6 | 2.07× faster |
| negative | 1,024 elements | 411.1 | 198.8 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,252.1 | 1,087.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 2,292.0 | 2.07× faster |
| integer absolute | 1,024 elements, int64 | 402.5 | 194.2 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,020.5 | 1,937.5 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,854.5 | 5,708.5 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.6 | 224.2 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| power | 1,024 elements | 7,688.3 | 3,688.7 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 1,709.0 | 2.08× faster |
| pow | 1,024 elements | 7,689.1 | 3,688.6 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,479.0 | 5,500.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 2,250.0 | 2.09× faster |
| arcsin | 3 elements | 242.5 | 115.8 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,958.5 | 5,709.0 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 433.6 | 207.0 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,750.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 436.2 | 208.0 | 2.10× faster |
| arange | 3 elements | 258.0 | 123.0 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 434.1 | 206.9 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,542.0 | 5,500.0 | 2.10× faster |
| divmod | 1,024 elements | 5,281.7 | 2,515.8 | 2.10× faster |
| absolute | 1,024 elements | 411.5 | 195.9 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 792.0 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 436.2 | 206.9 | 2.11× faster |
| radians | 3 elements | 228.4 | 108.3 | 2.11× faster |
| rad2deg | 3 elements | 230.2 | 109.1 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 1,062.5 | 2.12× faster |
| degrees | 3 elements | 233.0 | 110.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,687.5 | 2,209.0 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,825.0 | 7,925.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| 3D vector subtraction | pre-existing rows | 273.1 | 128.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.5 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,583.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,625.0 | 2.13× faster |
| floor divide | 3 elements | 271.4 | 127.5 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 312.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| deg2rad | 3 elements | 232.2 | 108.9 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 442.3 | 207.3 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.8 | 107.7 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| Array method: astype | 3 elements | 213.3 | 99.8 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 2,886.4 | 1,348.5 | 2.14× faster |
| logical xor | 3 elements | 261.0 | 121.7 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,247.9 | 1,975.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 5,292.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,396.0 | 5,292.0 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| logical or | 3 elements | 262.9 | 122.0 | 2.15× faster |
| bitwise not | 1,024 elements | 407.0 | 188.4 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.3 | 128.6 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| bitwise invert | 1,024 elements | 406.3 | 187.3 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,854.5 | 5,458.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.6 | 206.9 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 959.0 | 2.17× faster |
| integer operator.less | 1,024 elements, int64 | 449.6 | 206.8 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 958.0 | 2.17× faster |
| invert | 1,024 elements | 407.1 | 187.2 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 449.8 | 206.8 | 2.18× faster |
| integer operator.positive | 1,024 elements, int64 | 408.1 | 187.6 | 2.18× faster |
| 2D vector subtraction | pre-existing rows | 271.5 | 124.8 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,812.5 | 2,209.0 | 2.18× faster |
| 3D vector addition | pre-existing rows | 278.2 | 127.6 | 2.18× faster |
| sign | 1,024 elements | 977.0 | 448.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.8 | 206.8 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.2 | 206.8 | 2.19× faster |
| log1p | 3 elements | 242.9 | 110.8 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 835.4 | 2.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.5 | 125.5 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 199.6 | 90.6 | 2.20× faster |
| rint | 3 elements | 228.5 | 103.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,333.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,541.0 | 5,229.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,562.5 | 5,229.5 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.9 | 127.5 | 2.22× faster |
| 2D vector addition | pre-existing rows | 276.7 | 124.7 | 2.22× faster |
| Array method: min | 1,024 elements | 466.7 | 210.1 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 4,417.0 | 2.22× faster |
| Array method: max | 1,024 elements | 465.9 | 209.7 | 2.22× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.9 | 207.4 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| sinh | 3 elements | 235.4 | 105.8 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,834.0 | 4,417.0 | 2.23× faster |
| fmin.different | 3 elements | 239.2 | 107.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.5 | 4,250.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.0 | 1,334.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,772.1 | 1,686.2 | 2.24× faster |
| log | 3 elements | 236.0 | 105.4 | 2.24× faster |
| integer operator.negative | 1,024 elements, int64 | 409.4 | 182.8 | 2.24× faster |
| log10 | 3 elements | 240.8 | 107.5 | 2.24× faster |
| expm1 | 3 elements | 240.2 | 107.1 | 2.24× faster |
| unique | 1,024 elements | 13,687.5 | 6,099.7 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 1,020.5 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,791.5 | 5,250.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| log2 | 3 elements | 242.3 | 107.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,970.8 | 8,864.5 | 2.25× faster |
| logical and | 1,024 elements | 1,056.9 | 467.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,520.5 | 4,209.0 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.0 | 182.9 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,791.5 | 5,209.0 | 2.26× faster |
| arctan | 3 elements | 242.3 | 106.9 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 411.2 | 181.2 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,292.0 | 2.27× faster |
| exp | 3 elements | 238.3 | 104.8 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| empty like | 1,024 elements | 207.1 | 90.8 | 2.28× faster |
| operator.divmod | 3 elements | 606.3 | 265.7 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 292.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 292.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 437.5 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 5,000.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,438.0 | 5,000.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,509.8 | 1,970.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| in-place power | 1,024 elements | 667.0 | 291.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,014.6 | 5,672.9 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.5 | 417.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,104.5 | 3,958.0 | 2.30× faster |
| shape | 1,024 elements | 136.7 | 59.4 | 2.30× faster |
| shape | 3 elements | 137.7 | 59.6 | 2.31× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,925.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,667.0 | 3,750.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,020.5 | 3,895.5 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,573.7 | 679.2 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,574.6 | 679.3 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,041.0 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,041.0 | 2.32× faster |
| true divide | 3 elements | 255.1 | 109.8 | 2.32× faster |
| Array method: all | 1,024 elements | 1,084.8 | 466.8 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.8 | 450.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| divide | 3 elements | 256.0 | 109.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,150.0 | 920.8 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,687.5 | 3,709.0 | 2.34× faster |
| signbit | 3 elements | 229.2 | 97.7 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| vstack | 1,024 elements | 1,474.2 | 628.3 | 2.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 275.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,209.0 | 1,791.5 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 416.0 | 2.35× faster |
| integer divmod | 3 elements, int64 | 599.1 | 254.4 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 187.5 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,464.5 | 5,712.5 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 275.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,047.9 | 5,510.4 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,586.8 | 670.0 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,189.6 | 5,566.6 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,792.0 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 166.6 | 2.38× faster |
| Arguments: var correction | 512 × 3, float64 | 13,150.0 | 5,533.3 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.5 | 333.0 | 2.38× faster |
| isnan | 3 elements | 235.8 | 99.2 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| integer add | 3 elements, int64 | 255.5 | 107.4 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 875.0 | 2.38× faster |
| arctan2 | 3 elements | 269.5 | 113.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,187.5 | 2.39× faster |
| isfinite | 3 elements | 236.0 | 98.8 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,291.5 | 1,792.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,684.2 | 9,046.9 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| integer subtract | 3 elements, int64 | 255.6 | 106.1 | 2.41× faster |
| integer multiply | 3 elements, int64 | 258.4 | 107.2 | 2.41× faster |
| copy | 3 elements | 283.3 | 117.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,000.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 1,750.0 | 2.42× faster |
| isinf | 3 elements | 238.1 | 98.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,084.0 | 2.42× faster |
| count nonzero | 3 elements | 165.4 | 68.3 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 395.5 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,277.0 | 527.0 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 245.8 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 292.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 292.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| maximum | 3 elements | 264.7 | 109.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,834.0 | 1,167.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 334.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.5 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.3 | 166.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,041.5 | 3,708.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| minimum | 3 elements | 264.7 | 108.1 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,631.3 | 5,564.6 | 2.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 166.7 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,700.0 | 5,583.4 | 2.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 100.0 | 2.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 891.7 | 362.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,125.0 | 3,708.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| arccos | 3 elements | 236.7 | 96.1 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,167.0 | 2.46× faster |
| integer pow | 3 elements, int64 | 256.0 | 103.9 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.7 | 2.47× faster |
| integer power | 3 elements, int64 | 255.9 | 103.8 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,575.0 | 5,498.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 558.3 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 402.1 | 162.5 | 2.47× faster |
| cos | 3 elements | 235.1 | 94.8 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 250.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,500.0 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,562.5 | 1,833.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| tan | 3 elements | 234.8 | 94.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,416.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| unravel index | 3 elements | 459.2 | 183.5 | 2.50× faster |
| transpose | 1 × 3 | 239.4 | 95.4 | 2.51× faster |
| transpose | 16 × 64 | 241.2 | 96.0 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,539.6 | 3,791.6 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,708.0 | 3,459.0 | 2.52× faster |
| sin | 3 elements | 233.8 | 92.8 | 2.52× faster |
| column stack | 1,024 elements | 1,839.2 | 730.0 | 2.52× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 959.0 | 2.52× faster |
| Output reuse: minimum | 512 × 3, float64 | 966.7 | 383.4 | 2.52× faster |
| ceil | 3 elements | 232.3 | 92.1 | 2.52× faster |
| unique: return counts | 512 elements | 7,529.2 | 2,975.0 | 2.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 383.3 | 2.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,077.1 | 425.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,167.0 | 2.54× faster |
| logical and | 3 elements | 263.1 | 103.6 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 229.5 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.5 | 229.5 | 2.54× faster |
| squared distance | 1,024 elements | 977.1 | 383.7 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| hypot | 3 elements | 260.0 | 101.8 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,687.5 | 1,834.0 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,908.3 | 2,697.9 | 2.56× faster |
| sign | 3 elements | 235.7 | 91.9 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,041.5 | 2,354.5 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 854.5 | 333.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,487.5 | 579.2 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| positive | 3 elements | 232.4 | 90.4 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.5 | 2.57× faster |
| integer positive | 3 elements, int64 | 230.8 | 89.7 | 2.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,241.6 | 870.8 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| integer negative | 3 elements, int64 | 228.9 | 88.8 | 2.58× faster |
| bitwise invert | 3 elements | 232.7 | 90.2 | 2.58× faster |
| integer less | 3 elements, int64 | 257.5 | 99.8 | 2.58× faster |
| integer floor divide | 3 elements, int64 | 255.6 | 99.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| floor | 3 elements | 237.2 | 91.7 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| nonzero | 3 elements | 335.6 | 129.4 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,271.0 | 875.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,604.0 | 1,770.5 | 2.60× faster |
| logical not | 3 elements | 232.0 | 89.1 | 2.60× faster |
| integer abs | 3 elements, int64 | 230.2 | 88.4 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,563.0 | 5,208.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,791.0 | 2.61× faster |
| integer remainder | 3 elements, int64 | 256.1 | 98.2 | 2.61× faster |
| integer absolute | 3 elements, int64 | 230.6 | 88.4 | 2.61× faster |
| integer mod | 3 elements, int64 | 256.2 | 98.2 | 2.61× faster |
| bitwise not | 3 elements | 235.2 | 90.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.5 | 5,041.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| where(condition): 1d | 512 elements | 1,112.5 | 425.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.5 | 875.0 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 270.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| integer operator.subtract | 3 elements, int64 | 270.2 | 103.1 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| invert | 3 elements | 236.0 | 90.0 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 272.9 | 104.0 | 2.62× faster |
| bitwise and | 3 elements | 256.3 | 97.6 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| 3D vector component-wise division | pre-existing rows | 268.0 | 101.8 | 2.63× faster |
| integer operator.add | 3 elements, int64 | 272.8 | 103.6 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.1 | 2.63× faster |
| bitwise or | 3 elements | 258.2 | 98.0 | 2.63× faster |
| isscalar | 1,024 elements | 469.6 | 178.1 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.5 | 5,167.0 | 2.64× faster |
| left shift | 3 elements | 260.6 | 98.8 | 2.64× faster |
| count nonzero | 1,024 elements | 504.2 | 190.8 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,312.5 | 875.0 | 2.64× faster |
| right shift | 3 elements | 258.9 | 97.8 | 2.65× faster |
| less | 3 elements | 265.4 | 100.1 | 2.65× faster |
| bitwise xor | 3 elements | 259.6 | 97.7 | 2.66× faster |
| isscalar | 3 elements | 471.5 | 177.3 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,849.2 | 694.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 187.5 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 4,959.0 | 2.67× faster |
| searchsorted | 1,024 elements | 7,972.3 | 2,977.1 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,314.6 | 1,975.0 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,084.0 | 2.69× faster |
| copysign | 1,024 elements | 702.5 | 260.8 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 267.7 | 99.1 | 2.70× faster |
| 2D vector component-wise division | pre-existing rows | 267.5 | 99.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,270.5 | 1,209.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,979.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.5 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 259.2 | 95.4 | 2.72× faster |
| integer maximum | 3 elements, int64 | 255.7 | 94.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| reshape | 1,024 elements | 411.5 | 151.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.6 | 209.4 | 2.73× faster |
| integer minimum | 3 elements, int64 | 255.6 | 93.6 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,896.0 | 4,333.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,917.0 | 2.75× faster |
| integer not equal | 3 elements, int64 | 257.0 | 93.6 | 2.75× faster |
| integer equal | 3 elements, int64 | 257.4 | 93.7 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 333.0 | 2.75× faster |
| integer less equal | 3 elements, int64 | 257.8 | 93.6 | 2.75× faster |
| integer greater | 3 elements, int64 | 257.3 | 93.4 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 273.4 | 99.2 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| sqrt | 3 elements | 226.1 | 81.9 | 2.76× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.3 | 545.9 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,792.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 4,291.0 | 2.77× faster |
| column stack | 3 elements | 1,050.8 | 379.0 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| greater equal | 3 elements | 264.5 | 95.2 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 793.8 | 285.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.0 | 4,750.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 958.0 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,249.5 | 2.78× faster |
| diag | 32 elements | 931.9 | 334.4 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,125.0 | 4,708.5 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,209.0 | 791.0 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,814.8 | 649.6 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,815.0 | 649.6 | 2.79× faster |
| vstack | 3 elements | 1,141.9 | 408.5 | 2.80× faster |
| negative | 3 elements | 234.2 | 83.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.5 | 2.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 337.5 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,731.2 | 616.6 | 2.81× faster |
| equal | 3 elements | 264.7 | 94.2 | 2.81× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 397.9 | 141.6 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,292.0 | 4,729.5 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.1 | 312.5 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.4 | 83.2 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| less equal | 3 elements | 265.4 | 94.1 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 916.0 | 2.82× faster |
| not equal | 3 elements | 265.6 | 94.1 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,870.9 | 2.82× faster |
| greater | 3 elements | 265.1 | 93.9 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,741.7 | 616.7 | 2.82× faster |
| Arguments: bincount weights | 512 elements | 1,625.0 | 575.0 | 2.83× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.3 | 646.1 | 2.83× faster |
| abs | 3 elements | 236.9 | 83.7 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| absolute | 3 elements | 236.8 | 83.6 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,042.0 | 2.84× faster |
| round.decimals | 3 elements | 1,404.2 | 494.6 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 238.5 | 84.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,021.0 | 4,583.0 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.9 | 350.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| operator.right shift | 3 elements | 273.1 | 95.6 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,979.5 | 4,542.0 | 2.86× faster |
| around.decimals | 3 elements | 1,411.7 | 493.8 | 2.86× faster |
| Array method: astype | 1,024 elements | 648.4 | 226.6 | 2.86× faster |
| bool | scalar 3 | 159.6 | 55.6 | 2.87× faster |
| bool | scalar 1,024 | 159.6 | 55.6 | 2.87× faster |
| operator.floordiv | 3 elements | 274.5 | 95.6 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.2 | 487.5 | 2.88× faster |
| stack | 1,024 elements | 1,565.3 | 543.4 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| floor divide | 1,024 elements | 5,177.5 | 1,792.8 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 272.9 | 94.3 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 271.8 | 93.9 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 272.7 | 94.2 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 241.9 | 83.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 272.3 | 93.9 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 239.9 | 82.7 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 833.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| matmul | 1,024 elements | 656.9 | 226.3 | 2.90× faster |
| integer operator.less equal | 3 elements, int64 | 272.7 | 93.9 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.7 | 93.6 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 273.5 | 93.6 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 243.0 | 82.9 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.3 | 82.1 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,500.0 | 2.94× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 225.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,334.0 | 792.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| operator.xor | 3 elements | 277.4 | 93.9 | 2.95× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.1 | 92.1 | 2.95× faster |
| operator.left shift | 3 elements | 275.5 | 93.2 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.8 | 1,170.9 | 2.96× faster |
| random.uniform | 1,024 elements | 5,119.8 | 1,726.9 | 2.96× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 354.1 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 248.0 | 83.6 | 2.97× faster |
| dot | 1,024 elements | 502.6 | 169.2 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 425.0 | 2.97× faster |
| 2D vector unary plus | pre-existing rows | 247.2 | 83.2 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,917.0 | 4,333.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,437.5 | 4,500.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| integer operator.absolute | 3 elements, int64 | 241.6 | 80.6 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 792.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| take | 1,024 elements | 2,846.2 | 947.3 | 3.00× faster |
| array | 1,024 elements | 20,031.9 | 6,664.5 | 3.01× faster |
| fliplr | 3 elements | 231.0 | 76.7 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 754.2 | 250.0 | 3.02× faster |
| determinant | 32 × 32 | 4,806.3 | 1,592.7 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,958.0 | 4,292.0 | 3.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,187.5 | 3,041.5 | 3.02× faster |
| fliplr | 1,024 elements | 231.7 | 76.7 | 3.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.4 | 316.7 | 3.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,270.5 | 750.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,270.5 | 750.0 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,502.0 | 495.8 | 3.03× faster |
| linalg.det | 32 × 32 | 4,833.7 | 1,592.6 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 1,042.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,714.5 | 1,550.0 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 3,000.0 | 3.04× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.3 | 314.6 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.4 | 543.7 | 3.05× faster |
| reshape | 3 elements | 420.8 | 137.9 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 541.7 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.0 | 750.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.1 | 3,945.8 | 3.05× faster |
| Array method: max | 3 elements | 373.3 | 121.9 | 3.06× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,020.5 | 333.0 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.5 | 591.7 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,584.0 | 1,167.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| diff | 1,024 elements | 1,331.5 | 432.9 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| Array method: prod | 3 elements | 424.0 | 137.1 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,292.0 | 1,063.0 | 3.10× faster |
| Array method: min | 3 elements | 374.2 | 120.4 | 3.11× faster |
| Arguments: reshape copy | 8 × 3, float64 | 693.7 | 222.9 | 3.11× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,208.5 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 334.0 | 3.12× faster |
| random.rand | 3 elements | 344.4 | 110.0 | 3.13× faster |
| frombuffer.offset | 3 elements | 314.2 | 100.2 | 3.14× faster |
| flatnonzero | 3 elements | 571.7 | 182.3 | 3.14× faster |
| diag | 3 elements | 675.0 | 215.2 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 508.8 | 161.9 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 312.3 | 99.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 792.0 | 3.16× faster |
| less | 1,024 elements | 670.5 | 212.4 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 917.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 1,084.0 | 3.17× faster |
| inner | 1,024 elements | 599.2 | 188.8 | 3.17× faster |
| broadcast arrays | 1,024 elements | 776.7 | 244.6 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,312.5 | 1,042.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,166.0 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,173.0 | 683.3 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 983.3 | 308.3 | 3.19× faster |
| distance | 1,024 elements | 1,309.6 | 410.6 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 875.0 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,527.1 | 2,358.4 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,316.7 | 1,975.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.5 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 304.1 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| hstack | 1,024 elements | 1,166.2 | 363.0 | 3.21× faster |
| positive | 1,024 elements | 632.6 | 196.9 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.5 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 875.0 | 3.21× faster |
| broadcast arrays | 3 elements | 789.2 | 245.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.5 | 750.0 | 3.22× faster |
| not equal | 1,024 elements | 669.9 | 207.6 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 670.8 | 3.23× faster |
| greater equal | 1,024 elements | 671.3 | 207.8 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,262.5 | 700.0 | 3.23× faster |
| array equiv | 3 elements | 945.4 | 292.3 | 3.23× faster |
| eye | 32 × 32 | 993.3 | 306.7 | 3.24× faster |
| less equal | 1,024 elements | 671.8 | 207.2 | 3.24× faster |
| greater | 1,024 elements | 671.5 | 207.1 | 3.24× faster |
| equal | 1,024 elements | 671.9 | 207.2 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,306.2 | 1,018.7 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| squared length | 1,024 elements | 521.4 | 160.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 248.6 | 76.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 248.5 | 75.7 | 3.28× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,135.4 | 345.8 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,658.3 | 808.3 | 3.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.6 | 141.6 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| moveaxis | 1 × 3 | 1,564.4 | 474.2 | 3.30× faster |
| cumprod | 1,024 elements | 4,505.0 | 1,365.5 | 3.30× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 366.7 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.6 | 1,562.5 | 3.31× faster |
| moveaxis | 16 × 64 | 1,568.5 | 474.0 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 459.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,207.3 | 4,261.4 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,062.5 | 917.0 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.5 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 584.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.5 | 917.0 | 3.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,700.0 | 1,391.7 | 3.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.5 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 541.5 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 137.5 | 3.39× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,281.2 | 377.0 | 3.40× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.8 | 2,572.9 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 1,533.3 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 459.0 | 3.40× faster |
| int64 | scalar 3 | 185.2 | 54.4 | 3.40× faster |
| intp | scalar 1,024 | 185.4 | 54.4 | 3.41× faster |
| all | 1,024 elements | 1,479.9 | 434.0 | 3.41× faster |
| rollaxis | 16 × 64 | 389.8 | 114.2 | 3.41× faster |
| full | 1,024 elements | 626.5 | 183.5 | 3.41× faster |
| intp | scalar 3 | 185.8 | 54.4 | 3.42× faster |
| int64 | scalar 1,024 | 185.2 | 54.2 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 941.7 | 275.0 | 3.42× faster |
| rollaxis | 1 × 3 | 389.4 | 113.7 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,292.0 | 958.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| trace | 32 × 32 | 686.5 | 199.6 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 750.0 | 3.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,191.7 | 345.9 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 229.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 459.0 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,510.4 | 437.5 | 3.45× faster |
| array equiv | 1,024 elements | 1,389.6 | 401.9 | 3.46× faster |
| array equal | 3 elements | 769.0 | 222.3 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,854.5 | 3.46× faster |
| ix  | 1,024 elements | 1,308.5 | 378.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| logical or | 1,024 elements | 1,057.5 | 304.6 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,333.0 | 959.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.0 | 958.0 | 3.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,000.0 | 3.48× faster |
| operator.matmul | 1,024 elements | 659.6 | 189.0 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,166.6 | 333.3 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,041.5 | 583.0 | 3.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,262.5 | 645.8 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,312.5 | 1,792.0 | 3.52× faster |
| eye | 2 × 2 | 692.9 | 196.7 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 616.7 | 175.0 | 3.52× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.9 | 275.0 | 3.53× faster |
| Arguments: index tuple | 8 × 3, float64 | 941.7 | 266.7 | 3.53× faster |
| diff | 3 elements | 1,129.2 | 319.4 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 541.5 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 541.5 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.0 | 541.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 1,000.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| divmod | 3 elements | 605.7 | 170.2 | 3.56× faster |
| Array protocol: iter | 3 int64 elements | 428.7 | 120.3 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,271.0 | 1,750.0 | 3.58× faster |
| Array method: any | 3 elements | 719.8 | 200.8 | 3.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,708.3 | 1,304.2 | 3.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 917.0 | 3.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 917.0 | 3.61× faster |
| full like | 1,024 elements | 730.8 | 202.3 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,625.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 275.0 | 3.62× faster |
| trace | 1 × 3 | 674.2 | 186.0 | 3.62× faster |
| ix  | 3 elements | 1,317.6 | 362.2 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,917.0 | 1,625.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,202.0 | 1,975.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,229.0 | 1,708.0 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,204.2 | 1,975.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,209.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,792.0 | 1,583.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,847.9 | 504.1 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,709.0 | 2,375.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 959.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 833.5 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 872.9 | 237.5 | 3.68× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,304.2 | 6,593.8 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.0 | 1,500.0 | 3.69× faster |
| array equal | 1,024 elements | 1,221.7 | 330.6 | 3.70× faster |
| Output reuse: amax | 512 × 3, float64 | 6,670.9 | 1,804.2 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,308.3 | 6,572.9 | 3.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 833.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.2 | 418.8 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,708.0 | 2,875.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 834.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| where | 1,024 elements | 1,079.4 | 287.4 | 3.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.9 | 258.4 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,875.0 | 1,562.5 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,270.5 | 1,667.0 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,270.5 | 1,667.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.5 | 542.0 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.6 | 216.7 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 216.6 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,825.0 | 6,572.9 | 3.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 450.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 584.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,062.5 | 1,866.7 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| identity | 32 × 32 | 1,234.2 | 325.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,458.0 | 3.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,895.8 | 6,535.4 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,542.0 | 3.81× faster |
| meshgrid | two 32-element vectors | 6,398.5 | 1,676.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 709.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| take | 3 elements | 582.5 | 152.3 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,270.5 | 854.5 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,625.0 | 1,729.5 | 3.83× faster |
| isneginf | 1,024 elements | 1,120.6 | 292.5 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,420.9 | 1,412.5 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,423.0 | 1,412.5 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 417.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.0 | 1,417.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.0 | 1,708.0 | 3.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,479.2 | 6,602.1 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,792.0 | 1,500.0 | 3.86× faster |
| ones | 1,024 elements | 699.5 | 180.9 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.8 | 991.7 | 3.88× faster |
| around | 1,024 elements | 769.8 | 198.3 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,583.3 | 6,564.6 | 3.90× faster |
| stack | 3 elements | 1,232.3 | 315.6 | 3.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 458.0 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 766.7 | 195.9 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,542.0 | 1,416.0 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,752.0 | 6,579.2 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,183.3 | 812.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,541.5 | 1,667.0 | 3.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 875.0 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,895.5 | 1,500.0 | 3.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,195.9 | 812.5 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,858.4 | 6,570.9 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,979.0 | 500.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,602.1 | 404.2 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,645.5 | 1,667.0 | 3.99× faster |
| expand dims | 3 elements | 918.8 | 230.4 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| ravel multi index | 3 elements | 593.3 | 148.5 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,667.0 | 417.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| expand dims | 1,024 elements | 920.6 | 230.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 451.0 | 112.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 195.9 | 4.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,041.5 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.0 | 1,542.0 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.9 | 124.9 | 4.04× faster |
| round | 1,024 elements | 783.4 | 192.9 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.7 | 133.6 | 4.06× faster |
| Arguments: searchsorted right | 8 elements | 643.7 | 158.3 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 275.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.1 | 126.4 | 4.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,687.5 | 410.4 | 4.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,833.5 | 1,416.5 | 4.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 875.0 | 4.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.5 | 404.1 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,042.0 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.4 | 127.1 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 687.5 | 166.0 | 4.14× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.2 | 126.6 | 4.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 875.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,500.0 | 4.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.4 | 187.5 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.5 | 1,395.5 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,270.5 | 1,500.0 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.9 | 126.9 | 4.18× faster |
| argmax | 1,024 elements | 1,275.8 | 304.6 | 4.19× faster |
| cumsum | 1,024 elements | 4,387.7 | 1,047.1 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.9 | 130.6 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,499.5 | 833.5 | 4.20× faster |
| integer divide | 3 elements, int64 | 537.7 | 127.9 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,312.5 | 1,500.0 | 4.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,447.9 | 1,056.2 | 4.21× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.4 | 123.3 | 4.21× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.0 | 130.3 | 4.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,688.0 | 875.0 | 4.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,857.5 | 4,693.5 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| broadcast shapes | 3 elements | 791.0 | 186.5 | 4.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 916.7 | 4.25× faster |
| integer true divide | 3 elements, int64 | 544.6 | 127.9 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,666.0 | 625.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 312.5 | 4.27× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.8 | 122.8 | 4.27× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.7 | 120.1 | 4.28× faster |
| interp.unordered | 3 elements | 499.4 | 116.7 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| broadcast shapes | 1,024 elements | 795.0 | 185.6 | 4.28× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.4 | 122.5 | 4.29× faster |
| bincount | 1,024 elements | 1,519.2 | 354.0 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.8 | 266.7 | 4.30× faster |
| Array method: sum | 3 elements | 379.4 | 88.3 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.8 | 481.3 | 4.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.4 | 495.8 | 4.31× faster |
| ptp | 1,024 elements | 1,496.0 | 346.7 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,358.1 | 314.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,312.5 | 1,458.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| interp | 3 elements | 496.7 | 114.6 | 4.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,156.2 | 266.7 | 4.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,187.5 | 4.34× faster |
| identity | 2 × 2 | 915.0 | 210.2 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,114.6 | 4,618.6 | 4.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.5 | 124.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,083.0 | 4.39× faster |
| array split | 1,024 elements | 3,529.4 | 803.8 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.1 | 137.5 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.8 | 470.8 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.4 | 122.2 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,667.0 | 604.5 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 604.5 | 4.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.4 | 183.3 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 875.0 | 4.43× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.4 | 123.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,541.5 | 1,250.0 | 4.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.5 | 123.7 | 4.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,450.0 | 327.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,258.3 | 947.9 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 291.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| split | 1,024 elements | 3,791.9 | 841.3 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,542.0 | 1,229.5 | 4.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,729.5 | 604.5 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 166.0 | 4.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,729.5 | 1,041.5 | 4.54× faster |
| integer operator.true divide | 3 elements, int64 | 548.3 | 120.6 | 4.55× faster |
| array split | 3 elements | 3,020.0 | 664.2 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,983.3 | 1,095.8 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| broadcast to | 3 elements | 1,374.4 | 300.6 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,291.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.0 | 917.0 | 4.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 916.0 | 4.59× faster |
| broadcast to | 1,024 elements | 1,386.5 | 300.6 | 4.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,366.7 | 295.8 | 4.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 584.0 | 4.64× faster |
| indices | 32 × 32 | 2,026.5 | 436.3 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 583.0 | 4.65× faster |
| ones like | 1,024 elements | 856.0 | 183.8 | 4.66× faster |
| full | 3 elements | 470.8 | 101.0 | 4.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 917.0 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.9 | 462.5 | 4.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 584.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,837.5 | 1,448.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 291.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 541.0 | 4.74× faster |
| split | 3 elements | 3,353.1 | 707.9 | 4.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 562.5 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,591.7 | 545.8 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| meshgrid | two 3-element vectors | 5,802.3 | 1,220.4 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| matmul | 3 elements | 514.7 | 108.2 | 4.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 875.0 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,264.6 | 475.0 | 4.77× faster |
| full like | 3 elements | 576.0 | 120.6 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 270.5 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place left shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.5 | 91.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.0 | 93.8 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.6 | 445.8 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.1 | 93.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 458.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.9 | 195.9 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 320.9 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.5 | 500.0 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,852.1 | 1,002.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 541.5 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 584.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,583.1 | 530.8 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,008.4 | 6,775.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,645.5 | 542.0 | 4.88× faster |
| zeros like | 1,024 elements | 813.2 | 166.1 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 451.5 | 92.2 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.5 | 89.7 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,881.2 | 587.5 | 4.90× faster |
| nonzero | 1,024 elements | 2,343.3 | 477.1 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 458.0 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.1 | 90.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,666.5 | 541.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.0 | 541.0 | 4.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 583.4 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,300.0 | 6,741.7 | 4.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.4 | 90.7 | 4.94× faster |
| repeat | 3 elements | 545.4 | 110.2 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.6 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.1 | 92.9 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,792.0 | 2,167.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 584.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.1 | 95.1 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 917.0 | 5.00× faster |
| std | 1,024 elements | 5,341.0 | 1,066.5 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.8 | 94.3 | 5.01× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 875.0 | 5.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 875.0 | 5.02× faster |
| 2D vector addition | existing row, tuple as right operand | 450.9 | 89.5 | 5.04× faster |
| where | 3 elements | 544.4 | 108.0 | 5.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,624.5 | 917.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,729.5 | 541.0 | 5.05× faster |
| sum | 1,024 elements | 1,062.5 | 210.1 | 5.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,866.6 | 566.7 | 5.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 584.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 312.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.5 | 292.0 | 5.07× faster |
| zeros like: dtype=int | 512 elements | 845.9 | 166.6 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 3D vector addition | existing row, tuple as left operand | 475.9 | 93.4 | 5.10× faster |
| vecdot | 3 elements | 464.4 | 91.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 334.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.4 | 90.4 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 1,917.0 | 5.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.5 | 917.0 | 5.16× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,022.9 | 5,818.7 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 479.5 | 5.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.8 | 91.3 | 5.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 470.5 | 90.7 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 875.0 | 5.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 875.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.5 | 333.0 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 497.2 | 95.7 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 312.5 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 625.0 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 833.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 375.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 833.0 | 5.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 337.5 | 5.23× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 3D vector addition | existing row, tuple as right operand | 474.4 | 90.6 | 5.24× faster |
| degrees | 1,024 elements | 1,272.9 | 242.6 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,687.5 | 320.9 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 300.8 | 57.2 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| amin | 1,024 elements | 924.0 | 174.9 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 875.0 | 5.29× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 350.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,604.2 | 5,781.3 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| amax | 1,024 elements | 923.5 | 174.3 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| clip | 1,024 elements | 1,895.7 | 356.3 | 5.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 583.0 | 5.33× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,104.0 | 1,895.5 | 5.33× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,343.8 | 439.6 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,666.5 | 875.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| rad2deg | 1,024 elements | 1,271.4 | 237.5 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,845.8 | 531.3 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 458.0 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,487.5 | 277.1 | 5.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 291.0 | 5.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.5 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 270.5 | 5.39× faster |
| Output reuse: stack | 512 × 3, float64 | 6,125.0 | 1,135.4 | 5.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,508.3 | 279.1 | 5.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,587.5 | 1,029.2 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.5 | 5.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,245.8 | 229.2 | 5.44× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.1 | 5.49× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,792.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.0 | 292.0 | 5.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,450.6 | 1,534.8 | 5.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,604.0 | 291.0 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| interp.unordered | 1,024 elements | 52,077.1 | 9,432.9 | 5.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 520.5 | 5.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,445.8 | 437.5 | 5.59× faster |
| zeros like: dtype=bool | 8 elements | 723.0 | 129.2 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,334.0 | 417.0 | 5.60× faster |
| Array method: any | 1,024 elements | 1,119.0 | 199.8 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,577.1 | 637.1 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 541.0 | 5.62× faster |
| Array method: all | 3 elements | 672.3 | 118.4 | 5.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 562.5 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,410.5 | 770.8 | 5.72× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 308.3 | 5.72× faster |
| linspace: dtype=float64 | 512 samples | 3,054.1 | 533.3 | 5.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.4 | 162.5 | 5.74× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 133.4 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,645.5 | 458.0 | 5.78× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,137.5 | 541.7 | 5.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,833.0 | 5.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 625.0 | 5.80× faster |
| Output reuse: amin | 512 × 3, float64 | 6,677.0 | 1,150.0 | 5.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.5 | 458.0 | 5.82× faster |
| deg2rad | 1,024 elements | 1,274.0 | 218.7 | 5.83× faster |
| tile | 1,024 elements | 1,842.7 | 316.3 | 5.83× faster |
| fabs | 1,024 elements | 1,263.3 | 216.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| radians | 1,024 elements | 1,270.6 | 217.8 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| argmin | 3 elements | 601.0 | 102.9 | 5.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 162.5 | 5.85× faster |
| argmax | 3 elements | 600.4 | 102.5 | 5.86× faster |
| Array method: mean | 3 elements | 1,161.7 | 196.9 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 416.0 | 5.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 583.0 | 5.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,187.5 | 200.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,479.5 | 417.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argwhere | 1,024 elements | 3,807.6 | 639.2 | 5.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.5 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,925.0 | 1,320.9 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,520.5 | 417.0 | 6.04× faster |
| searchsorted | 3 elements | 563.1 | 92.9 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.3 | 133.3 | 6.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 1,000.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 417.0 | 6.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,833.0 | 792.0 | 6.10× faster |
| inner | 3 elements | 461.5 | 75.6 | 6.10× faster |
| unique: return index | 512 elements | 13,864.6 | 2,270.8 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,416.0 | 395.5 | 6.11× faster |
| operator.matmul | 3 elements | 508.1 | 82.9 | 6.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 366.7 | 6.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,081.2 | 175.0 | 6.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.8 | 358.4 | 6.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,445.9 | 393.7 | 6.21× faster |
| linspace: dtype=int64 | 512 samples | 3,810.4 | 608.4 | 6.26× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,587.5 | 412.5 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,652.0 | 262.5 | 6.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 183.3 | 6.32× faster |
| around | 3 elements | 613.3 | 96.9 | 6.33× faster |
| hstack | 3 elements | 854.1 | 134.9 | 6.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 279.2 | 6.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 1,366.7 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 1,264.6 | 195.8 | 6.46× faster |
| argsort | 3 elements, non-monotonic | 735.2 | 113.8 | 6.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 354.5 | 6.46× faster |
| mean | 1,024 elements | 1,549.2 | 239.6 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| unique: return index | 8 elements | 2,616.7 | 400.0 | 6.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 362.9 | 55.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| dot | 3 elements | 363.2 | 54.9 | 6.62× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 54.2 | 6.69× faster |
| ones | 3 elements | 539.5 | 80.2 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 395.5 | 6.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 458.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.5 | 6.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,562.5 | 229.1 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Arguments: unique options | 512 elements | 20,183.3 | 2,956.2 | 6.83× faster |
| diagflat | 32 elements | 2,539.8 | 371.5 | 6.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 395.5 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 658.3 | 6.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 334.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,175.0 | 170.9 | 6.88× faster |
| Output reuse: amin | 8 × 3, float64 | 1,260.5 | 183.3 | 6.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| Output reuse: any | 8 × 3, float64 | 1,183.3 | 170.9 | 6.92× faster |
| ones like | 3 elements | 695.6 | 99.6 | 6.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.5 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,562.5 | 792.0 | 7.02× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 500.0 | 7.04× faster |
| round | 3 elements | 596.4 | 84.5 | 7.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 417.0 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 382.5 | 53.7 | 7.12× faster |
| squared length | 3 elements | 383.2 | 53.6 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 380.0 | 53.1 | 7.16× faster |
| isclose | 1,024 elements | 9,576.9 | 1,335.8 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| linspace: dtype=int64 | 8 samples | 3,010.4 | 416.7 | 7.22× faster |
| argmin | 1,024 elements | 1,277.1 | 176.7 | 7.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,716.6 | 1,758.3 | 7.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,502.1 | 345.8 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 3,437.5 | 475.0 | 7.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 395.5 | 7.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 458.0 | 7.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,341.7 | 1,691.7 | 7.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,521.0 | 208.0 | 7.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 337.5 | 7.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.8 | 1,689.6 | 7.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 208.5 | 7.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,875.0 | 791.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,792.0 | 1,584.0 | 7.44× faster |
| allclose | 1,024 elements | 10,444.6 | 1,397.5 | 7.47× faster |
| isposinf | 1,024 elements | 1,446.9 | 191.7 | 7.55× faster |
| outer | 3 elements | 1,077.1 | 142.7 | 7.55× faster |
| ptp | 3 elements | 1,289.8 | 170.6 | 7.56× faster |
| linspace: dtype=float64 | 8 samples | 2,591.6 | 341.7 | 7.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,877.1 | 379.2 | 7.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 625.0 | 7.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.1 | 125.0 | 7.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 458.0 | 7.64× faster |
| cumsum | 3 elements | 831.5 | 107.9 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 4,053.5 | 525.4 | 7.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,902.1 | 2,704.2 | 7.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.6 | 195.8 | 7.75× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,037.5 | 133.3 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,491.7 | 704.2 | 7.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,375.0 | 687.5 | 7.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,168.1 | 149.1 | 7.83× faster |
| Arguments: index memoryview | 8 × 3, float64 | 962.5 | 120.8 | 7.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| isneginf | 3 elements | 783.1 | 97.3 | 8.05× faster |
| outer | 1,024 elements | 8,478.1 | 1,052.5 | 8.06× faster |
| random.uniform | 3 elements | 1,076.5 | 133.1 | 8.09× faster |
| squared distance | 3 elements | 630.6 | 77.1 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 630.2 | 77.0 | 8.18× faster |
| prod | 3 elements | 836.3 | 102.1 | 8.19× faster |
| zeros like | 3 elements | 636.3 | 77.4 | 8.22× faster |
| cross | 1,024 × 3 | 14,896.5 | 1,796.7 | 8.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,187.5 | 504.1 | 8.31× faster |
| diagflat | 3 elements | 2,217.1 | 265.8 | 8.34× faster |
| indices | 2 × 2 | 1,458.1 | 174.8 | 8.34× faster |
| linspace: endpoint=False | 512 samples | 2,685.4 | 320.8 | 8.37× faster |
| linspace: retstep=True | 512 samples | 2,895.8 | 345.8 | 8.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,687.5 | 200.0 | 8.44× faster |
| 2D vector squared distance | pre-existing rows | 627.0 | 74.3 | 8.44× faster |
| linspace: dtype=bool | 8 samples | 2,779.2 | 329.1 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,691.7 | 200.0 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,495.8 | 647.9 | 8.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,209.0 | 375.0 | 8.56× faster |
| cumprod | 3 elements | 802.3 | 93.7 | 8.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 145.9 | 8.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,179.2 | 137.5 | 8.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,812.5 | 1,375.0 | 8.59× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,112.5 | 129.2 | 8.61× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 275.0 | 8.82× faster |
| any | 3 elements | 1,102.7 | 124.4 | 8.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,141.7 | 354.2 | 8.87× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 250.0 | 8.89× faster |
| interp.periodic | 3 elements | 5,270.2 | 574.6 | 9.17× faster |
| 3D vector distance | pre-existing rows | 956.9 | 103.3 | 9.26× faster |
| distance | 3 elements | 960.1 | 103.1 | 9.31× faster |
| amax | 3 elements | 826.7 | 87.2 | 9.48× faster |
| 2D vector distance | pre-existing rows | 954.6 | 100.1 | 9.54× faster |
| linspace | 1,024 elements | 2,989.0 | 312.6 | 9.56× faster |
| sum | 3 elements | 857.0 | 89.6 | 9.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.2 | 225.0 | 9.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 125.0 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.9 | 225.0 | 9.65× faster |
| amin | 3 elements | 826.7 | 85.5 | 9.67× faster |
| clip | 3 elements | 1,151.5 | 118.5 | 9.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,187.5 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 625.0 | 10.00× faster |
| roll | 1,024 elements | 3,534.4 | 353.1 | 10.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,167.0 | 604.5 | 10.20× faster |
| Output reuse: mean | 8 × 3, float64 | 2,097.9 | 204.1 | 10.28× faster |
| isposinf | 3 elements | 1,000.6 | 97.1 | 10.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 177.1 | 10.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,645.8 | 158.3 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,562.5 | 625.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,604.0 | 625.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,625.0 | 625.0 | 10.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,404.2 | 683.3 | 10.84× faster |
| 3D vector length (norm) | pre-existing rows | 677.4 | 61.7 | 10.98× faster |
| 2D vector length (norm) | pre-existing rows | 678.2 | 60.7 | 11.17× faster |
| mean | 3 elements | 1,351.2 | 120.6 | 11.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,562.5 | 583.0 | 11.26× faster |
| linalg.norm | 3 elements | 699.6 | 61.7 | 11.34× faster |
| nansum | 3 elements, finite/NaN | 2,084.2 | 181.9 | 11.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,395.5 | 208.0 | 11.52× faster |
| interp | 1,024 elements | 4,850.4 | 416.9 | 11.63× faster |
| random.randint | 3 elements | 2,199.6 | 187.9 | 11.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 209.0 | 11.76× faster |
| any | 1,024 elements | 1,494.6 | 124.4 | 12.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,943.8 | 1,235.4 | 12.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 120.8 | 12.42× faster |
| Output reuse: var | 8 × 3, float64 | 5,091.6 | 404.2 | 12.60× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,552.1 | 200.0 | 12.76× faster |
| unique: return counts | 8 elements | 4,418.7 | 345.9 | 12.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,854.0 | 458.0 | 12.78× faster |
| all | 3 elements | 1,088.6 | 84.7 | 12.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,895.5 | 458.5 | 12.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,916.0 | 458.0 | 12.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,917.0 | 458.0 | 12.92× faster |
| roll | 3 elements | 3,299.6 | 251.7 | 13.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,891.7 | 2,320.9 | 13.31× faster |
| linalg.det | 3 × 3 | 1,480.9 | 110.4 | 13.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,391.6 | 400.0 | 13.48× faster |
| determinant | 3 × 3 | 1,487.3 | 110.3 | 13.48× faster |
| argwhere | 3 elements | 1,249.1 | 92.6 | 13.49× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,308.3 | 170.9 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,270.5 | 458.0 | 13.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,708.3 | 562.5 | 13.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,291.0 | 458.5 | 13.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,291.5 | 458.0 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,333.5 | 458.0 | 13.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,485.4 | 2,258.3 | 13.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,875.0 | 133.3 | 14.07× faster |
| Arguments: unique equal nan | 8 elements | 4,358.3 | 308.3 | 14.14× faster |
| tile | 3 elements | 1,608.1 | 113.7 | 14.14× faster |
| linspace | 3 elements | 2,290.0 | 161.2 | 14.21× faster |
| normalize | 3 elements | 1,089.3 | 76.3 | 14.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,417.0 | 375.0 | 14.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,908.4 | 2,325.0 | 14.58× faster |
| 3D vector normalization | pre-existing rows | 1,122.3 | 76.4 | 14.69× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,204.2 | 2,302.1 | 14.86× faster |
| Arguments: unique options | 8 elements | 7,620.8 | 512.5 | 14.87× faster |
| 2D vector normalization | pre-existing rows | 1,121.8 | 74.8 | 15.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,273.0 | 350.0 | 15.07× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.0 | 333.0 | 15.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,762.5 | 816.7 | 15.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,960.4 | 443.8 | 15.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,958.0 | 375.0 | 15.89× faster |
| Arguments: var correction | 8 × 3, float64 | 5,168.8 | 325.0 | 15.90× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,583.3 | 1,708.3 | 16.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| nanmin | 3 elements, finite/NaN | 1,522.7 | 93.7 | 16.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,977.1 | 1,712.5 | 16.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 333.5 | 16.49× faster |
| nanmax | 3 elements, finite/NaN | 1,524.2 | 92.3 | 16.51× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,521.0 | 333.0 | 16.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,164.6 | 310.4 | 16.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,114.6 | 1,687.5 | 16.66× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,368.7 | 1,700.0 | 16.69× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,326.9 | 1,629.8 | 16.77× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,042.0 | 292.0 | 17.27× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,750.0 | 333.0 | 17.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,770.5 | 334.0 | 17.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,568.7 | 320.8 | 17.36× faster |
| random.seed | seed value | 1,513.1 | 86.7 | 17.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,612.5 | 1,445.8 | 17.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,833.3 | 1,445.8 | 17.87× faster |
| Arguments: std correction | 8 × 3, float64 | 5,468.7 | 304.2 | 17.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,437.5 | 300.0 | 18.12× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,293.7 | 1,416.7 | 18.56× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,972.9 | 1,425.0 | 18.93× faster |
| Array protocol: contains | 3 int64 elements | 979.2 | 50.4 | 19.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,564.6 | 695.8 | 19.49× faster |
| unique | 3 elements | 3,958.0 | 186.3 | 21.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,789.6 | 591.6 | 26.69× faster |
| std | 3 elements | 4,598.3 | 171.7 | 26.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,317.1 | 1,289.4 | 28.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,050.0 | 600.0 | 30.08× faster |
| unique: axis=0, return index | 8 × 2 | 13,052.2 | 433.3 | 30.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,164.6 | 5,568.8 | 30.92× faster |
| unique: axis=0, return counts | 512 × 2 | 125,293.7 | 3,916.7 | 31.99× faster |
| unique: axis=0, return counts | 8 × 2 | 14,752.1 | 437.5 | 33.72× faster |
| isclose | 3 elements | 7,250.6 | 213.7 | 33.93× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,327.1 | 3,972.9 | 35.57× faster |
| unique: axis=0, return index | 512 × 2 | 133,997.9 | 3,375.0 | 39.70× faster |
| allclose | 3 elements | 8,154.2 | 120.8 | 67.50× faster |
| 3D vector cross product | pre-existing rows | 9,605.2 | 80.9 | 118.73× faster |
| cross | 3 elements | 9,601.2 | 80.5 | 119.27× faster |
| Array protocol: repr | 3 int64 elements | 10,044.8 | 81.5 | 123.25× faster |
| coplanar | 4 points | 11,501.9 | 48.5 | 237.15× faster |
| coplanar | 1,024 points | 686,087.7 | 1,079.4 | 635.62× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 00:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1980/1997**
Median nvarray vs NumPy: **2.76× faster** · Average nvarray vs NumPy: **4.43× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 345.8 | 1.14× slower |
| exp **NumPy wins** | 1,024 elements | 2,749.4 | 2,840.2 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 425.0 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,964.6 | 4,054.2 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 59.8 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,682.3 | 7,774.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,682.3 | 7,773.4 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,417.0 | 7,500.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,625.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 8,208.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,395.5 | 8,395.5 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.8 | 9,958.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,870.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 216.1 | 209.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 7,270.5 | 1.04× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.2 | 3,183.3 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 9,458.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.4 | 3,322.9 | 1.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 308.3 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 206.1 | 196.6 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 7,375.0 | 1.05× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 308.3 | 1.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 295.8 | 1.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 322.9 | 304.1 | 1.06× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.9 | 300.0 | 1.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,583.0 | 1.08× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 308.4 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 895.9 | 1.08× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 895.8 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 458.0 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,793.7 | 7,091.6 | 1.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 314.5 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.5 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 416.0 | 1.10× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 416.0 | 1.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,583.0 | 7,792.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,803.3 | 10,630.8 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 1,937.5 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,458.0 | 1.12× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 7,792.0 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 3,333.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,381.9 | 46,464.8 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 19,500.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,866.5 | 58,052.7 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,542.0 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 2,125.0 | 1.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.5 | 19,542.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,381.5 | 51,094.4 | 1.14× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 1,958.0 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.5 | 3,292.0 | 1.15× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 9,233.3 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 8,291.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 7,916.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 2,084.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 2,084.0 | 1.16× faster |
| divmod | 1,024 elements | 5,255.2 | 4,524.7 | 1.16× faster |
| hypot | 1,024 elements | 2,279.8 | 1,961.5 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,208.0 | 7,916.0 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 3,229.2 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,698.3 | 38,284.8 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,104.5 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,253.5 | 1,073.2 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.7 | 1,297.9 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 295.9 | 1.17× faster |
| arcsinh | 1,024 elements | 7,262.5 | 6,192.7 | 1.17× faster |
| vecdot | 1,024 elements | 610.4 | 520.4 | 1.17× faster |
| Array method: transpose | 1,024 elements | 150.0 | 127.3 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 459.0 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 458.0 | 1.18× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 458.0 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 1,937.5 | 1.18× faster |
| Array method: transpose | 3 elements | 150.6 | 127.3 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 7,331.2 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 2,852.0 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,320.9 | 5,320.8 | 1.19× faster |
| floor divide | 1,024 elements | 5,197.2 | 4,328.4 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| Output reuse: sin | 512 × 3, float64 | 3,779.2 | 3,120.8 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,125.0 | 5,033.4 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,789.6 | 5,545.8 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 7,458.5 | 1.23× faster |
| Array method: ravel | 3 elements | 97.5 | 79.3 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.5 | 79.3 | 1.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.5 | 7,750.0 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 7,583.5 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,728.5 | 1,395.2 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 7,583.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,709.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.5 | 833.0 | 1.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 8,083.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 7,895.5 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 606.3 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 8,167.0 | 1.27× faster |
| fromiter | 1,024 elements | 11,790.6 | 9,314.0 | 1.27× faster |
| Output reuse: log | 512 × 3, float64 | 4,706.3 | 3,716.7 | 1.27× faster |
| log | 1,024 elements | 3,185.0 | 2,515.2 | 1.27× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 245.8 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 458.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.2 | 4,783.4 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 345.9 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.9 | 1,070.8 | 1.28× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 243.7 | 1.28× faster |
| arctan2 | 1,024 elements | 6,825.2 | 5,321.5 | 1.28× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 262.5 | 1.29× faster |
| concatenate | 3 elements | 383.7 | 297.5 | 1.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,250.0 | 1.29× faster |
| remainder | 1,024 elements | 5,229.1 | 4,036.3 | 1.30× faster |
| mod | 1,024 elements | 5,233.0 | 4,035.3 | 1.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.2 | 131.9 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 100.8 | 1.30× faster |
| Array method: reshape | 1,024 elements | 143.8 | 110.0 | 1.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,187.0 | 1.31× faster |
| Output reuse: tan | 8 × 3, float64 | 322.9 | 245.8 | 1.31× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,610.5 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 854.5 | 1.32× faster |
| cos | 1,024 elements | 2,852.9 | 2,149.6 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 204.1 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,412.5 | 11,581.3 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 500.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 244.0 | 182.9 | 1.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,396.0 | 7,792.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,427.0 | 11,554.2 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 295.8 | 1.34× faster |
| sin | 1,024 elements | 2,790.1 | 2,081.3 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,604.2 | 11,633.3 | 1.34× faster |
| squeeze | 1 × 3 | 195.2 | 145.0 | 1.35× faster |
| log2 | 1,024 elements | 3,302.3 | 2,443.8 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.3 | 595.9 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 118.8 | 87.5 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,709.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.4 | 591.7 | 1.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 8,937.5 | 1.38× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 187.5 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,487.6 | 1,077.2 | 1.38× faster |
| float64 | scalar 1,024 | 86.5 | 62.3 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,204.1 | 866.7 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 2,125.0 | 1.39× faster |
| float64 | scalar 3 | 87.1 | 62.5 | 1.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 3,720.8 | 1.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 8,500.0 | 1.40× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 9,084.0 | 1.40× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,084.0 | 1.40× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 3,220.9 | 1.41× faster |
| concatenate | 1,024 elements | 686.7 | 488.5 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 645.5 | 458.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 183.3 | 1.41× faster |
| right shift | 1,024 elements | 494.8 | 350.7 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 312.5 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 1,708.5 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,333.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 8,542.0 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.5 | 6,333.0 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 562.5 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 507.0 | 357.7 | 1.42× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 3,318.7 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 308.3 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,333.0 | 1.42× faster |
| log10 | 1,024 elements | 3,574.2 | 2,514.6 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 509.6 | 358.2 | 1.42× faster |
| left shift | 1,024 elements | 468.8 | 329.4 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 7,250.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 2,041.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,125.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,250.0 | 1.43× faster |
| expm1 | 1,024 elements | 3,233.8 | 2,248.5 | 1.44× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,333.0 | 7,875.0 | 1.44× faster |
| true divide | 1,024 elements | 485.1 | 335.9 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 2,042.0 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 304.2 | 1.45× faster |
| divide | 1,024 elements | 488.1 | 335.9 | 1.45× faster |
| operator.right shift | 1,024 elements | 504.9 | 345.3 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,067.0 | 1,412.6 | 1.46× faster |
| sinh | 1,024 elements | 3,496.5 | 2,383.3 | 1.47× faster |
| operator.left shift | 1,024 elements | 480.7 | 326.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 140.6 | 95.2 | 1.48× faster |
| nvarray | 1,024 elements | 240.8 | 162.6 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 140.8 | 95.0 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 9,000.0 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.5 | 1,079.1 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 822.9 | 550.0 | 1.50× faster |
| atleast 1d | 3 elements | 159.4 | 106.5 | 1.50× faster |
| atleast 1d | 1,024 elements | 159.4 | 106.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,722.9 | 2,485.5 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 9,062.5 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| logical xor | 1,024 elements | 972.3 | 644.4 | 1.51× faster |
| flip | 3 elements | 268.8 | 178.1 | 1.51× faster |
| Array method: reshape | 3 elements | 143.3 | 94.9 | 1.51× faster |
| Output reuse: round | 512 × 3, float64 | 837.5 | 554.1 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,626.8 | 1,074.2 | 1.51× faster |
| sqrt | 1,024 elements | 599.5 | 395.3 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 520.5 | 1.52× faster |
| flip | 1,024 elements | 270.4 | 177.7 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 287.5 | 1.52× faster |
| repeat | 1,024 elements | 1,251.5 | 821.5 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 679.2 | 1.53× faster |
| sin out | 512 elements | 1,783.3 | 1,166.7 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,125.0 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.5 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 2,250.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,333.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 2,084.0 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,333.0 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 443.8 | 287.5 | 1.54× faster |
| empty | 1,024 elements | 142.0 | 91.9 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,292.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 241.6 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 279.2 | 1.55× faster |
| maximum | 1,024 elements | 500.8 | 322.3 | 1.55× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,477.1 | 3,520.8 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.8 | 3,750.0 | 1.56× faster |
| prod | 1,024 elements | 2,120.6 | 1,357.1 | 1.56× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,975.0 | 1.57× faster |
| Arguments: fromiter count | 8 Python integers | 443.8 | 283.3 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| arctan | 1,024 elements | 3,984.6 | 2,538.1 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 175.0 | 1.57× faster |
| minimum | 1,024 elements | 501.1 | 318.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| arccos | 1,024 elements | 4,177.2 | 2,647.3 | 1.58× faster |
| subtract | 1,024 elements | 455.5 | 288.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| sqrt out | 512 elements | 443.7 | 279.2 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,729.5 | 1.59× faster |
| multiply | 1,024 elements | 459.7 | 289.1 | 1.59× faster |
| zeros | 3 elements | 123.9 | 77.9 | 1.59× faster |
| iterable | 3 elements | 95.0 | 59.4 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 520.5 | 1.60× faster |
| empty | 3 elements | 116.4 | 72.4 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,905.9 | 1,184.7 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,709.0 | 1.61× faster |
| iterable | 1,024 elements | 95.4 | 59.2 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 558.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,292.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 1,729.5 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,375.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 500.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 500.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,333.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,479.5 | 2,750.0 | 1.63× faster |
| isnan | 1,024 elements | 379.4 | 232.9 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,917.0 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 158.3 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,709.0 | 1.63× faster |
| add | 1,024 elements | 456.3 | 279.3 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,833.5 | 1.64× faster |
| var | 1,024 elements | 5,071.7 | 3,099.4 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| nvarray | 3 elements | 123.4 | 75.2 | 1.64× faster |
| isinf | 1,024 elements | 383.3 | 233.3 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 583.4 | 354.2 | 1.65× faster |
| square | 3 elements | 230.8 | 140.0 | 1.65× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 417.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,604.5 | 2,792.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 166.7 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,110.4 | 1,279.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 1,917.0 | 1.65× faster |
| pow | 3 elements | 272.0 | 164.6 | 1.65× faster |
| power | 3 elements | 272.1 | 164.6 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,479.5 | 2,708.0 | 1.65× faster |
| array | 3 elements | 219.9 | 132.9 | 1.65× faster |
| square | 1,024 elements | 394.4 | 237.9 | 1.66× faster |
| tan | 1,024 elements | 3,565.0 | 2,148.1 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,520.5 | 6,334.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,521.0 | 6,333.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 408.3 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,995.9 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 3,250.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.0 | 1.68× faster |
| frombuffer | 3 elements | 156.9 | 93.5 | 1.68× faster |
| frombuffer | 1,024 elements | 156.9 | 93.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,833.0 | 1.68× faster |
| sin out | 8 elements | 266.6 | 158.3 | 1.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 385.5 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,164.6 | 1,283.3 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,667.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 2,708.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,770.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 541.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| log1p | 1,024 elements | 4,581.7 | 2,697.9 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 254.2 | 1.70× faster |
| ndim | 3 elements | 120.4 | 70.6 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 383.3 | 1.71× faster |
| Array method: flatten | 1,024 elements | 339.8 | 199.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,708.5 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.4 | 1.71× faster |
| integer mod | 1,024 elements, int64 | 1,835.5 | 1,072.6 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 656.2 | 383.3 | 1.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,417.0 | 7,833.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| var | 3 elements | 4,397.1 | 2,563.3 | 1.72× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 147.9 | 1.72× faster |
| integer remainder | 1,024 elements, int64 | 1,835.6 | 1,066.8 | 1.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 7,687.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 339.4 | 196.6 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 5,666.5 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 416.7 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.0 | 5,416.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.5 | 5,625.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 262.5 | 150.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 5,417.0 | 1.75× faster |
| trunc | 1,024 elements | 406.3 | 231.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.5 | 166.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,584.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 166.0 | 1.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,845.4 | 1,043.2 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,625.0 | 1.77× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,987.5 | 5,629.1 | 1.77× faster |
| trunc | 3 elements | 236.7 | 133.3 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| fromiter | 3 elements | 354.4 | 199.4 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| round.decimals | 1,024 elements | 1,962.7 | 1,097.1 | 1.79× faster |
| linalg.norm | 1,024 elements | 815.8 | 455.6 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,025.6 | 1,689.6 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 500.0 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.8 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,912.5 | 17,150.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| logical not | 1,024 elements | 633.7 | 351.2 | 1.80× faster |
| around.decimals | 1,024 elements | 1,965.8 | 1,087.1 | 1.81× faster |
| isfinite | 1,024 elements | 367.3 | 202.9 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.4 | 1.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 358.4 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 404.2 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 360.5 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 458.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.0 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 166.6 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 166.6 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,208.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 250.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 250.0 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 297.9 | 1.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 695.8 | 1.83× faster |
| Array method: copy | 3 elements | 170.8 | 93.2 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 252.1 | 137.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 459.0 | 250.0 | 1.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,472.9 | 17,112.5 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 287.5 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 183.3 | 1.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Array method: flatten | 3 elements | 176.0 | 95.1 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 416.0 | 1.85× faster |
| fmax | 1,024 elements | 504.8 | 272.1 | 1.86× faster |
| fmin | 1,024 elements | 505.4 | 271.9 | 1.86× faster |
| arange | 1,024 elements | 431.0 | 231.2 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 5,604.5 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 479.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 312.5 | 167.0 | 1.87× faster |
| remainder | 3 elements | 269.5 | 143.9 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| mod | 3 elements | 270.1 | 143.8 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 825.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 5,584.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,187.5 | 5,395.5 | 1.89× faster |
| diagonal | 32 × 32 | 401.7 | 212.7 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| diagonal | 1 × 3 | 404.0 | 213.3 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 5,334.0 | 1.89× faster |
| integer add | 1,024 elements, int64 | 447.7 | 236.2 | 1.90× faster |
| subtract | 3 elements | 256.9 | 135.3 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 416.0 | 1.90× faster |
| ceil | 1,024 elements | 406.9 | 213.7 | 1.90× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.1 | 133.4 | 1.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.2 | 160.4 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| rint | 1,024 elements | 389.2 | 203.5 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 245.9 | 1.91× faster |
| multiply | 3 elements | 258.7 | 135.1 | 1.91× faster |
| add | 3 elements | 257.1 | 134.1 | 1.92× faster |
| floor | 1,024 elements | 411.2 | 214.4 | 1.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 312.5 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.2 | 133.4 | 1.92× faster |
| integer subtract | 1,024 elements, int64 | 446.5 | 232.4 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 256.3 | 133.4 | 1.92× faster |
| atleast 2d | 3 elements | 300.6 | 156.3 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.1 | 275.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| fmin.different | 1,024 elements | 480.8 | 249.6 | 1.93× faster |
| atleast 2d | 1,024 elements | 301.0 | 156.2 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.5 | 435.7 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 529.2 | 1.94× faster |
| interp.periodic | 1,024 elements | 21,710.4 | 11,162.1 | 1.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| bitwise and | 1,024 elements | 451.2 | 231.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| normalize | 1,024 elements | 1,464.0 | 750.1 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 602.1 | 308.4 | 1.95× faster |
| copy | 1,024 elements | 440.6 | 225.6 | 1.95× faster |
| bitwise xor | 1,024 elements | 453.7 | 232.2 | 1.95× faster |
| size | 1,024 elements | 144.8 | 74.0 | 1.96× faster |
| size | 3 elements | 144.6 | 73.7 | 1.96× faster |
| Output reuse: invert | 8 × 3, int64 | 262.5 | 133.3 | 1.97× faster |
| fabs | 3 elements | 230.8 | 116.9 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 1,666.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 1,791.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,792.0 | 1.98× faster |
| bitwise or | 1,024 elements | 456.2 | 230.7 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| arcsin | 1,024 elements | 4,515.2 | 2,280.8 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 34,002.0 | 17,150.0 | 1.98× faster |
| bincount | 3 elements | 234.6 | 118.3 | 1.98× faster |
| empty like | 3 elements | 179.0 | 90.2 | 1.98× faster |
| Output reuse: fabs | 8 × 3, float64 | 272.9 | 137.5 | 1.98× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 283.3 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.5 | 209.0 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 756.2 | 379.1 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,220.9 | 17,116.6 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 208.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 333.0 | 166.0 | 2.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,762.5 | 3,368.8 | 2.01× faster |
| copysign | 3 elements | 257.3 | 127.9 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 283.4 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,200.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,271.0 | 1,125.0 | 2.02× faster |
| integer less | 1,024 elements, int64 | 431.4 | 213.6 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,875.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,917.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,750.0 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.9 | 227.7 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 433.5 | 213.9 | 2.03× faster |
| integer abs | 1,024 elements, int64 | 403.2 | 198.9 | 2.03× faster |
| integer greater | 1,024 elements, int64 | 435.2 | 214.6 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 468.3 | 230.6 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,227.9 | 1,095.5 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 435.1 | 213.9 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 434.3 | 213.4 | 2.04× faster |
| fmax | 3 elements | 265.8 | 130.6 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 727.1 | 357.2 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,750.0 | 2.04× faster |
| arcsinh | 3 elements | 251.5 | 123.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 2,291.5 | 2.04× faster |
| operator.divmod | 1,024 elements | 2,253.8 | 1,106.6 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,541.5 | 5,666.0 | 2.04× faster |
| fmin | 3 elements | 265.4 | 130.2 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,812.5 | 5,792.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,609.8 | 788.8 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,959.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,459.0 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,613.8 | 790.0 | 2.04× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.8 | 291.6 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 404.8 | 198.0 | 2.04× faster |
| integer absolute | 1,024 elements, int64 | 405.6 | 197.9 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 833.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,479.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 398.1 | 193.6 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 5,583.5 | 2.06× faster |
| arange | 3 elements | 261.7 | 127.0 | 2.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,252.1 | 1,091.7 | 2.06× faster |
| signbit | 1,024 elements | 349.2 | 169.2 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,917.0 | 2.06× faster |
| integer not equal | 1,024 elements, int64 | 443.2 | 214.3 | 2.07× faster |
| rad2deg | 3 elements | 227.4 | 109.8 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 469.5 | 226.6 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,959.0 | 5,770.5 | 2.07× faster |
| arcsin | 3 elements | 240.2 | 115.8 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,666.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| abs | 1,024 elements | 408.4 | 196.5 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,520.5 | 5,541.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,708.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.9 | 109.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| operator.xor | 1,024 elements | 470.3 | 225.5 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.2 | 225.4 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,562.5 | 5,541.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,916.0 | 1,875.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,791.5 | 2,292.0 | 2.09× faster |
| radians | 3 elements | 228.1 | 108.9 | 2.09× faster |
| degrees | 3 elements | 230.1 | 109.8 | 2.10× faster |
| negative | 1,024 elements | 415.8 | 198.4 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 2,820.5 | 1,344.5 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.5 | 353.4 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.5 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,125.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| deg2rad | 3 elements | 229.9 | 108.8 | 2.11× faster |
| Array method: astype | 3 elements | 213.1 | 100.6 | 2.12× faster |
| 3D vector subtraction | pre-existing rows | 271.7 | 128.2 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 334.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 334.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 979.5 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| logical xor | 3 elements | 259.3 | 121.8 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,872.9 | 7,922.9 | 2.13× faster |
| Array method: max | 1,024 elements | 469.7 | 220.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,750.0 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 450.3 | 211.2 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.4 | 211.2 | 2.13× faster |
| floor divide | 3 elements | 273.7 | 128.3 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 312.5 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.2 | 166.6 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 451.7 | 211.1 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,625.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,729.5 | 2,208.0 | 2.14× faster |
| rint | 3 elements | 226.3 | 105.6 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,521.0 | 5,375.0 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,243.7 | 1,979.2 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 270.3 | 126.0 | 2.15× faster |
| log1p | 3 elements | 240.2 | 111.7 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,875.0 | 5,520.5 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 454.6 | 211.2 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.6 | 127.9 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.4 | 211.3 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.5 | 2.16× faster |
| expm1 | 3 elements | 239.0 | 110.8 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 792.0 | 2.16× faster |
| invert | 1,024 elements | 407.5 | 188.9 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,958.0 | 5,541.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,041.0 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 409.3 | 189.0 | 2.17× faster |
| absolute | 1,024 elements | 424.3 | 195.9 | 2.17× faster |
| 3D vector addition | pre-existing rows | 276.7 | 127.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| true divide | 3 elements | 250.7 | 115.4 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 216.7 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,604.5 | 5,334.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,604.5 | 2.18× faster |
| exp | 3 elements | 236.7 | 108.5 | 2.18× faster |
| sign | 1,024 elements | 979.3 | 448.7 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,841.6 | 843.7 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.6 | 211.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,583.0 | 2.18× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.2 | 125.5 | 2.18× faster |
| divide | 3 elements | 252.3 | 115.4 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 411.0 | 187.9 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 198.7 | 90.8 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.5 | 2,208.0 | 2.19× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 458.0 | 209.0 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 216.7 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,604.5 | 5,291.5 | 2.19× faster |
| 2D vector addition | pre-existing rows | 276.4 | 126.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.5 | 5,270.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| sinh | 3 elements | 240.6 | 109.4 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 458.0 | 208.0 | 2.20× faster |
| arctan | 3 elements | 241.5 | 109.6 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,333.0 | 2.20× faster |
| bitwise not | 1,024 elements | 416.8 | 189.1 | 2.20× faster |
| logical or | 3 elements | 267.0 | 121.1 | 2.20× faster |
| log | 3 elements | 234.2 | 106.2 | 2.21× faster |
| bitwise invert | 1,024 elements | 416.2 | 188.7 | 2.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 1,000.0 | 2.21× faster |
| log10 | 3 elements | 239.4 | 108.3 | 2.21× faster |
| log2 | 3 elements | 238.7 | 107.9 | 2.21× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 270.8 | 2.22× faster |
| fmin.different | 3 elements | 242.1 | 109.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 413.0 | 185.7 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 4,042.0 | 2.23× faster |
| unique | 1,024 elements | 13,597.9 | 6,098.6 | 2.23× faster |
| random.rand | 1,024 elements | 3,755.8 | 1,684.0 | 2.23× faster |
| Array method: min | 1,024 elements | 470.4 | 210.9 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 354.5 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.2 | 127.7 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,292.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,542.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| empty like | 1,024 elements | 204.4 | 90.8 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,541.0 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,993.7 | 8,829.1 | 2.26× faster |
| shape | 1,024 elements | 134.6 | 59.4 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,041.0 | 3,979.5 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| Array method: all | 1,024 elements | 1,077.3 | 473.5 | 2.28× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,042.0 | 2.28× faster |
| integer power | 3 elements, int64 | 255.1 | 111.9 | 2.28× faster |
| logical and | 1,024 elements | 1,062.9 | 466.1 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,018.7 | 5,706.3 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.4 | 441.7 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.2 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| in-place power | 1,024 elements | 666.5 | 291.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,687.5 | 3,792.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,688.0 | 3,792.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,125.0 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,114.5 | 920.8 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,577.0 | 682.9 | 2.31× faster |
| integer pow | 3 elements, int64 | 254.8 | 110.3 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,208.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 1,000.0 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,580.8 | 682.7 | 2.32× faster |
| squared distance | 1,024 elements | 969.5 | 418.5 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,042.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,041.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 1,166.0 | 2.32× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,112.5 | 3,491.7 | 2.32× faster |
| vstack | 1,024 elements | 1,452.5 | 625.0 | 2.32× faster |
| minimum | 3 elements | 261.2 | 112.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| copy | 3 elements | 280.6 | 120.0 | 2.34× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,729.5 | 1,167.0 | 2.34× faster |
| maximum | 3 elements | 260.8 | 111.5 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 423.0 | 180.3 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.7 | 2.35× faster |
| arctan2 | 3 elements | 265.3 | 112.8 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,354.5 | 1,000.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| signbit | 3 elements | 226.5 | 95.8 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,512.5 | 5,714.6 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 334.0 | 2.37× faster |
| isnan | 3 elements | 233.3 | 98.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 334.0 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,056.2 | 5,504.2 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,237.5 | 5,575.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,750.0 | 2.38× faster |
| Arguments: var correction | 512 × 3, float64 | 13,212.5 | 5,541.7 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,606.3 | 673.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.0 | 1,770.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,167.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 1,167.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| in-place floor divide | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,387.5 | 577.1 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 185.4 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| operator.divmod | 3 elements | 622.7 | 258.2 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,000.0 | 2.42× faster |
| isfinite | 3 elements | 234.0 | 96.7 | 2.42× faster |
| arccos | 3 elements | 234.0 | 96.6 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| sin | 3 elements | 233.2 | 95.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,709.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,042.0 | 3,708.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 333.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| tan | 3 elements | 234.3 | 96.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,875.0 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.7 | 241.7 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| integer mod | 3 elements, int64 | 254.5 | 103.8 | 2.45× faster |
| transpose | 1 × 3 | 237.7 | 96.9 | 2.45× faster |
| integer divmod | 3 elements, int64 | 608.5 | 247.7 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,641.7 | 5,545.8 | 2.46× faster |
| isinf | 3 elements | 236.2 | 96.0 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,747.9 | 5,581.2 | 2.46× faster |
| Arguments: interp period | 512 elements | 9,360.4 | 3,795.9 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,688.0 | 3,520.5 | 2.47× faster |
| unravel index | 3 elements | 455.4 | 184.4 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| transpose | 16 × 64 | 237.9 | 96.3 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,593.8 | 5,497.9 | 2.47× faster |
| ceil | 3 elements | 233.5 | 94.4 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,500.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 1,042.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| integer remainder | 3 elements, int64 | 254.7 | 102.6 | 2.48× faster |
| integer positive | 3 elements, int64 | 229.3 | 92.3 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| integer floor divide | 3 elements, int64 | 254.2 | 102.1 | 2.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,058.3 | 425.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,833.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.3 | 162.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 833.0 | 2.50× faster |
| floor | 3 elements | 234.6 | 93.7 | 2.50× faster |
| integer greater | 3 elements, int64 | 255.9 | 102.2 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,295.8 | 516.7 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,454.1 | 579.1 | 2.51× faster |
| positive | 3 elements | 231.8 | 92.3 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,208.0 | 2.52× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.2 | 368.7 | 2.52× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 431.3 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,041.0 | 2.52× faster |
| integer not equal | 3 elements, int64 | 255.7 | 101.3 | 2.52× faster |
| count nonzero | 3 elements | 165.6 | 65.6 | 2.52× faster |
| integer less | 3 elements, int64 | 256.5 | 101.6 | 2.52× faster |
| cos | 3 elements | 236.2 | 93.5 | 2.53× faster |
| column stack | 1,024 elements | 1,843.7 | 729.8 | 2.53× faster |
| integer less equal | 3 elements, int64 | 256.7 | 101.6 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,864.6 | 2,712.5 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,020.5 | 2.53× faster |
| sign | 3 elements | 235.0 | 92.8 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 257.4 | 101.6 | 2.53× faster |
| integer add | 3 elements, int64 | 256.4 | 101.2 | 2.53× faster |
| integer equal | 3 elements, int64 | 256.4 | 101.2 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.0 | 2.54× faster |
| integer negative | 3 elements, int64 | 226.9 | 89.4 | 2.54× faster |
| hypot | 3 elements | 258.4 | 101.8 | 2.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| right shift | 3 elements | 254.3 | 100.1 | 2.54× faster |
| unique: return counts | 512 elements | 7,558.3 | 2,975.0 | 2.54× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 245.8 | 2.54× faster |
| integer multiply | 3 elements, int64 | 256.8 | 100.9 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,354.5 | 2.55× faster |
| nonzero | 3 elements | 335.6 | 131.5 | 2.55× faster |
| integer subtract | 3 elements, int64 | 254.9 | 99.8 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 95.9 | 2.56× faster |
| logical not | 3 elements | 233.0 | 90.8 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 875.0 | 2.57× faster |
| bitwise xor | 3 elements | 256.4 | 99.6 | 2.57× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| Output reuse: clip | 512 × 3, float64 | 2,258.3 | 875.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 1,000.0 | 2.58× faster |
| bitwise and | 3 elements | 257.1 | 99.5 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| equal | 3 elements | 262.4 | 101.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 229.7 | 88.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,584.0 | 5,250.0 | 2.59× faster |
| left shift | 3 elements | 256.3 | 99.0 | 2.59× faster |
| greater | 3 elements | 264.6 | 102.2 | 2.59× faster |
| logical and | 3 elements | 267.0 | 103.1 | 2.59× faster |
| integer abs | 3 elements, int64 | 229.6 | 88.6 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 267.0 | 102.9 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| less | 3 elements | 263.7 | 101.6 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,041.0 | 2.60× faster |
| greater equal | 3 elements | 264.9 | 101.7 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 5,229.0 | 2.61× faster |
| less equal | 3 elements | 264.2 | 101.3 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 156.2 | 2.61× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 141.7 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.0 | 875.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 875.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,208.5 | 5,041.5 | 2.62× faster |
| isscalar | 3 elements | 467.9 | 178.5 | 2.62× faster |
| isscalar | 1,024 elements | 469.2 | 178.8 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| bitwise or | 3 elements | 258.3 | 98.2 | 2.63× faster |
| searchsorted | 1,024 elements | 7,975.0 | 3,030.8 | 2.63× faster |
| unravel index | 1,024 elements | 1,846.7 | 701.7 | 2.63× faster |
| not equal | 3 elements | 266.7 | 101.3 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,292.0 | 5,042.0 | 2.64× faster |
| count nonzero | 1,024 elements | 511.5 | 193.8 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,750.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,645.5 | 1,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 708.0 | 2.65× faster |
| bitwise invert | 3 elements | 240.2 | 90.6 | 2.65× faster |
| sqrt | 3 elements | 225.1 | 84.9 | 2.65× faster |
| bincount | 1,024 elements | 1,550.2 | 584.6 | 2.65× faster |
| bitwise not | 3 elements | 240.8 | 90.7 | 2.65× faster |
| 2D vector component-wise division | pre-existing rows | 265.5 | 99.9 | 2.66× faster |
| integer maximum | 3 elements, int64 | 254.2 | 95.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| invert | 3 elements | 239.1 | 89.7 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 375.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 255.0 | 95.3 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,287.5 | 1,975.0 | 2.68× faster |
| copysign | 1,024 elements | 700.8 | 261.5 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 269.0 | 100.2 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 5,020.5 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,084.0 | 2.69× faster |
| reshape | 1,024 elements | 408.8 | 151.5 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 2,250.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| Output reuse: positive | 512 × 3, float64 | 791.7 | 291.7 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,250.0 | 2.72× faster |
| diag | 32 elements | 902.7 | 330.8 | 2.73× faster |
| absolute | 3 elements | 234.5 | 85.9 | 2.73× faster |
| column stack | 3 elements | 1,042.5 | 381.3 | 2.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.8 | 675.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,625.0 | 4,979.5 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,354.5 | 4,875.0 | 2.74× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,764.6 | 3,197.9 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 334.0 | 2.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 341.6 | 2.74× faster |
| integer operator.less | 3 elements, int64 | 272.9 | 99.3 | 2.75× faster |
| abs | 3 elements | 234.0 | 85.1 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,916.5 | 4,333.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 574.6 | 208.9 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 333.0 | 2.75× faster |
| integer operator.greater equal | 3 elements, int64 | 273.4 | 99.3 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 333.0 | 2.75× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.4 | 1,718.7 | 2.75× faster |
| integer operator.not equal | 3 elements, int64 | 272.8 | 99.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,208.5 | 4,791.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 274.4 | 99.4 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,727.1 | 625.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,979.5 | 4,333.0 | 2.76× faster |
| integer operator.greater | 3 elements, int64 | 273.4 | 98.7 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| vstack | 3 elements | 1,124.8 | 405.6 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 316.7 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,041.5 | 375.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,312.5 | 4,792.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 1,042.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 1,042.0 | 2.78× faster |
| integer operator.equal | 3 elements, int64 | 275.3 | 98.9 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,229.5 | 4,750.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 614.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.5 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.0 | 792.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 1,000.0 | 2.79× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.9 | 141.7 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 264.9 | 94.8 | 2.79× faster |
| negative | 3 elements | 233.4 | 83.4 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,816.3 | 647.6 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.5 | 4,625.0 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 236.3 | 84.2 | 2.81× faster |
| diff | 1,024 elements | 1,323.8 | 471.0 | 2.81× faster |
| integer pow | 1,024 elements, int64 | 1,817.7 | 646.2 | 2.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| Array method: max | 3 elements | 373.6 | 132.1 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 235.6 | 83.3 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,620.8 | 573.0 | 2.83× faster |
| operator.floordiv | 3 elements | 274.5 | 97.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| matmul | 1,024 elements | 655.1 | 230.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 4,583.0 | 2.85× faster |
| integer operator.subtract | 3 elements, int64 | 268.4 | 94.2 | 2.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 833.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,042.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| stack | 1,024 elements | 1,583.5 | 552.8 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| integer operator.power | 1,024 elements, int64 | 1,830.6 | 638.0 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 240.4 | 83.7 | 2.87× faster |
| bool | scalar 1,024 | 162.9 | 56.7 | 2.87× faster |
| round.decimals | 3 elements | 1,432.1 | 498.1 | 2.88× faster |
| around.decimals | 3 elements | 1,437.9 | 499.4 | 2.88× faster |
| integer operator.multiply | 3 elements, int64 | 272.7 | 94.7 | 2.88× faster |
| integer operator.add | 3 elements, int64 | 272.4 | 94.5 | 2.88× faster |
| bool | scalar 3 | 162.3 | 56.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.5 | 2.90× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 141.7 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,208.0 | 2.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,245.8 | 429.1 | 2.90× faster |
| Array method: astype | 1,024 elements | 649.4 | 223.5 | 2.91× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 604.5 | 208.0 | 2.91× faster |
| operator.right shift | 3 elements | 272.1 | 93.6 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 241.0 | 82.9 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.5 | 4,542.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 959.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.8 | 94.4 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 242.8 | 83.4 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 1,209.0 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| operator.left shift | 3 elements | 273.5 | 93.8 | 2.92× faster |
| distance | 1,024 elements | 1,299.0 | 445.5 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 227.0 | 2.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.6 | 141.7 | 2.93× faster |
| variable-count repeat | 8 elements, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.2 | 479.2 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 245.4 | 83.7 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 959.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 750.0 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 275.1 | 93.4 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,043.8 | 354.2 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| operator.xor | 3 elements | 276.1 | 93.4 | 2.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 139.5 | 2.96× faster |
| random.uniform | 1,024 elements | 5,089.6 | 1,721.2 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,958.5 | 4,375.0 | 2.96× faster |
| fliplr | 3 elements | 229.0 | 77.3 | 2.96× faster |
| dot | 1,024 elements | 506.7 | 171.0 | 2.96× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.0 | 82.3 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,848.3 | 6,686.3 | 2.97× faster |
| Output reuse: stack | 8 × 3, float64 | 1,522.9 | 512.5 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,500.0 | 4,542.0 | 2.97× faster |
| fliplr | 1,024 elements | 230.4 | 77.3 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.5 | 4,333.5 | 2.98× faster |
| determinant | 32 × 32 | 4,803.9 | 1,604.1 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 242.0 | 80.8 | 3.00× faster |
| take | 1,024 elements | 2,835.4 | 946.3 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| linalg.det | 32 × 32 | 4,802.2 | 1,602.2 | 3.00× faster |
| array | 1,024 elements | 20,040.6 | 6,681.7 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,083.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 752.0 | 250.0 | 3.01× faster |
| Array protocol: iter | 1,024 int64 elements | 20,109.8 | 6,681.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,292.0 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,281.3 | 425.0 | 3.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 600.0 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 491.6 | 3.03× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 945.9 | 312.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,166.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 604.5 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 625.0 | 3.03× faster |
| positive | 1,024 elements | 634.5 | 209.2 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 248.7 | 81.9 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,070.9 | 3,958.3 | 3.05× faster |
| array equiv | 3 elements | 915.0 | 300.0 | 3.05× faster |
| broadcast arrays | 3 elements | 755.2 | 247.3 | 3.05× faster |
| reshape | 3 elements | 423.7 | 138.5 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 757.9 | 247.1 | 3.07× faster |
| Array method: min | 3 elements | 374.8 | 122.1 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,637.5 | 533.3 | 3.07× faster |
| Array method: prod | 3 elements | 435.2 | 141.7 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 270.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 770.5 | 3.08× faster |
| random.rand | 3 elements | 343.7 | 111.5 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 537.5 | 3.09× faster |
| flatnonzero | 3 elements | 577.9 | 186.7 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 1,042.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 833.0 | 3.10× faster |
| greater | 1,024 elements | 668.6 | 214.6 | 3.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 962.5 | 308.3 | 3.12× faster |
| diag | 3 elements | 662.7 | 212.1 | 3.12× faster |
| sort | 3 elements, non-monotonic | 508.8 | 162.5 | 3.13× faster |
| greater equal | 1,024 elements | 668.9 | 213.6 | 3.13× faster |
| Arguments: unique equal nan | 512 elements | 7,412.5 | 2,366.7 | 3.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 316.6 | 3.13× faster |
| equal | 1,024 elements | 669.7 | 213.7 | 3.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,167.0 | 3.14× faster |
| not equal | 1,024 elements | 673.0 | 214.1 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 583.0 | 3.15× faster |
| less | 1,024 elements | 671.8 | 213.5 | 3.15× faster |
| less equal | 1,024 elements | 672.5 | 213.7 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 1,084.0 | 3.15× faster |
| hstack | 1,024 elements | 1,141.9 | 362.1 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,243.7 | 708.3 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 314.6 | 99.2 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 958.0 | 3.18× faster |
| eye | 32 × 32 | 979.0 | 308.3 | 3.18× faster |
| inner | 1,024 elements | 600.2 | 188.7 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 716.6 | 225.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,316.7 | 1,975.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.2 | 687.5 | 3.21× faster |
| frombuffer.offset | 3 elements | 318.1 | 99.2 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,166.5 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| in-place power | 3 elements | 270.5 | 84.0 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,470.9 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,131.2 | 350.0 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 983.3 | 304.2 | 3.23× faster |
| squared length | 1,024 elements | 523.7 | 161.7 | 3.24× faster |
| 2D vector negation | pre-existing rows | 244.6 | 75.5 | 3.24× faster |
| 3D vector negation | pre-existing rows | 245.9 | 75.9 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| moveaxis | 1 × 3 | 1,547.9 | 476.7 | 3.25× faster |
| moveaxis | 16 × 64 | 1,552.7 | 475.8 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 229.5 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,683.3 | 820.8 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.1 | 673.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,479.5 | 1,365.6 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,210.4 | 368.8 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 13,992.1 | 4,261.4 | 3.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,166.7 | 354.1 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,566.6 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 562.5 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,750.0 | 3.31× faster |
| array equal | 3 elements | 764.0 | 230.2 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,271.0 | 979.5 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 958.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 458.5 | 3.36× faster |
| ix  | 1,024 elements | 1,294.3 | 384.7 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 625.0 | 3.37× faster |
| array equiv | 1,024 elements | 1,384.8 | 410.8 | 3.37× faster |
| rollaxis | 16 × 64 | 387.1 | 114.6 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 426.5 | 126.0 | 3.38× faster |
| all | 1,024 elements | 1,474.2 | 434.7 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.8 | 1,537.5 | 3.39× faster |
| full | 1,024 elements | 629.8 | 185.4 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,150.0 | 337.5 | 3.41× faster |
| int64 | scalar 1,024 | 189.0 | 55.4 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,754.2 | 1,391.7 | 3.42× faster |
| intp | scalar 3 | 189.0 | 55.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| rollaxis | 1 × 3 | 391.9 | 114.2 | 3.43× faster |
| diff | 3 elements | 1,108.1 | 322.7 | 3.43× faster |
| int64 | scalar 3 | 189.6 | 55.2 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 291.0 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,000.0 | 3.44× faster |
| eye | 2 × 2 | 672.5 | 195.6 | 3.44× faster |
| intp | scalar 1,024 | 189.6 | 55.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,666.0 | 3.45× faster |
| where | 1,024 elements | 1,048.5 | 303.6 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,771.0 | 3.46× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| trace | 32 × 32 | 689.0 | 199.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.0 | 625.0 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 179.1 | 3.47× faster |
| logical or | 1,024 elements | 1,063.4 | 306.6 | 3.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,812.5 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 616.7 | 177.1 | 3.48× faster |
| operator.matmul | 1,024 elements | 661.3 | 189.4 | 3.49× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 279.1 | 3.49× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 959.0 | 3.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 958.5 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.3 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,270.5 | 1,791.0 | 3.50× faster |
| Array method: any | 3 elements | 718.5 | 205.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 166.0 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,254.1 | 641.7 | 3.51× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.0 | 1,042.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,625.0 | 3.53× faster |
| ix  | 3 elements | 1,299.4 | 367.7 | 3.53× faster |
| divmod | 3 elements | 611.2 | 172.9 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 959.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 541.0 | 3.54× faster |
| array equal | 1,024 elements | 1,215.4 | 341.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,104.5 | 1,708.0 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.0 | 959.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| full like | 1,024 elements | 733.1 | 203.3 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 542.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| Output reuse: equal | 512 × 3, float64 | 964.6 | 266.6 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,187.5 | 1,708.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,150.0 | 1,970.9 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,459.0 | 1,500.0 | 3.64× faster |
| Arguments: index tuple | 8 × 3, float64 | 970.8 | 266.7 | 3.64× faster |
| trace | 1 × 3 | 683.5 | 187.7 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.2 | 241.7 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 972.9 | 266.6 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 542.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,209.0 | 3.65× faster |
| Output reuse: amax | 512 × 3, float64 | 6,625.0 | 1,812.5 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: less | 512 × 3, float64 | 979.2 | 266.7 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,237.5 | 1,970.8 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.0 | 1,792.0 | 3.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 979.5 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,272.9 | 6,579.2 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,542.0 | 1,770.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,297.9 | 6,570.8 | 3.70× faster |
| Output reuse: greater | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| Output reuse: greater equal | 512 × 3, float64 | 979.2 | 262.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,729.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,556.2 | 416.7 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,916.5 | 1,583.0 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,310.8 | 1,686.2 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 454.2 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,856.2 | 495.8 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 750.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,479.5 | 1,458.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,729.5 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,083.4 | 1,875.0 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,831.2 | 6,564.6 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,792.0 | 1,000.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 1,542.0 | 3.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,866.7 | 6,535.4 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 416.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,395.5 | 1,417.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,874.5 | 1,542.0 | 3.81× faster |
| take | 3 elements | 577.5 | 151.5 | 3.81× faster |
| identity | 32 × 32 | 1,208.7 | 316.9 | 3.81× faster |
| ones | 1,024 elements | 700.8 | 183.7 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.5 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,895.5 | 1,542.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,454.2 | 1,422.9 | 3.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.5 | 1,000.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.5 | 133.3 | 3.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,854.5 | 1,000.0 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.2 | 1,420.8 | 3.86× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,489.5 | 6,598.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,479.0 | 1,417.0 | 3.87× faster |
| expand dims | 1,024 elements | 897.5 | 231.9 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,729.5 | 1,479.5 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,841.7 | 991.7 | 3.87× faster |
| isneginf | 1,024 elements | 1,119.2 | 288.5 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 959.0 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 537.4 | 137.9 | 3.90× faster |
| expand dims | 3 elements | 891.9 | 228.5 | 3.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,658.3 | 6,566.7 | 3.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 959.0 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,185.4 | 814.6 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.0 | 1,458.0 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,706.2 | 6,564.6 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,200.0 | 816.7 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.4 | 132.8 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 501.4 | 127.9 | 3.92× faster |
| stack | 3 elements | 1,249.9 | 318.2 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,841.7 | 6,566.6 | 3.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.3 | 132.3 | 3.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 1,041.0 | 3.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 1,041.0 | 3.94× faster |
| ravel multi index | 3 elements | 585.6 | 148.3 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.5 | 458.0 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,587.5 | 400.0 | 3.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 457.5 | 115.1 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 334.0 | 3.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.9 | 716.6 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,118.8 | 279.1 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,187.5 | 1,542.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,542.0 | 4.03× faster |
| around | 1,024 elements | 797.3 | 197.7 | 4.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 544.2 | 134.9 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,541.5 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.5 | 1,541.0 | 4.04× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 160.5 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.4 | 126.8 | 4.06× faster |
| broadcast shapes | 3 elements | 758.5 | 186.7 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.8 | 195.8 | 4.06× faster |
| round | 1,024 elements | 778.4 | 191.5 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 542.6 | 133.0 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 526.7 | 129.0 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 541.0 | 4.08× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 437.5 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 406.3 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.3 | 126.3 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 687.5 | 166.5 | 4.13× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 187.5 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 521.9 | 126.2 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.2 | 123.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 773.5 | 186.7 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,292.0 | 4.16× faster |
| argmax | 1,024 elements | 1,292.7 | 310.6 | 4.16× faster |
| integer divide | 3 elements, int64 | 533.0 | 128.0 | 4.16× faster |
| cumsum | 1,024 elements | 4,373.3 | 1,049.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 400.0 | 4.18× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 1,066.6 | 4.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,156.2 | 275.0 | 4.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 958.0 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 538.8 | 127.5 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.2 | 128.6 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 195.9 | 4.23× faster |
| where | 3 elements | 522.9 | 123.5 | 4.23× faster |
| integer true divide | 3 elements, int64 | 541.2 | 127.8 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.6 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,396.0 | 1,270.5 | 4.25× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.1 | 128.1 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.6 | 125.3 | 4.26× faster |
| ptp | 1,024 elements | 1,476.9 | 346.2 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,895.8 | 912.5 | 4.27× faster |
| Array method: sum | 3 elements | 378.4 | 88.6 | 4.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 1,000.0 | 4.27× faster |
| interp.unordered | 3 elements | 500.8 | 116.3 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,137.5 | 495.9 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 266.7 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| identity | 2 × 2 | 896.5 | 207.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,521.0 | 583.0 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,425.0 | 329.2 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,333.0 | 1,458.5 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,393.1 | 320.8 | 4.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.3 | 479.2 | 4.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,020.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| vecdot | 3 elements | 464.4 | 106.2 | 4.37× faster |
| array split | 1,024 elements | 3,511.0 | 802.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| interp | 3 elements | 499.0 | 113.7 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 312.5 | 4.40× faster |
| Arguments: ones like shape | 8 × 3, float64 | 825.0 | 187.5 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,225.0 | 954.1 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,000.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 466.7 | 4.47× faster |
| split | 1,024 elements | 3,848.7 | 860.4 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 625.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 543.7 | 120.7 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 291.0 | 4.51× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.0 | 4.55× faster |
| broadcast to | 3 elements | 1,380.2 | 302.5 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,991.7 | 1,093.8 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 445.4 | 97.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,380.8 | 301.9 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 583.0 | 4.57× faster |
| array split | 3 elements | 3,025.2 | 660.6 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| matmul | 3 elements | 515.2 | 112.3 | 4.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 432.9 | 94.3 | 4.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,137.5 | 683.3 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.5 | 1,000.0 | 4.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,362.5 | 295.8 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 645.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 442.2 | 95.7 | 4.62× faster |
| indices | 32 × 32 | 2,050.8 | 443.7 | 4.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 937.5 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 166.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.2 | 96.1 | 4.63× faster |
| ones like | 1,024 elements | 855.4 | 184.6 | 4.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,535.4 | 545.8 | 4.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,520.5 | 542.0 | 4.65× faster |
| zeros like | 1,024 elements | 813.1 | 174.7 | 4.65× faster |
| full | 3 elements | 470.4 | 101.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,520.5 | 541.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.5 | 541.0 | 4.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,787.5 | 1,456.3 | 4.66× faster |
| 2D vector addition | existing row, tuple as right operand | 448.2 | 96.1 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| split | 3 elements | 3,342.7 | 716.0 | 4.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,241.7 | 479.2 | 4.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 446.8 | 95.5 | 4.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,139.5 | 456.3 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 417.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as left operand | 449.3 | 95.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 916.5 | 4.75× faster |
| meshgrid | two 3-element vectors | 5,760.8 | 1,212.1 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.4 | 96.3 | 4.78× faster |
| full like | 3 elements | 574.8 | 120.2 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.3 | 98.5 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 436.3 | 90.9 | 4.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.5 | 4.81× faster |
| 3D vector subtraction | existing row, tuple as right operand | 467.7 | 96.8 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.8 | 325.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,137.5 | 441.7 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,895.8 | 1,008.3 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| zeros like: dtype=int | 512 elements | 820.8 | 168.8 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 475.3 | 97.6 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.4 | 97.4 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,630.8 | 540.0 | 4.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 709.0 | 4.88× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,179.2 | 6,793.7 | 4.88× faster |
| 3D vector addition | existing row, tuple as right operand | 473.6 | 96.8 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.1 | 96.6 | 4.90× faster |
| nonzero | 1,024 elements | 2,387.5 | 486.9 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,873.0 | 583.3 | 4.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 583.3 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 437.5 | 4.95× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,433.3 | 6,745.9 | 4.96× faster |
| repeat | 3 elements | 562.1 | 112.9 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 462.7 | 92.9 | 4.98× faster |
| amax | 1,024 elements | 927.4 | 185.9 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| sum | 1,024 elements | 1,064.9 | 212.6 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.5 | 1,958.0 | 5.02× faster |
| std | 1,024 elements | 5,370.8 | 1,066.0 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,979.0 | 1,979.5 | 5.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 375.0 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 625.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 496.2 | 97.4 | 5.09× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 345.9 | 5.11× faster |
| 2D vector cross product | pre-existing rows | 301.5 | 58.9 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,146.0 | 417.0 | 5.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,079.2 | 5,841.6 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.4 | 554.2 | 5.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,681.3 | 325.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.5 | 458.0 | 5.19× faster |
| amin | 1,024 elements | 922.3 | 177.7 | 5.19× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 137.5 | 5.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,283.4 | 437.5 | 5.22× faster |
| degrees | 1,024 elements | 1,275.2 | 244.1 | 5.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 937.5 | 179.1 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 137.5 | 5.24× faster |
| Output reuse: logical and | 8 × 3, float64 | 939.6 | 179.2 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.5 | 5.25× faster |
| clip | 1,024 elements | 1,877.3 | 357.7 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| rad2deg | 1,024 elements | 1,272.9 | 240.3 | 5.30× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,687.5 | 5,791.6 | 5.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 270.5 | 5.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,835.4 | 533.3 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 133.4 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,508.4 | 279.2 | 5.40× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 1,037.5 | 5.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 709.0 | 5.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 583.0 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.0 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,495.8 | 275.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| Array method: any | 1,024 elements | 1,126.7 | 206.3 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 775.0 | 141.7 | 5.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 417.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 250.0 | 5.50× faster |
| interp.unordered | 1,024 elements | 51,892.7 | 9,390.4 | 5.53× faster |
| Array method: all | 3 elements | 668.3 | 120.9 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 625.0 | 5.53× faster |
| random.randint | 1,024 elements | 8,499.4 | 1,533.8 | 5.54× faster |
| deg2rad | 1,024 elements | 1,275.4 | 229.2 | 5.56× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 316.6 | 5.57× faster |
| linspace: dtype=float64 | 512 samples | 3,020.8 | 541.6 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,567.7 | 636.9 | 5.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 520.5 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.5 | 541.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,439.5 | 429.2 | 5.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 458.0 | 5.69× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 206.3 | 5.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,566.6 | 275.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 270.5 | 5.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 500.0 | 5.71× faster |
| argmax | 3 elements | 602.7 | 105.2 | 5.73× faster |
| Output reuse: amin | 512 × 3, float64 | 6,620.8 | 1,154.2 | 5.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 766.7 | 5.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| argmin | 3 elements | 609.0 | 105.8 | 5.76× faster |
| radians | 1,024 elements | 1,273.1 | 221.0 | 5.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 542.0 | 5.77× faster |
| fabs | 1,024 elements | 1,260.4 | 218.1 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.8 | 162.5 | 5.82× faster |
| tile | 1,024 elements | 1,883.8 | 323.5 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| argwhere | 1,024 elements | 3,753.6 | 641.2 | 5.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,129.2 | 529.2 | 5.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 584.0 | 5.92× faster |
| Array method: mean | 3 elements | 1,187.9 | 199.8 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,379.2 | 395.8 | 6.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,210.4 | 366.7 | 6.03× faster |
| operator.matmul | 3 elements | 505.4 | 83.5 | 6.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,270.5 | 375.0 | 6.05× faster |
| hstack | 3 elements | 824.8 | 136.1 | 6.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 179.2 | 6.07× faster |
| linspace: dtype=int64 | 512 samples | 3,770.8 | 620.9 | 6.07× faster |
| inner | 3 elements | 458.1 | 75.4 | 6.08× faster |
| searchsorted | 3 elements | 559.2 | 91.7 | 6.10× faster |
| unique: return index | 512 elements | 13,708.3 | 2,245.8 | 6.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,604.0 | 917.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,222.9 | 200.0 | 6.11× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,243.7 | 366.6 | 6.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.7 | 133.3 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,554.1 | 416.6 | 6.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 209.0 | 6.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 283.3 | 6.24× faster |
| around | 3 elements | 611.5 | 97.9 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| dot | 3 elements | 364.5 | 57.8 | 6.31× faster |
| 3D vector dot product | pre-existing rows | 364.7 | 57.8 | 6.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 183.4 | 6.32× faster |
| argsort | 3 elements, non-monotonic | 736.5 | 115.6 | 6.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 541.0 | 6.39× faster |
| mean | 1,024 elements | 1,533.5 | 239.6 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.5 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.1 | 258.3 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.5 | 208.0 | 6.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,896.0 | 916.5 | 6.43× faster |
| 2D vector dot product | pre-existing rows | 364.9 | 56.3 | 6.48× faster |
| ones | 3 elements | 544.6 | 82.7 | 6.59× faster |
| unique: return index | 8 elements | 2,629.1 | 397.9 | 6.61× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.6 | 175.0 | 6.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 437.5 | 6.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,562.5 | 833.0 | 6.68× faster |
| Output reuse: any | 8 × 3, float64 | 1,168.8 | 175.0 | 6.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 709.0 | 6.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.4 | 183.3 | 6.74× faster |
| diagflat | 32 elements | 2,520.6 | 372.9 | 6.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 3D vector squared length | pre-existing rows | 383.3 | 56.5 | 6.78× faster |
| ones like | 3 elements | 687.7 | 101.3 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,489.5 | 658.4 | 6.82× faster |
| squared length | 3 elements | 386.8 | 56.5 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,208.3 | 2,943.7 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 381.9 | 55.4 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| round | 3 elements | 597.8 | 86.4 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 292.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| linspace: dtype=int64 | 8 samples | 3,004.2 | 429.2 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.0 | 458.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| linspace: dtype=bool | 512 samples | 3,408.3 | 483.3 | 7.05× faster |
| isclose | 1,024 elements | 9,640.6 | 1,361.7 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| argmin | 1,024 elements | 1,294.0 | 181.2 | 7.14× faster |
| zeros like | 3 elements | 645.0 | 90.2 | 7.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 375.0 | 7.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,583.3 | 1,754.2 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,729.0 | 1,625.0 | 7.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 395.5 | 7.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,485.4 | 341.7 | 7.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 417.0 | 7.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,318.7 | 1,687.5 | 7.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,379.2 | 1,691.7 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 375.0 | 7.33× faster |
| cumsum | 3 elements | 821.9 | 111.5 | 7.37× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,464.6 | 333.3 | 7.39× faster |
| linspace: dtype=float64 | 8 samples | 2,600.0 | 350.0 | 7.43× faster |
| allclose | 1,024 elements | 10,607.5 | 1,424.2 | 7.45× faster |
| ptp | 3 elements | 1,280.4 | 170.8 | 7.50× faster |
| outer | 3 elements | 1,069.8 | 141.0 | 7.59× faster |
| isposinf | 1,024 elements | 1,442.7 | 190.0 | 7.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,487.5 | 195.9 | 7.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 952.0 | 125.0 | 7.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 417.0 | 7.69× faster |
| Arguments: interp period | 8 elements | 5,412.5 | 700.0 | 7.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,161.7 | 149.2 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,895.8 | 2,675.0 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,089.2 | 521.0 | 7.85× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 131.3 | 7.93× faster |
| random.uniform | 3 elements | 1,062.7 | 133.7 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 624.2 | 77.7 | 8.03× faster |
| squared distance | 3 elements | 626.3 | 77.6 | 8.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,641.6 | 202.1 | 8.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,629.2 | 200.0 | 8.15× faster |
| outer | 1,024 elements | 8,588.7 | 1,051.9 | 8.16× faster |
| prod | 3 elements | 822.9 | 100.2 | 8.21× faster |
| linspace: endpoint=False | 512 samples | 2,635.4 | 320.8 | 8.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| Arguments: index memoryview | 8 × 3, float64 | 995.9 | 120.8 | 8.24× faster |
| Output reuse: any | 512 × 3, float64 | 4,162.5 | 504.2 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 620.3 | 75.1 | 8.26× faster |
| isneginf | 3 elements | 780.6 | 94.4 | 8.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,104.5 | 375.0 | 8.28× faster |
| cumprod | 3 elements | 811.0 | 97.9 | 8.28× faster |
| linspace: retstep=True | 512 samples | 2,833.3 | 341.7 | 8.29× faster |
| linspace: dtype=bool | 8 samples | 2,766.6 | 333.4 | 8.30× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,108.3 | 133.3 | 8.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,926.7 | 1,790.6 | 8.34× faster |
| diagflat | 3 elements | 2,219.4 | 265.0 | 8.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 145.9 | 8.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.8 | 133.4 | 8.40× faster |
| indices | 2 × 2 | 1,488.3 | 176.5 | 8.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,625.0 | 1,375.0 | 8.45× faster |
| amax | 3 elements | 822.9 | 97.2 | 8.47× faster |
| any | 3 elements | 1,059.8 | 124.6 | 8.51× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,512.5 | 645.9 | 8.53× faster |
| linspace: retstep=True | 8 samples | 2,416.7 | 275.0 | 8.79× faster |
| interp.periodic | 3 elements | 5,182.1 | 587.9 | 8.81× faster |
| linspace: endpoint=False | 8 samples | 2,220.8 | 250.0 | 8.88× faster |
| 3D vector distance | pre-existing rows | 949.5 | 104.6 | 9.08× faster |
| distance | 3 elements | 952.4 | 104.4 | 9.12× faster |
| sum | 3 elements | 852.4 | 91.4 | 9.33× faster |
| amin | 3 elements | 823.1 | 88.0 | 9.35× faster |
| 2D vector distance | pre-existing rows | 950.3 | 101.1 | 9.40× faster |
| linspace | 1,024 elements | 2,969.5 | 314.9 | 9.43× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,187.5 | 125.0 | 9.50× faster |
| clip | 3 elements | 1,147.2 | 118.3 | 9.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,193.7 | 220.9 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.5 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,422.3 | 343.3 | 9.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,810.4 | 179.2 | 10.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,167.0 | 604.5 | 10.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 167.0 | 10.23× faster |
| linalg.norm | 3 elements | 673.0 | 65.8 | 10.23× faster |
| 3D vector length (norm) | pre-existing rows | 677.9 | 65.8 | 10.30× faster |
| Output reuse: mean | 8 × 3, float64 | 2,079.1 | 200.0 | 10.40× faster |
| 2D vector length (norm) | pre-existing rows | 677.6 | 64.8 | 10.46× faster |
| isposinf | 3 elements | 991.2 | 94.4 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,146.0 | 583.0 | 10.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,685.4 | 158.3 | 10.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,248.0 | 679.1 | 10.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 604.5 | 10.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,583.0 | 604.5 | 10.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,583.0 | 604.5 | 10.89× faster |
| mean | 3 elements | 1,347.3 | 121.2 | 11.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 584.0 | 11.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 208.0 | 11.62× faster |
| interp | 1,024 elements | 4,864.8 | 417.9 | 11.64× faster |
| nansum | 3 elements, finite/NaN | 2,094.6 | 178.3 | 11.75× faster |
| random.randint | 3 elements | 2,199.8 | 187.1 | 11.76× faster |
| any | 1,024 elements | 1,484.6 | 124.6 | 11.91× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,508.3 | 125.0 | 12.07× faster |
| all | 3 elements | 1,065.2 | 86.9 | 12.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,308.3 | 1,239.5 | 12.35× faster |
| unique: return counts | 8 elements | 4,425.0 | 354.1 | 12.50× faster |
| determinant | 3 × 3 | 1,421.2 | 112.1 | 12.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| linalg.det | 3 × 3 | 1,428.1 | 112.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.5 | 458.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,917.0 | 458.5 | 12.91× faster |
| argwhere | 3 elements | 1,257.5 | 97.4 | 12.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,587.5 | 200.0 | 12.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,070.8 | 391.6 | 12.95× faster |
| roll | 3 elements | 3,236.9 | 247.7 | 13.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,649.9 | 570.8 | 13.40× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,345.8 | 175.0 | 13.40× faster |
| Output reuse: std | 8 × 3, float64 | 5,381.2 | 400.0 | 13.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,166.5 | 458.0 | 13.46× faster |
| normalize | 3 elements | 1,070.4 | 78.6 | 13.62× faster |
| linspace | 3 elements | 2,254.7 | 165.4 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,292.0 | 458.0 | 13.74× faster |
| tile | 3 elements | 1,609.6 | 116.9 | 13.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 417.0 | 13.79× faster |
| 3D vector normalization | pre-existing rows | 1,093.7 | 78.6 | 13.91× faster |
| Arguments: unique equal nan | 8 elements | 4,333.3 | 310.5 | 13.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.0 | 437.5 | 14.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,334.0 | 375.0 | 14.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,897.9 | 133.4 | 14.23× faster |
| 2D vector normalization | pre-existing rows | 1,097.2 | 76.5 | 14.34× faster |
| Arguments: unique options | 8 elements | 7,456.3 | 508.4 | 14.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,979.5 | 333.0 | 14.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 417.0 | 14.99× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,750.0 | 445.8 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,063.0 | 333.0 | 15.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,195.8 | 337.5 | 15.39× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,762.5 | 816.7 | 15.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,709.0 | 354.5 | 16.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,820.8 | 1,710.4 | 16.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 333.0 | 16.27× faster |
| nanmax | 3 elements, finite/NaN | 1,511.9 | 92.7 | 16.31× faster |
| Arguments: var correction | 8 × 3, float64 | 5,166.6 | 316.7 | 16.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,777.0 | 1,683.3 | 16.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,356.2 | 1,708.3 | 16.60× faster |
| nanmin | 3 elements, finite/NaN | 1,510.8 | 91.0 | 16.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,541.0 | 333.0 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,041.6 | 302.0 | 16.69× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,307.9 | 1,632.1 | 16.73× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,414.6 | 1,685.5 | 16.86× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,525.0 | 327.1 | 16.89× faster |
| random.seed | seed value | 1,511.0 | 88.5 | 17.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 334.0 | 17.09× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,770.5 | 334.0 | 17.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,387.5 | 304.1 | 17.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,706.2 | 1,445.8 | 17.78× faster |
| Arguments: std correction | 8 × 3, float64 | 5,458.4 | 304.2 | 17.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,572.9 | 1,450.0 | 18.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,925.1 | 700.0 | 18.46× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,550.0 | 1,420.9 | 18.69× faster |
| Array protocol: contains | 3 int64 elements | 968.9 | 50.5 | 19.19× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,227.1 | 1,416.6 | 19.22× faster |
| unique | 3 elements | 3,917.0 | 188.7 | 20.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,743.8 | 604.2 | 26.06× faster |
| std | 3 elements | 4,605.8 | 173.1 | 26.61× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,180.2 | 1,302.3 | 28.55× faster |
| unique: axis=0, return index | 8 × 2 | 12,937.5 | 445.8 | 29.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,073.0 | 604.1 | 29.92× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,354.2 | 5,408.3 | 31.68× faster |
| unique: axis=0, return counts | 512 × 2 | 126,512.4 | 3,956.2 | 31.98× faster |
| unique: axis=0, return counts | 8 × 2 | 14,697.9 | 445.8 | 32.97× faster |
| isclose | 3 elements | 7,339.6 | 214.2 | 34.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,533.3 | 4,016.6 | 35.24× faster |
| unique: axis=0, return index | 512 × 2 | 134,004.2 | 3,441.6 | 38.94× faster |
| allclose | 3 elements | 8,263.7 | 122.5 | 67.46× faster |
| cross | 3 elements | 9,608.3 | 84.0 | 114.38× faster |
| 3D vector cross product | pre-existing rows | 9,572.7 | 82.7 | 115.75× faster |
| Array protocol: repr | 3 int64 elements | 9,949.4 | 81.5 | 122.08× faster |
| coplanar | 4 points | 11,462.5 | 48.8 | 234.89× faster |
| coplanar | 1,024 points | 689,808.7 | 1,083.3 | 636.77× faster |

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
